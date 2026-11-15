import type { AnalysisSourceType, FoodAnalysisResult } from '~/shared/analysis'
import { queryOne } from '~/server/utils/db'

export interface PersistAnalysisParams {
  userId: string
  sourceType: AnalysisSourceType
  imageFilename: string | null
  rawOcrText: string | null
  ingredientLines: string[]
  result: FoodAnalysisResult
  cacheHit: boolean
}

/** 单条 insert，返回真实 UUID；失败返回 null，不阻断响应。 */
export async function persistAnalysisResult(
  params: PersistAnalysisParams
): Promise<string | null> {
  try {
    const row = await queryOne<{ id: string }>(
      `insert into analysis_results (
         user_id, source_type, image_filename, raw_ocr_text, ingredient_lines,
         food_name, health_score, result, cache_hit, schema_version,
         score_version, score_breakdown
       ) values ($1,$2,$3,$4,$5::jsonb,$6,$7,$8::jsonb,$9,$10,$11,$12::jsonb)
       returning id`,
      [
        params.userId,
        params.sourceType,
        params.imageFilename,
        params.rawOcrText,
        JSON.stringify(params.ingredientLines),
        params.result.foodName,
        params.result.healthScore,
        JSON.stringify(params.result),
        params.cacheHit,
        params.result.schemaVersion,
        params.result.scoreVersion,
        JSON.stringify(params.result.scoreBreakdown ?? [])
      ]
    )

    return row?.id ?? null
  } catch (error) {
    console.error(
      '[db-insert-error]',
      error instanceof Error ? error.message : String(error)
    )
    return null
  }
}
