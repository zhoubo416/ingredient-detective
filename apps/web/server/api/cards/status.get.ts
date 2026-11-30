import { createError, getQuery } from 'h3'
import { requireApiUser } from '~/server/utils/auth'
import { mapCardRow } from '~/server/utils/card-game'
import { queryOne } from '~/server/utils/db'

/**
 * 查询某条分析是否已经铸成卡牌。
 *
 * 分析结果页在打开历史记录时需要知道「这张卡是不是已经铸过」，
 * 避免重复显示铸卡入口。
 */
export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  const analysisId = String(getQuery(event).analysisId ?? '').trim()

  if (!analysisId) {
    throw createError({ statusCode: 400, statusMessage: 'analysis_id_required' })
  }

  const row = await queryOne<Parameters<typeof mapCardRow>[0]>(
    `select id, user_id, analysis_id, fingerprint, food_name, category, card_no,
            health_value, harm_value, ingredient_count, additive_count,
            high_risk_count, caution_count, processing_level, rarity,
            verification, score_version, face, back, created_at
     from cards
     where user_id = $1 and analysis_id = $2
     limit 1`,
    [user.id, analysisId]
  )

  if (!row) {
    return { minted: false, card: null }
  }

  const card = mapCardRow(row)
  const defended = await queryOne<{ count: number }>(
    `select count(*)::int as count from duels where defender_card_id = $1`,
    [card.id]
  )

  return {
    minted: true,
    card: {
      ...card,
      defendedCount: Number(defended?.count ?? 0)
    }
  }
})
