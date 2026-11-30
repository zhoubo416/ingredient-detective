import { createHash } from 'node:crypto'
import { createError } from 'h3'
import { useRuntimeConfig } from '#imports'
import type {
  CardBack,
  CardFace,
  CardProfileSummary,
  CardRecord,
  CardStats,
  DuelDimension,
  DuelRecord,
  MarketListing,
  UpgradeKind
} from '~/shared/card-game'
import {
  ANALYSIS_BOOST_COST,
  MAX_CHALLENGES_PER_LISTING,
  buildCardBack,
  buildCardFace,
  buildUpgradeOffers,
  cardStats,
  duelPoints,
  isUpgradeKind,
  limitsForLevels,
  resolveOutcome,
  shouldCloseListing,
  upgradeCost
} from '~/shared/card-game'
import { getQuotaWindow } from '~/server/utils/quota'
import { normalizeFoodAnalysisResult } from '~/server/utils/analysis'
import { query, queryOne, withTransaction } from '~/server/utils/db'

interface ProfileRow {
  user_id: string
  points: number
  lifetime_points: number
  analysis_level: number
  duel_level: number
  market_level: number
  wins: number
  losses: number
  draws: number
}

interface CardRow {
  id: string
  user_id: string
  analysis_id: string | null
  fingerprint: string
  food_name: string
  category: string
  card_no: string
  health_value: string | number
  harm_value: string | number
  ingredient_count: number
  additive_count: number
  high_risk_count: number
  caution_count: number
  processing_level: string
  rarity: CardRecord['rarity']
  verification: CardRecord['verification']
  score_version: string
  face: CardFace
  back: CardBack
  created_at: string | Date
}

interface AnalysisRow {
  id: string
  source_type: 'image' | 'manual'
  ingredient_lines: unknown
  food_name: string
  health_score: string | number
  result: unknown
  score_version: string | null
  created_at: string | Date
}

const CARD_COLUMNS = `id, user_id, analysis_id, fingerprint, food_name, category, card_no,
  health_value, harm_value, ingredient_count, additive_count, high_risk_count,
  caution_count, processing_level, rarity, verification, score_version, face, back, created_at`

function currentDayWindow() {
  const offset = Number(useRuntimeConfig().quotaTimezoneOffsetMinutes) || 480
  return getQuotaWindow(offset)
}

export async function ensureProfile(userId: string): Promise<ProfileRow> {
  await query(
    `insert into card_profiles (user_id) values ($1) on conflict (user_id) do nothing`,
    [userId]
  )
  const row = await queryOne<ProfileRow>(
    `select user_id, points, lifetime_points, analysis_level, duel_level, market_level,
            wins, losses, draws
     from card_profiles where user_id = $1`,
    [userId]
  )
  if (!row) {
    throw createError({ statusCode: 500, statusMessage: 'card_profile_unavailable' })
  }
  return row
}

function summaryFromRow(
  row: ProfileRow,
  analysisBonusToday = 0
): CardProfileSummary {
  const levels = {
    analysis: Number(row.analysis_level),
    duel: Number(row.duel_level),
    market: Number(row.market_level)
  }
  return {
    points: Number(row.points),
    lifetimePoints: Number(row.lifetime_points),
    wins: Number(row.wins),
    losses: Number(row.losses),
    draws: Number(row.draws),
    levels,
    limits: limitsForLevels(levels, analysisBonusToday),
    upgrades: buildUpgradeOffers(levels, analysisBonusToday)
  }
}

/** 当天加购的分析次数。 */
export async function getAnalysisBonusToday(userId: string): Promise<number> {
  const { start, end } = currentDayWindow()
  const row = await queryOne<{ count: number }>(
    `select count(*)::int as count from analysis_boosts
     where user_id = $1 and created_at >= $2 and created_at < $3`,
    [userId, start.toISOString(), end.toISOString()]
  )
  return Number(row?.count ?? 0)
}

export async function getProfileSummary(userId: string): Promise<CardProfileSummary> {
  const [row, bonus] = await Promise.all([
    ensureProfile(userId),
    getAnalysisBonusToday(userId)
  ])
  return summaryFromRow(row, bonus)
}

