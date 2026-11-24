import type { H3Event } from 'h3'
import { createError, getHeader, readBody, readMultipartFormData } from 'h3'
import { z } from 'zod'
import type { AnalysisSourceType } from '~/shared/analysis'
import { normalizeIngredientLines } from '~/shared/analysis'
import type { UserHealthProfileContext } from '~/server/utils/analysis'
import {
  decodeBase64Image,
  extractIngredientsFromImageBuffer
} from '~/server/utils/ocr'
import { assertImageBuffer, assertImageType, assertUploadSize } from '~/server/utils/request-guard'
import type { TimingMap } from '~/server/utils/timing'
import { measureTiming } from '~/server/utils/timing'

const healthProfileSchema = z.object({
  gender: z.string().trim().optional(),
  heightCm: z.number().positive().max(260).optional(),
  weightKg: z.number().positive().max(500).optional(),
  healthConditions: z.array(z.string().trim().min(1).max(100)).max(20).optional()
})

const bodySchema = z.object({
  ingredientsText: z.string().trim().optional(),
  imageBase64: z.string().trim().optional(),
  filename: z.string().trim().optional(),
  productName: z.string().trim().optional(),
  userHealthProfile: healthProfileSchema.optional()
})

export interface ParsedAnalysisInput {
  sourceType: AnalysisSourceType
  productName: string
  ingredientLines: string[]
  rawOcrText: string | null
  imageFilename: string | null
  userHealthProfile: UserHealthProfileContext | null
  lang: string
}

const SUPPORTED_LANGS = ['zh', 'en', 'ja', 'ko']

export function parseAcceptLanguage(header: string): string {
  const primary = header.split(',')[0]!.trim()
  const code = primary.split('-')[0]!.toLowerCase()
  return SUPPORTED_LANGS.includes(code) ? (code === 'zh' ? 'zh-CN' : code) : 'zh-CN'
}

export function resolveRequestLang(event: H3Event) {
  return parseAcceptLanguage(getHeader(event, 'accept-language') ?? 'zh-CN')
}

/**
 * 解析 multipart 或 JSON 请求，并在需要时执行 OCR。
 * 结果直接可用于 runAnalysisStream。
 */
export async function parseAnalysisInput(
  event: H3Event,
  timings: TimingMap
): Promise<ParsedAnalysisInput> {
  assertUploadSize(event)

  const contentType = event.node.req.headers['content-type'] ?? ''
  const lang = resolveRequestLang(event)

  let productName = ''
  let sourceType: AnalysisSourceType = 'manual'
  let imageFilename: string | null = null
  let ingredientLines: string[] = []
  let rawOcrText: string | null = null
  let userHealthProfile: UserHealthProfileContext | null = null
  let imageBuffer: Buffer | null = null

  if (contentType.includes('multipart/form-data')) {
    const formData = await measureTiming(timings, 'request.parse_multipart', () =>
      readMultipartFormData(event)
    )
    const imagePart = formData?.find(
      part => part.type?.startsWith('image/') || part.name === 'image'
    )
    const ingredientPart = formData?.find(part => part.name === 'ingredientsText')
    const productPart = formData?.find(part => part.name === 'productName')
    const healthProfilePart = formData?.find(part => part.name === 'userHealthProfile')

    productName = productPart?.data?.toString('utf8').trim() ?? ''

    if (healthProfilePart?.data?.length) {
      try {
        const parsed = JSON.parse(healthProfilePart.data.toString('utf8'))
        const validated = healthProfileSchema.safeParse(parsed)
        if (validated.success) {
          userHealthProfile = validated.data
        }
      } catch {
        // 忽略非法的健康档案
      }
    }

    if (imagePart?.data?.length) {
      assertImageType(imagePart.type, imagePart.data)
      assertImageBuffer(imagePart.data)
      sourceType = 'image'
      imageFilename = imagePart.filename ?? null
      imageBuffer = imagePart.data
    } else if (ingredientPart?.data?.length) {
      ingredientLines = normalizeIngredientLines(ingredientPart.data.toString('utf8'))
    }
  } else {
    const rawBody = await measureTiming(timings, 'request.read_body', () => readBody(event))
    const body = bodySchema.parse(rawBody)
    productName = body.productName ?? ''
    userHealthProfile = body.userHealthProfile ?? null

    if (body.imageBase64) {
      sourceType = 'image'
      imageFilename = body.filename ?? null
      imageBuffer = decodeBase64Image(body.imageBase64)
    } else if (body.ingredientsText) {
      ingredientLines = normalizeIngredientLines(body.ingredientsText)
    }
  }

  // 客户端已经带上了 OCR 后的确认文本（用户可能改过），就不再重复 OCR。
  if (imageBuffer && ingredientLines.length === 0) {
    const buffer = imageBuffer
    const ocr = await measureTiming(
      timings,
      'ocr.total',
      () => extractIngredientsFromImageBuffer(buffer, timings, lang),
      { bytes: buffer.byteLength }
    )
    rawOcrText = ocr.rawText
    ingredientLines = ocr.ingredientLines
  }

  if (ingredientLines.length === 0) {
    throw createError({
      statusCode: 422,
      statusMessage: 'missing_ingredient_input'
    })
  }

  return {
    sourceType,
    productName: productName.trim(),
    ingredientLines,
    rawOcrText,
    imageFilename,
    userHealthProfile,
    lang
  }
}
