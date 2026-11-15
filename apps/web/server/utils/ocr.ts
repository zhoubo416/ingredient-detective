import { createHmac } from 'node:crypto'
import { Buffer } from 'node:buffer'
import { createError } from 'h3'
import { useRuntimeConfig } from '#imports'
import { extractIngredientLinesWithLlm } from '~/server/utils/ocr-llm'
import {
  extractIngredientLines,
  findLabelIndex,
  ingredientSectionLabels,
  mergeIngredientLines
} from '~/server/utils/ocr-text'
import { assertImageBuffer } from '~/server/utils/request-guard'
import type { TimingMap } from '~/server/utils/timing'
import { recordTiming } from '~/server/utils/timing'

function encodeAliyun(value: string) {
  return encodeURIComponent(value)
    .replace(/\+/g, '%20')
    .replace(/\*/g, '%2A')
    .replace(/%7E/g, '~')
}

function generateSignature(
  params: Record<string, string>,
  method: string,
  accessKeySecret: string
) {
  const sortedKeys = Object.keys(params)
    .filter(key => key !== 'Signature')
    .sort()

  const queryString = sortedKeys
    .map(key => `${encodeAliyun(key)}=${encodeAliyun(params[key] ?? '')}`)
    .join('&')

  const stringToSign = `${method}&${encodeAliyun('/')}&${encodeAliyun(queryString)}`

  return createHmac('sha1', `${accessKeySecret}&`)
    .update(stringToSign)
    .digest('base64')
}

/**
 * 正则优先；多语言包装或解析失败时用一次小请求兜底。
 */
export async function extractIngredientLinesAsync(
  text: string,
  lang: string
): Promise<string[]> {
  const regexMatches = extractIngredientLines(text)

  if (!shouldUseLlmFallback(regexMatches, text, lang)) {
    return regexMatches
  }

  const llmMatches = await extractIngredientLinesWithLlm(text, lang)
  if (llmMatches.length === 0) {
    return regexMatches
  }

  return mergeIngredientLines(regexMatches, llmMatches)
}

function shouldUseLlmFallback(
  regexMatches: string[],
  text: string,
  lang: string
) {
  if (regexMatches.length === 0) {
    return true
  }

  const hasSectionLabel = ingredientSectionLabels.some(
    label => findLabelIndex(text, label) >= 0
  )
  if (hasSectionLabel && regexMatches.length < 2) {
    return true
  }

  const primary = lang.split('-')[0]!.toLowerCase()
  return primary !== 'zh' && regexMatches.length < 3
}

export async function extractIngredientsFromImageBuffer(
  imageBuffer: Buffer,
  timings?: TimingMap,
  lang = 'zh-CN'
) {
  const config = useRuntimeConfig()

  if (!config.aliyunAccessKeyId || !config.aliyunAccessKeySecret) {
    throw createError({
      statusCode: 500,
      statusMessage: 'Aliyun OCR is not configured.'
    })
  }

  const timestamp = new Date().toISOString().replace(/\.\d{3}Z$/, 'Z')
  const nonce = `${Date.now()}`

  const params: Record<string, string> = {
    Action: 'RecognizeGeneral',
    Version: '2021-07-07',
    RegionId: config.aliyunRegionId,
    Format: 'JSON',
    Timestamp: timestamp,
    SignatureMethod: 'HMAC-SHA1',
    SignatureVersion: '1.0',
    SignatureNonce: nonce,
    AccessKeyId: config.aliyunAccessKeyId
  }

  params.Signature = generateSignature(params, 'POST', config.aliyunAccessKeySecret)

  const queryString = Object.entries(params)
    .map(([key, value]) => `${encodeAliyun(key)}=${encodeAliyun(value)}`)
    .join('&')

  const fetchStartedAt = Date.now()
  const response = await fetch(`${config.aliyunOcrEndpoint}/?${queryString}`, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/octet-stream'
    },
    body: new Uint8Array(imageBuffer)
  })
  recordTiming(timings ?? {}, 'ocr.fetch', Date.now() - fetchStartedAt, {
    bytes: imageBuffer.byteLength
  })

  const responseReadStartedAt = Date.now()
  const responseText = await response.text()
  recordTiming(timings ?? {}, 'ocr.read_response', Date.now() - responseReadStartedAt, {
    chars: responseText.length
  })

  if (!response.ok) {
    throw createError({
      statusCode: 502,
      statusMessage: `Aliyun OCR failed: ${responseText}`
    })
  }

  const parseStartedAt = Date.now()
  const payload = JSON.parse(responseText) as {
    Data?: string | { content?: string }
  }

  const rawData = payload.Data
  const nested = typeof rawData === 'string'
    ? JSON.parse(rawData) as { content?: string }
    : rawData
  recordTiming(timings ?? {}, 'ocr.parse_response', Date.now() - parseStartedAt)

  const rawText = nested?.content?.trim() ?? ''
  const extractStartedAt = Date.now()
  const ingredientLines = await extractIngredientLinesAsync(rawText, lang)
  recordTiming(timings ?? {}, 'ocr.extract_lines', Date.now() - extractStartedAt, {
    rawTextLength: rawText.length,
    ingredientCount: ingredientLines.length
  })

  if (!rawText) {
    throw createError({
      statusCode: 422,
      statusMessage: 'No ingredient text could be extracted from the image.'
    })
  }

  return {
    rawText,
    ingredientLines
  }
}

export function decodeBase64Image(input: string) {
  const cleaned = input.replace(/^data:image\/[a-zA-Z0-9.+-]+;base64,/, '')
  const buffer = Buffer.from(cleaned, 'base64')
  assertImageBuffer(buffer)
  return buffer
}
