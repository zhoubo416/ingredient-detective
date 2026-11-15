import { randomUUID } from 'node:crypto'
import { createError, setResponseHeader } from 'h3'
import { useRuntimeConfig } from '#imports'
import type { AnalysisResponse } from '~/shared/analysis'
import { parseAnalysisInput } from '~/server/utils/analysis-input'
import { persistAnalysisResult } from '~/server/utils/analysis-persist'
import { runAnalysisStream } from '~/server/utils/analysis'
import { readAnalysisCache, writeAnalysisCache } from '~/server/utils/cache'
import { buildAnalysisCacheKey } from '~/server/utils/cache-key'
import { toLegacyQuickResult, withLegacyCompletion } from '~/server/utils/legacy'
import { assertWithinQuota } from '~/server/utils/quota'
import { checkRateLimit } from '~/server/utils/rate-limit'
import { requireProAccess } from '~/server/utils/subscription'
import { requireApiUser } from '~/server/utils/auth'
import {
  flattenTimingMap,
  measureTiming,
  recordTiming
} from '~/server/utils/timing'
import type { TimingMap } from '~/server/utils/timing'

/**
 * v1.2.x 客户端仍在使用的非流式接口。
 * 内部已经切换到 v2 管线（结构化结果 + 规则评分 + 缓存 + 配额），
 * 等旧版本占比可忽略后即可删除。
 */
export default defineEventHandler(async event => {
  const startedAt = Date.now()
  const requestId = randomUUID()
  const timings: TimingMap = {}

  const user = await measureTiming(timings, 'auth', () => requireApiUser(event))
  await measureTiming(timings, 'subscription', () => requireProAccess(user.id))

  const rateLimit = checkRateLimit(
    `analysis:${user.id}`,
    Number(useRuntimeConfig().analysisRateLimitPerMinute) || 6
  )
  if (!rateLimit.allowed) {
    throw createError({
      statusCode: 429,
      statusMessage: 'rate_limited',
      data: { retryAfterSeconds: rateLimit.retryAfterSeconds }
    })
  }

  const input = await parseAnalysisInput(event, timings)

  const cacheable = !input.userHealthProfile
  const cacheKey = cacheable
    ? buildAnalysisCacheKey(input.ingredientLines, input.lang)
    : ''

  let result = cacheable ? await readAnalysisCache(cacheKey) : null
  const cacheHit = Boolean(result)

  if (!result) {
    await measureTiming(timings, 'quota', () => assertWithinQuota(user.id))

    result = await runAnalysisStream({
      ingredients: input.ingredientLines,
      productName: input.productName,
      userHealthProfile: input.userHealthProfile,
      lang: input.lang,
      timings
    })

    if (cacheable) {
      await writeAnalysisCache(cacheKey, input.lang, result)
    }
  }

  const id = await persistAnalysisResult({
    userId: user.id,
    sourceType: input.sourceType,
    imageFilename: input.imageFilename,
    rawOcrText: input.rawOcrText,
    ingredientLines: input.ingredientLines,
    result,
    cacheHit
  })

  const totalMs = Date.now() - startedAt
  recordTiming(timings, 'request.total', totalMs)

  setResponseHeader(event, 'X-Request-Id', requestId)
  setResponseHeader(
    event,
    'X-Analysis-Timing',
    JSON.stringify({
      requestId,
      cached: cacheHit,
      durationMs: totalMs,
      ...flattenTimingMap(timings)
    })
  )

  console.info(
    '[analysis-complete]',
    JSON.stringify({
      requestId,
      userId: user.id,
      cached: cacheHit,
      totalMs,
      ingredientCount: result.ingredients.length,
      scoreVersion: result.scoreVersion
    })
  )

  return {
    id: id ?? '',
    quick: toLegacyQuickResult(result, input.lang),
    detailed: withLegacyCompletion(result),
    isComplete: true
  } satisfies AnalysisResponse
})
