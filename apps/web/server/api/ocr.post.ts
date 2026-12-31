import { readBody, readMultipartFormData } from 'h3'
import { resolveRequestLang } from '~/server/utils/analysis-input'
import { decodeBase64Image, extractIngredientsFromImageBuffer } from '~/server/utils/ocr'
import { checkRateLimit } from '~/server/utils/rate-limit'
import { assertImageBuffer, assertImageType, assertUploadSize } from '~/server/utils/request-guard'
import { getAnalysisAccess, checkGuestTrial } from '~/server/utils/guest-trial'
import { assertGlobalCapacity } from '~/server/utils/quota'
import type { TimingMap } from '~/server/utils/timing'
import { flattenTimingMap, measureTiming, recordTiming } from '~/server/utils/timing'

export default defineEventHandler(async event => {
  const startedAt = Date.now()
  const timings: TimingMap = {}
  const { userId, guestKey } = await measureTiming(timings, 'auth', () => getAnalysisAccess(event))

  const rateLimit = checkRateLimit(`ocr:${userId ?? guestKey}`, guestKey ? 3 : 12)
  if (!rateLimit.allowed) {
    throw createError({
      statusCode: 429,
      statusMessage: 'rate_limited',
      data: { retryAfterSeconds: rateLimit.retryAfterSeconds }
    })
  }

  if (guestKey) {
    await checkGuestTrial(guestKey)
    await assertGlobalCapacity()
  }

  const contentType = event.node.req.headers['content-type'] ?? ''
  const lang = resolveRequestLang(event)
  assertUploadSize(event)

  let rawText = ''
  let ingredientLines: string[] = []

  if (contentType.includes('multipart/form-data')) {
    const formData = await measureTiming(timings, 'request.parse_multipart', () => readMultipartFormData(event))
    const imagePart = formData?.find(part => part.type?.startsWith('image/') || part.name === 'image')

    if (!imagePart?.data?.length) {
      throw createError({ statusCode: 400, statusMessage: '请上传一张配料表图片' })
    }

    assertImageType(imagePart.type, imagePart.data)
    assertImageBuffer(imagePart.data)

    const ocr = await measureTiming(
      timings,
      'ocr.total',
      () => extractIngredientsFromImageBuffer(imagePart.data, timings, lang),
      { bytes: imagePart.data.byteLength }
    )
    rawText = ocr.rawText
    ingredientLines = ocr.ingredientLines
  } else {
    const rawBody = await measureTiming(timings, 'request.read_body', () => readBody(event))
    const body = rawBody as { imageBase64?: string }

    if (!body.imageBase64) {
      throw createError({ statusCode: 400, statusMessage: '请提供图片 base64 数据' })
    }

    const imageBuffer = decodeBase64Image(body.imageBase64)
    const ocr = await measureTiming(
      timings,
      'ocr.total',
      () => extractIngredientsFromImageBuffer(imageBuffer, timings, lang),
      { bytes: imageBuffer.byteLength }
    )
    rawText = ocr.rawText
    ingredientLines = ocr.ingredientLines
  }

  const totalMs = Date.now() - startedAt
  recordTiming(timings, 'request.total', totalMs)

  setResponseHeader(event, 'X-Ocr-Timing', JSON.stringify({
    durationMs: totalMs,
    ...flattenTimingMap(timings)
  }))

  return {
    rawText,
    ingredientLines,
    ingredientCount: ingredientLines.length
  }
})
