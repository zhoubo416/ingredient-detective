import { createError, getRouterParam } from 'h3'
import type {
  AnalysisHistoryItem,
  AnalysisSourceType,
  FoodAnalysisResult
} from '~/shared/analysis'
import { normalizeFoodAnalysisResult } from '~/server/utils/analysis'
import { requireApiUser } from '~/server/utils/auth'
import { queryOne } from '~/server/utils/db'

interface DetailRow {
  id: string
  source_type: AnalysisSourceType
  image_filename: string | null
  ingredient_lines: unknown
  raw_ocr_text: string | null
  food_name: string
  health_score: string | number
  result: unknown
  created_at: string | Date
}

function mapDetailRow(row: DetailRow): AnalysisHistoryItem {
  const ingredientLines = Array.isArray(row.ingredient_lines)
    ? row.ingredient_lines.map(item => String(item))
    : []
  const foodName = String(row.food_name)
  const storedResult =
    row.result && typeof row.result === 'object'
      ? (row.result as Record<string, unknown>)
      : {}

  return {
    id: String(row.id),
    sourceType: row.source_type,
    imageFilename: row.image_filename ? String(row.image_filename) : null,
    ingredientLines,
    rawOcrText: row.raw_ocr_text ? String(row.raw_ocr_text) : null,
    foodName,
    healthScore: Number(row.health_score ?? 0),
    createdAt: new Date(row.created_at).toISOString(),
    result: {
      ...normalizeFoodAnalysisResult(storedResult, ingredientLines, {
        foodName,
        healthScore: Number(row.health_score ?? 0),
        analysisTime: new Date(row.created_at).toISOString()
      }),
      detailedStatus:
        storedResult.detailedStatus === 'complete' ||
        storedResult.detailedStatus === 'failed'
          ? (storedResult.detailedStatus as FoodAnalysisResult['detailedStatus'])
          : 'pending',
      detailedError:
        typeof storedResult.detailedError === 'string' ? storedResult.detailedError : ''
    }
  }
}

export default defineEventHandler(async event => {
  const id = getRouterParam(event, 'id')
  if (!id) {
    throw createError({
      statusCode: 400,
      statusMessage: 'Analysis ID is required'
    })
  }

  const user = await requireApiUser(event)

  const row = await queryOne<DetailRow>(
    `select id, source_type, image_filename, ingredient_lines, raw_ocr_text,
            food_name, health_score, result, created_at
     from analysis_results
     where id = $1 and user_id = $2`,
    [id, user.id]
  )

  if (!row) {
    throw createError({
      statusCode: 404,
      statusMessage: 'Analysis not found'
    })
  }

  const history = mapDetailRow(row)

  const isComplete =
    history.result.detailedStatus === 'complete' ||
    history.result.detailedStatus === 'failed'

  return {
    ...history,
    isComplete
  }
})