export async function getDailyDuelUsage(userId: string) {
  const { start, end } = currentDayWindow()
  const row = await queryOne<{ count: number }>(
    `select count(*)::int as count from duels
     where challenger_id = $1 and created_at >= $2 and created_at < $3`,
    [userId, start.toISOString(), end.toISOString()]
  )
  return Number(row?.count ?? 0)
}

function buildFingerprint(ingredientLines: string[], scoreVersion: string) {
  const normalized = ingredientLines
    .map(line => line.toLowerCase().replace(/\s+/g, ''))
    .join('|')
  return createHash('sha256')
    .update(`${scoreVersion}::${normalized}`)
    .digest('hex')
}

function buildCardNo(fingerprint: string) {
  return `#${fingerprint.slice(0, 3).toUpperCase()}`
}

function normalizeCategory(foodName: string) {
  const name = foodName.trim()
  return name ? name.slice(0, 20) : '未知品类'
}

export function mapCardRow(row: CardRow): CardRecord {
  return {
    id: row.id,
    analysisId: row.analysis_id,
    foodName: row.food_name,
    category: row.category,
    cardNo: row.card_no,
    healthValue: Number(row.health_value),
    harmValue: Number(row.harm_value),
    ingredientCount: Number(row.ingredient_count),
    additiveCount: Number(row.additive_count),
    highRiskCount: Number(row.high_risk_count),
    cautionCount: Number(row.caution_count),
    processingLevel: row.processing_level as CardRecord['processingLevel'],
    rarity: row.rarity,
    verification: row.verification,
    scoreVersion: row.score_version,
    face: row.face,
    back: row.back,
    usedAsChallenger: false,
    defendedCount: 0,
    createdAt: new Date(row.created_at).toISOString()
  }
}

export async function listMyCards(userId: string): Promise<CardRecord[]> {
  const rows = await query<
    CardRow & { used_as_challenger: boolean; defended_count: number }
  >(
    `select ${CARD_COLUMNS},
       exists(select 1 from duels d where d.challenger_card_id = cards.id)
         as used_as_challenger,
       (select count(*)::int from duels d where d.defender_card_id = cards.id)
         as defended_count
     from cards where user_id = $1 order by created_at desc limit 100`,
    [userId]
  )
  return rows.map(row => ({
    ...mapCardRow(row),
    usedAsChallenger: Boolean(row.used_as_challenger),
    defendedCount: Number(row.defended_count ?? 0)
  }))
}

/** 分析结果铸卡：数值在这里冻结，之后规则升级不影响旧卡。 */
export async function mintCard(userId: string, analysisId: string): Promise<CardRecord> {
  const analysis = await queryOne<AnalysisRow>(
    `select id, source_type, ingredient_lines, food_name, health_score, result,
            score_version, created_at
     from analysis_results where id = $1 and user_id = $2`,
    [analysisId, userId]
  )

  if (!analysis) {
    throw createError({ statusCode: 404, statusMessage: 'analysis_not_found' })
  }

  const ingredientLines = Array.isArray(analysis.ingredient_lines)
    ? analysis.ingredient_lines.map(item => String(item))
    : []
  const result = normalizeFoodAnalysisResult(analysis.result, ingredientLines, {
    foodName: analysis.food_name,
    healthScore: Number(analysis.health_score ?? 0),
    analysisTime: new Date(analysis.created_at).toISOString()
  })

  if (result.ingredients.length === 0) {
    throw createError({
      statusCode: 422,
      statusMessage: 'card_ingredients_missing'
    })
  }

  // 只有图片分析能铸卡：手动输入可以只敲「水」，无法作为对战卡。
  if (analysis.source_type !== 'image') {
    throw createError({
      statusCode: 422,
      statusMessage: 'card_requires_image_analysis'
    })
  }

  const scoreVersion = result.scoreVersion || analysis.score_version || 'unknown'
  const fingerprintSource =
    ingredientLines.length > 0
      ? ingredientLines
      : result.ingredients.map(item => item.ingredientName)
  const fingerprint = buildFingerprint(fingerprintSource, scoreVersion)

  const existing = await queryOne<CardRow>(
    `select ${CARD_COLUMNS} from cards where user_id = $1 and fingerprint = $2`,
    [userId, fingerprint]
  )

  if (existing) {
    throw createError({
      statusCode: 409,
      statusMessage: 'card_already_minted',
      data: { cardId: existing.id }
    })
  }

  const category = normalizeCategory(result.foodName)
  const cardNo = buildCardNo(fingerprint)
  const face = buildCardFace(result, cardNo, category)
  const back = buildCardBack(face, result)
  // 能走到这里的一定是图片分析；历史遗留的手动卡仍以 unverified 保留。
  const verification = 'verified' as const

  const row = await queryOne<CardRow>(
    `insert into cards (
       user_id, analysis_id, fingerprint, food_name, category, card_no,
       health_value, harm_value, ingredient_count, additive_count, high_risk_count,
       caution_count, processing_level, rarity, verification, score_version, face, back
     ) values ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12,$13,$14,$15,$16,$17::jsonb,$18::jsonb)
     on conflict (user_id, fingerprint) do nothing
     returning ${CARD_COLUMNS}`,
    [
      userId,
      analysisId,
      fingerprint,
      result.foodName,
      category,
      cardNo,
      face.healthValue,
      face.harmValue,
      face.ingredientCount,
      face.additiveCount,
      face.highRiskCount,
      face.cautionCount,
      face.processingLevel,
      face.rarity,
      verification,
      scoreVersion,
      JSON.stringify(face),
      JSON.stringify(back)
    ]
  )

  if (!row) {
    throw createError({ statusCode: 409, statusMessage: 'card_already_minted' })
  }

  return mapCardRow(row)
}

