import { createError, getQuery } from 'h3'
import type { AnalysisHistoryItem, AnalysisSourceType } from '~/shared/analysis'
import { normalizeFoodAnalysisResult } from '~/server/utils/analysis'
import { requireApiUser } from '~/server/utils/auth'
import { query } from '~/server/utils/db'

interface HistoryRow {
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

export function mapHistoryRow(row: HistoryRow): AnalysisHistoryItem {
  const ingredientLines = Array.isArray(row.ingredient_lines)
    ? row.ingredient_lines.map(item => String(item))
    : []
  const foodName = String(row.food_name)

  return {
    id: String(row.id),
    sourceType: row.source_type,
    imageFilename: row.image_filename ? String(row.image_filename) : null,
    ingredientLines,
    rawOcrText: row.raw_ocr_text ? String(row.raw_ocr_text) : null,
    foodName,
    healthScore: Number(row.health_score ?? 0),
    createdAt: new Date(row.created_at).toISOString(),
    result: normalizeFoodAnalysisResult(row.result, ingredientLines, {
      foodName,
      healthScore: Number(row.health_score ?? 0),
      analysisTime: new Date(row.created_at).toISOString()
    })
  }
}

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  const queryParams = getQuery(event)
  const limit = Math.min(Math.max(Number(queryParams.limit ?? 12), 1), 50)

  const rows = await query<HistoryRow>(
    `select id, source_type, image_filename, ingredient_lines, raw_ocr_text,
            food_name, health_score, result, created_at
     from analysis_results
     where user_id = $1
     order by created_at desc
     limit $2`,
    [user.id, limit]
  )

  if (!rows) {
    throw createError({
      statusCode: 500,
      statusMessage: 'history_query_failed'
    })
  }

  return {
    items: rows.map(row => mapHistoryRow(row))
  }
})
