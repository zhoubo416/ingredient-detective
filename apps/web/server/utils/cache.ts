import type { FoodAnalysisResult } from '~/shared/analysis'
import {
  ANALYSIS_SCHEMA_VERSION,
  PROMPT_VERSION,
  SCORE_VERSION
} from '~/shared/analysis'
import { query, queryOne } from '~/server/utils/db'

export async function readAnalysisCache(
  cacheKey: string
): Promise<FoodAnalysisResult | null> {
  try {
    const row = await queryOne<{ payload: FoodAnalysisResult }>(
      `select payload from analysis_cache where cache_key = $1`,
      [cacheKey]
    )

    const payload = row?.payload
    if (!payload || typeof payload !== 'object' || !Array.isArray(payload.ingredients)) {
      return null
    }

    void query(
      `update analysis_cache set hits = hits + 1, last_hit_at = now() where cache_key = $1`,
      [cacheKey]
    ).catch(() => undefined)

    return {
      ...payload,
      analysisTime: new Date().toISOString()
    }
  } catch (error) {
    console.warn(
      '[analysis-cache-read-error]',
      error instanceof Error ? error.message : error
    )
    return null
  }
}

export async function writeAnalysisCache(
  cacheKey: string,
  lang: string,
  result: FoodAnalysisResult
) {
  try {
    await query(
      `insert into analysis_cache (
         cache_key, lang, schema_version, score_version, prompt_version, payload, last_hit_at
       ) values ($1,$2,$3,$4,$5,$6::jsonb, now())
       on conflict (cache_key) do nothing`,
      [
        cacheKey,
        lang,
        ANALYSIS_SCHEMA_VERSION,
        SCORE_VERSION,
        PROMPT_VERSION,
        JSON.stringify(result)
      ]
    )
  } catch (error) {
    console.warn(
      '[analysis-cache-write-error]',
      error instanceof Error ? error.message : error
    )
  }
}