export async function getCardOwner(userId: string, cardId: string) {
  return queryOne<CardRow>(
    `select ${CARD_COLUMNS} from cards where id = $1 and user_id = $2`,
    [cardId, userId]
  )
}

export async function createListing(userId: string, cardId: string): Promise<MarketListing> {
  const profile = await ensureProfile(userId)

  const card = await queryOne<CardRow>(
    `select ${CARD_COLUMNS} from cards where id = $1 and user_id = $2`,
    [cardId, userId]
  )
  if (!card) {
    throw createError({ statusCode: 404, statusMessage: 'card_not_found' })
  }
  if (card.verification !== 'verified') {
    throw createError({ statusCode: 422, statusMessage: 'card_not_verified' })
  }

  // 一张卡只能被挑战一次。
  const defended = await queryOne<{ count: number }>(
    `select count(*)::int as count from duels where defender_card_id = $1`,
    [cardId]
  )
  if (Number(defended?.count ?? 0) >= 1) {
    throw createError({
      statusCode: 422,
      statusMessage: 'card_defense_exhausted'
    })
  }

  const limits = limitsForLevels({
    analysis: profile.analysis_level,
    duel: profile.duel_level,
    market: profile.market_level
  })

  const open = await queryOne<{ count: number }>(
    `select count(*)::int as count from market_listings
     where owner_id = $1 and status = 'open'`,
    [userId]
  )
  if (Number(open?.count ?? 0) >= limits.marketSlots) {
    throw createError({
      statusCode: 429,
      statusMessage: 'market_slots_full',
      data: { limit: limits.marketSlots }
    })
  }

  const listing = await queryOne<{
    id: string
    created_at: string | Date
  }>(
    `insert into market_listings (card_id, owner_id, max_challenges)
     values ($1, $2, $3)
     on conflict do nothing
     returning id, created_at`,
    [cardId, userId, MAX_CHALLENGES_PER_LISTING]
  )

  if (!listing) {
    throw createError({ statusCode: 409, statusMessage: 'card_already_listed' })
  }

  return {
    id: listing.id,
    cardId,
    cardBack: card.back,
    ownerLabel: '我的卡',
    rarity: card.rarity,
    challengeCount: 0,
    maxChallenges: MAX_CHALLENGES_PER_LISTING,
    createdAt: new Date(listing.created_at).toISOString(),
    isMine: true
  }
}

export async function cancelListing(userId: string, listingId: string) {
  const row = await queryOne<{ id: string }>(
    `update market_listings
     set status = 'cancelled', closed_at = now()
     where id = $1 and owner_id = $2 and status = 'open'
     returning id`,
    [listingId, userId]
  )
  if (!row) {
    throw createError({ statusCode: 404, statusMessage: 'listing_not_found' })
  }
  return { cancelled: true }
}

