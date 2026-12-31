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

  // The client supplies consecutive local midnights in UTC, including DST changes.
  const byDay = queryParams.start !== undefined || queryParams.end !== undefined
  const start = Date.parse(String(queryParams.start))
  const end = Date.parse(String(queryParams.end))
  if (byDay && (!Number.isFinite(start) || !Number.isFinite(end) || end <= start || end - start > 26 * 3600000)) {
    throw createError({ statusCode: 400, statusMessage: 'invalid_day' })
  }
  const window = byDay ? 'and created_at >= $2 and created_at < $3' : ''
  const order = byDay ? 'order by created_at desc' : 'order by created_at desc limit $2'
  const params = byDay ? [user.id, new Date(start), new Date(end)] : [user.id, limit]
  const rows = await query<HistoryRow>(
    `select id, source_type, image_filename, ingredient_lines, raw_ocr_text,
            food_name, health_score, result, created_at
     from analysis_results
     where user_id = $1 ${window} ${order}`,
    params
  )

  if (!rows) {
    throw createError({
      statusCode: 500,
      statusMessage: 'history_query_failed'
    })
  }

  // Older clients only consume ingredient results.
  const meals = queryParams.includeMeals === '1' ? await query(
    `select id, logged_at as "createdAt", result, portions, included, meal_type as "mealType"
     from (select id, coalesce(captured_at, created_at) as logged_at, result, portions, included, meal_type
           from calorie_results where user_id = $1 and deleted_at is null) entries
     ${byDay ? 'where logged_at >= $2 and logged_at < $3' : ''}
     order by logged_at desc ${byDay ? '' : 'limit $2'}`, params
  ) : undefined

  return {
    meals,
    items: rows.map(row => mapHistoryRow(row))
  }
})
