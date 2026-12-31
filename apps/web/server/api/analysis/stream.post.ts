import { randomUUID } from 'node:crypto'
import { createError, setResponseHeaders } from 'h3'
import { useRuntimeConfig } from '#imports'
import { parseAnalysisInput } from '~/server/utils/analysis-input'
import { persistAnalysisResult } from '~/server/utils/analysis-persist'
import { runAnalysisStream } from '~/server/utils/analysis'
import { readAnalysisCache, writeAnalysisCache } from '~/server/utils/cache'
import { buildAnalysisCacheKey } from '~/server/utils/cache-key'
import { assertWithinQuota, getQuotaStatus } from '~/server/utils/quota'
import { checkRateLimit } from '~/server/utils/rate-limit'
import { requireProAccess } from '~/server/utils/subscription'
import { getAnalysisAccess, runGuestTrial } from '~/server/utils/guest-trial'
import type { TimingMap } from '~/server/utils/timing'
import { measureTiming } from '~/server/utils/timing'

const HEARTBEAT_MS = 15_000

/**
 * 流式分析接口（SSE）。
 *
 * 事件顺序：meta → stage → [ocr] → header → [summary] → ingredient × N → result → done
 * 缓存命中时：meta → result → done
 */
export default defineEventHandler(async event => {
  const startedAt = Date.now()
  const requestId = randomUUID()
  const timings: TimingMap = {}

  const { userId, guestKey } = await measureTiming(timings, 'auth', () => getAnalysisAccess(event))
  if (userId !== null) {
    await measureTiming(timings, 'subscription', () => requireProAccess(userId))
  }

  const rateLimit = checkRateLimit(
    `analysis:${userId ?? guestKey}`,
    Number(useRuntimeConfig().analysisRateLimitPerMinute) || 6
  )
  if (!rateLimit.allowed) {
    throw createError({
      statusCode: 429,
      statusMessage: 'rate_limited',
      data: { retryAfterSeconds: rateLimit.retryAfterSeconds }
    })
  }

  const quota = userId === null ? null : await getQuotaStatus(userId)

  setResponseHeaders(event, {
    'Content-Type': 'text/event-stream; charset=utf-8',
    'Cache-Control': 'no-cache, no-transform',
    Connection: 'keep-alive',
    'X-Accel-Buffering': 'no',
    'X-Request-Id': requestId
  })
  event.node.res.statusCode = 200
  // 头部发出后 h3 的 event.handled 会自动为 true（只读 getter，不能赋值），
  // 因此这里只需要直接写裸响应，结束时自行 end()。
  event.node.res.flushHeaders?.()

  const controller = new AbortController()
  let clientGone = false

  const send = (name: string, data: unknown) => {
    if (clientGone || event.node.res.writableEnded) {
      return
    }
    event.node.res.write(`event: ${name}\ndata: ${JSON.stringify(data)}\n\n`)
  }

  const heartbeat = setInterval(() => {
    if (!clientGone && !event.node.res.writableEnded) {
      event.node.res.write(': ping\n\n')
    }
  }, HEARTBEAT_MS)

  event.node.res.on('close', () => {
    if (!event.node.res.writableEnded) {
      clientGone = true
      controller.abort()
    }
  })

  try {
    send('meta', { requestId, cached: false, quota })
    send('stage', { stage: 'parsing' })

    if (userId === null) {
      // 游客只在体验成功入账后收到结果，不写入账号历史、卡牌或共享缓存。
      const result = await runGuestTrial(guestKey, async () => {
        const input = await parseAnalysisInput(event, timings)
        controller.signal.throwIfAborted()
        send('stage', { stage: 'analyzing' })
        const analysis = await runAnalysisStream({
          ingredients: input.ingredientLines,
          productName: input.productName,
          lang: input.lang,
          timings,
          signal: controller.signal
        })
        controller.signal.throwIfAborted()
        return analysis
      })
      send('result', { id: null, result })
      send('done', {})
      return
    }

    const input = await parseAnalysisInput(event, timings)

    if (input.sourceType === 'image') {
      send('ocr', {
        ingredientLines: input.ingredientLines,
        ingredientCount: input.ingredientLines.length
      })
    }

    const cacheable = !input.userHealthProfile
    const cacheKey = cacheable
      ? buildAnalysisCacheKey(input.ingredientLines, input.lang)
      : ''

    let result = cacheable ? await readAnalysisCache(cacheKey) : null

    if (result) {
      const id = await persistAnalysisResult({
        userId,
        sourceType: input.sourceType,
        imageFilename: input.imageFilename,
        rawOcrText: input.rawOcrText,
        ingredientLines: input.ingredientLines,
        result,
        cacheHit: true
      })

      logCompletion(requestId, userId, true, startedAt, result.ingredients.length)
      // 缓存结果在 meta 之后才能确定，这里补发一次带 cached 标记的 meta
      send('meta', { requestId, cached: true, quota })
      send('result', { id, result })
      send('done', {})
      return
    }

    await assertWithinQuota(userId)
    send('stage', { stage: 'analyzing' })

    result = await runAnalysisStream({
      ingredients: input.ingredientLines,
      productName: input.productName,
      userHealthProfile: input.userHealthProfile,
      lang: input.lang,
      timings,
      signal: controller.signal,
      onHeader: header => send('header', header),
      onSummary: summary => send('summary', summary),
      onIngredient: (ingredient, index) => send('ingredient', { index, ingredient })
    })

    if (cacheable) {
      await writeAnalysisCache(cacheKey, input.lang, result)
    }

    const id = await persistAnalysisResult({
      userId,
      sourceType: input.sourceType,
      imageFilename: input.imageFilename,
      rawOcrText: input.rawOcrText,
      ingredientLines: input.ingredientLines,
      result,
      cacheHit: false
    })

    logCompletion(requestId, userId, false, startedAt, result.ingredients.length)
    // 带上落库后的最新额度，避免客户端自己猜剩余次数
    send('result', { id, result, quota: await getQuotaStatus(userId) })
    send('done', {})
  } catch (error) {
    const code = clientGone ? 'client_aborted' : resolveErrorCode(error)
    if (code !== 'client_aborted') {
      console.error('[analysis-stream-error]', JSON.stringify({
        requestId,
        code,
        message: error instanceof Error ? error.message : String(error)
      }))
      send('error', { code, message: code })
      send('done', {})
    }
  } finally {
    clearInterval(heartbeat)
    if (!event.node.res.writableEnded) {
      event.node.res.end()
    }
  }
})

function logCompletion(
  requestId: string,
  userId: string,
  cached: boolean,
  startedAt: number,
  ingredientCount: number
) {
  console.info(
    '[analysis-stream-complete]',
    JSON.stringify({
      requestId,
      userId,
      cached,
      totalMs: Date.now() - startedAt,
      ingredientCount
    })
  )
}

function resolveErrorCode(error: unknown) {
  if (error && typeof error === 'object') {
    const candidate = error as { statusMessage?: unknown; name?: unknown; message?: unknown }
    if (typeof candidate.statusMessage === 'string' && candidate.statusMessage) {
      return candidate.statusMessage
    }
    if (candidate.name === 'AbortError') {
      return 'analysis_timeout'
    }
    if (typeof candidate.message === 'string' && candidate.message === 'analysis_output_invalid') {
      return 'analysis_output_invalid'
    }
  }
  return 'analysis_failed'
}