export async function listMarket(userId: string): Promise<MarketListing[]> {
  const rows = await query<{
    id: string
    card_id: string
    owner_id: string
    challenge_count: number
    max_challenges: number
    created_at: string | Date
    rarity: CardRecord['rarity']
    back: CardBack
  }>(
    `select l.id, l.card_id, l.owner_id, l.challenge_count, l.max_challenges,
            l.created_at, c.rarity, c.back
     from market_listings l
     join cards c on c.id = l.card_id
     where l.status = 'open'
     order by l.created_at desc
     limit 50`
  )

  return rows.map(row => ({
    id: row.id,
    cardId: row.card_id,
    cardBack: row.back,
    ownerLabel: row.owner_id === userId ? '我的卡' : `侦探 ${row.owner_id.slice(0, 4)}`,
    rarity: row.rarity,
    challengeCount: Number(row.challenge_count),
    maxChallenges: Number(row.max_challenges),
    createdAt: new Date(row.created_at).toISOString(),
    isMine: row.owner_id === userId
  }))
}

export async function challengeListing(
  userId: string,
  listingId: string,
  cardId: string,
  dimension: DuelDimension
): Promise<DuelRecord> {
  if (dimension !== 'health' && dimension !== 'harm') {
    throw createError({ statusCode: 400, statusMessage: 'invalid_dimension' })
  }

  return withTransaction(async client => {
    const listingResult = await client.query<{
      id: string
      card_id: string
      owner_id: string
      status: string
      challenge_count: number
      max_challenges: number
    }>(
      `select id, card_id, owner_id, status, challenge_count, max_challenges
       from market_listings where id = $1 for update`,
      [listingId]
    )
    const listing = listingResult.rows[0]
    if (!listing || listing.status !== 'open') {
      throw createError({ statusCode: 409, statusMessage: 'listing_closed' })
    }
    if (listing.owner_id === userId) {
      throw createError({ statusCode: 403, statusMessage: 'cannot_challenge_self' })
    }
    if (Number(listing.challenge_count) >= Number(listing.max_challenges)) {
      throw createError({ statusCode: 409, statusMessage: 'listing_full' })
    }

    const challengerResult = await client.query<CardRow>(
      `select ${CARD_COLUMNS} from cards where id = $1 and user_id = $2`,
      [cardId, userId]
    )
    const challengerCard = challengerResult.rows[0]
    if (!challengerCard) {
      throw createError({ statusCode: 404, statusMessage: 'card_not_found' })
    }
    if (challengerCard.verification !== 'verified') {
      throw createError({ statusCode: 422, statusMessage: 'card_not_verified' })
    }

    // 一张卡只能作为出战卡使用一次。
    const usedResult = await client.query(
      `select 1 from duels where challenger_card_id = $1 limit 1`,
      [cardId]
    )
    if (usedResult.rowCount) {
      throw createError({ statusCode: 409, statusMessage: 'card_already_used' })
    }

    const defenderResult = await client.query<CardRow>(
      `select ${CARD_COLUMNS} from cards where id = $1`,
      [listing.card_id]
    )
    const defenderCard = defenderResult.rows[0]
    if (!defenderCard) {
      throw createError({ statusCode: 409, statusMessage: 'listing_card_missing' })
    }

    // 先确保双方都有积分账户，再按固定顺序加行锁，避免并发对战互相死锁。
    await client.query(
      `insert into card_profiles (user_id) values ($1), ($2)
       on conflict (user_id) do nothing`,
      [userId, listing.owner_id]
    )
    const lockIds = [userId, listing.owner_id].sort()
    await client.query(
      `select user_id from card_profiles
       where user_id = any($1::uuid[]) order by user_id for update`,
      [lockIds]
    )

    const profileResult = await client.query<ProfileRow>(
      `select user_id, points, lifetime_points, analysis_level, duel_level,
              market_level, wins, losses, draws
       from card_profiles where user_id = $1`,
      [userId]
    )
    const challengerProfile = profileResult.rows[0]
    if (!challengerProfile) {
      throw createError({ statusCode: 500, statusMessage: 'card_profile_unavailable' })
    }

    const limits = limitsForLevels({
      analysis: Number(challengerProfile.analysis_level),
      duel: Number(challengerProfile.duel_level),
      market: Number(challengerProfile.market_level)
    })

    const { start, end } = currentDayWindow()
    const countResult = await client.query<{ count: number }>(
      `select count(*)::int as count from duels
       where challenger_id = $1 and created_at >= $2 and created_at < $3`,
      [userId, start.toISOString(), end.toISOString()]
    )
    if (Number(countResult.rows[0]?.count ?? 0) >= limits.duelsPerDay) {
      throw createError({
        statusCode: 429,
        statusMessage: 'daily_duel_limit',
        data: { limit: limits.duelsPerDay }
      })
    }

    const challengerStats: CardStats = cardStats(challengerCard.face)
    const defenderStats: CardStats = cardStats(defenderCard.face)
    const outcome = resolveOutcome(dimension, challengerStats, defenderStats)
    const rewards = duelPoints(outcome)

    const nextCount = Number(listing.challenge_count) + 1
    // 防守胜出时挂单继续开放，输或平则下架；累计次数仍有上限。
    const closing = shouldCloseListing(
      outcome,
      nextCount,
      Number(listing.max_challenges)
    )
    await client.query(
      `update market_listings
       set challenge_count = $2,
           status = case when $3 then 'closed' else status end,
           closed_at = case when $3 then now() else closed_at end
       where id = $1`,
      [listingId, nextCount, closing]
    )

    const challengerWins = outcome === 'challenger' ? 1 : 0
    const challengerLosses = outcome === 'owner' ? 1 : 0
    const challengerDraws = outcome === 'draw' ? 1 : 0
    const ownerWins = outcome === 'owner' ? 1 : 0
    const ownerLosses = outcome === 'challenger' ? 1 : 0
    const ownerDraws = outcome === 'draw' ? 1 : 0

    await client.query(
      `update card_profiles
       set points = points + $2,
           lifetime_points = lifetime_points + $2,
           wins = wins + $3,
           losses = losses + $4,
           draws = draws + $5,
           updated_at = now()
       where user_id = $1`,
      [
        userId,
        rewards.challenger,
        challengerWins,
        challengerLosses,
        challengerDraws
      ]
    )
    await client.query(
      `update card_profiles
       set points = points + $2,
           lifetime_points = lifetime_points + $2,
           wins = wins + $3,
           losses = losses + $4,
           draws = draws + $5,
           updated_at = now()
       where user_id = $1`,
      [listing.owner_id, rewards.owner, ownerWins, ownerLosses, ownerDraws]
    )

    const duelResult = await client.query<{ id: string; created_at: string | Date }>(
      `insert into duels (
         listing_id, challenger_id, owner_id, challenger_card_id, defender_card_id,
         dimension, challenger_value, defender_value, outcome,
         challenger_points, owner_points
       ) values ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11)
       returning id, created_at`,
      [
        listingId,
        userId,
        listing.owner_id,
        cardId,
        defenderCard.id,
        dimension,
        dimension === 'health' ? challengerStats.healthValue : challengerStats.harmValue,
        dimension === 'health' ? defenderStats.healthValue : defenderStats.harmValue,
        outcome,
        rewards.challenger,
        rewards.owner
      ]
    )

    const duel = duelResult.rows[0]
    if (!duel) {
      throw createError({ statusCode: 500, statusMessage: 'duel_create_failed' })
    }
    return {
      id: duel.id,
      dimension,
      outcome,
      myRole: 'challenger',
      challengerPoints: rewards.challenger,
      ownerPoints: rewards.owner,
      challengerCard: challengerCard.face,
      defenderCard: defenderCard.face,
      seen: false,
      createdAt: new Date(duel.created_at).toISOString()
    } satisfies DuelRecord
  })
}

export async function listDuels(userId: string, limit = 30): Promise<DuelRecord[]> {
  const rows = await query<{
    id: string
    challenger_id: string
    dimension: DuelDimension
    outcome: DuelRecord['outcome']
    challenger_points: number
    owner_points: number
    challenger_face: CardFace
    defender_face: CardFace
    seen_by_challenger: boolean
    seen_by_owner: boolean
    created_at: string | Date
  }>(
    `select d.id, d.challenger_id, d.dimension, d.outcome,
            d.challenger_points, d.owner_points,
            c1.face as challenger_face, c2.face as defender_face,
            d.seen_by_challenger, d.seen_by_owner, d.created_at
     from duels d
     join cards c1 on c1.id = d.challenger_card_id
     join cards c2 on c2.id = d.defender_card_id
     where d.challenger_id = $1 or d.owner_id = $1
     order by d.created_at desc
     limit $2`,
    [userId, Math.min(Math.max(limit, 1), 50)]
  )

  return rows.map(row => {
    const myRole = row.challenger_id === userId ? 'challenger' : 'owner'
    return {
      id: row.id,
      dimension: row.dimension,
      outcome: row.outcome,
      myRole,
      challengerPoints: Number(row.challenger_points),
      ownerPoints: Number(row.owner_points),
      challengerCard: row.challenger_face,
      defenderCard: row.defender_face,
      seen:
        myRole === 'challenger'
          ? Boolean(row.seen_by_challenger)
          : Boolean(row.seen_by_owner),
      createdAt: new Date(row.created_at).toISOString()
    } satisfies DuelRecord
  })
}

export async function markDuelsSeen(userId: string) {
  await query(
    `update duels set seen_by_challenger = true
     where challenger_id = $1 and seen_by_challenger = false`,
    [userId]
  )
  await query(
    `update duels set seen_by_owner = true
     where owner_id = $1 and seen_by_owner = false`,
    [userId]
  )
  return { ok: true }
}

export async function upgradeProfile(
  userId: string,
  kind: UpgradeKind
): Promise<CardProfileSummary> {
  if (!isUpgradeKind(kind)) {
    throw createError({ statusCode: 400, statusMessage: 'invalid_upgrade_kind' })
  }

  return withTransaction(async client => {
    await client.query(
      `insert into card_profiles (user_id) values ($1)
       on conflict (user_id) do nothing`,
      [userId]
    )
    const result = await client.query<ProfileRow>(
      `select user_id, points, lifetime_points, analysis_level, duel_level,
              market_level, wins, losses, draws
       from card_profiles where user_id = $1 for update`,
      [userId]
    )
    const profile = result.rows[0]
    if (!profile) {
      throw createError({ statusCode: 500, statusMessage: 'card_profile_unavailable' })
    }

    // 分析次数是当天加购：固定价格，不累积等级。
    if (kind === 'analysis') {
      if (Number(profile.points) < ANALYSIS_BOOST_COST) {
        throw createError({
          statusCode: 400,
          statusMessage: 'insufficient_points',
          data: { cost: ANALYSIS_BOOST_COST, points: Number(profile.points) }
        })
      }

      await client.query(
        `update card_profiles set points = points - $2, updated_at = now()
         where user_id = $1`,
        [userId, ANALYSIS_BOOST_COST]
      )
      await client.query(
        `insert into analysis_boosts (user_id, cost) values ($1, $2)`,
        [userId, ANALYSIS_BOOST_COST]
      )

      const afterBoost = await client.query<ProfileRow>(
        `select user_id, points, lifetime_points, analysis_level, duel_level,
                market_level, wins, losses, draws
         from card_profiles where user_id = $1`,
        [userId]
      )
      const bonusRow = await client.query<{ count: number }>(
        `select count(*)::int as count from analysis_boosts
         where user_id = $1 and created_at >= $2 and created_at < $3`,
        [userId, currentDayWindow().start.toISOString(), currentDayWindow().end.toISOString()]
      )

      return summaryFromRow(afterBoost.rows[0]!, Number(bonusRow.rows[0]?.count ?? 0))
    }

    const levelKey = `${kind}_level` as 'duel_level' | 'market_level'
    const level = Number(profile[levelKey])
    const offers = buildUpgradeOffers({
      analysis: Number(profile.analysis_level),
      duel: Number(profile.duel_level),
      market: Number(profile.market_level)
    })
    const offer = offers.find(item => item.kind === kind)

    if (!offer || offer.nextCost === null) {
      throw createError({ statusCode: 400, statusMessage: 'upgrade_max_level' })
    }
    if (Number(profile.points) < offer.nextCost) {
      throw createError({
        statusCode: 400,
        statusMessage: 'insufficient_points',
        data: { cost: offer.nextCost, points: Number(profile.points) }
      })
    }

    const cost = upgradeCost(kind, level)
    const updated = await client.query<ProfileRow>(
      `update card_profiles
       set points = points - $2,
           ${levelKey} = ${levelKey} + 1,
           updated_at = now()
       where user_id = $1
       returning user_id, points, lifetime_points, analysis_level, duel_level,
                 market_level, wins, losses, draws`,
      [userId, cost]
    )

    return summaryFromRow(updated.rows[0]!)
  })
}
