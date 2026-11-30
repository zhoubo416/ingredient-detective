import type {
  FoodAnalysisResult,
  IngredientAnalysis,
  ProcessingLevel,
  RiskLevel
} from './analysis'

/**
 * 卡牌对决的纯规则模块：不依赖数据库和网络，服务端与测试共用。
 * 所有卡牌数值在铸造时由这里算出并冻结，结算时只读冻结值。
 */

export const CARD_SCHEMA_VERSION = 1

export const STARTING_POINTS = 100
export const BASE_ANALYSIS_LIMIT = 3
/** 当天额外增加 1 次分析的固定价格 */
export const ANALYSIS_BOOST_COST = 60
export const BASE_DAILY_DUELS = 5
export const BASE_MARKET_SLOTS = 3
/** 一张卡被挑战一次后即下架；作为出战卡也只能使用一次。 */
export const MAX_CHALLENGES_PER_LISTING = 3

export type CardRarity = 'common' | 'rare' | 'epic' | 'legendary'
export type CardVerification = 'verified' | 'unverified'
export type DuelDimension = 'health' | 'harm'
export type DuelOutcome = 'challenger' | 'owner' | 'draw'
export type UpgradeKind = 'analysis' | 'duel' | 'market'

export interface CardIngredientView {
  name: string
  position: number
  isAdditive: boolean
  riskLevel: RiskLevel
  role: string
  masked: boolean
}

export interface CardFace {
  /** 品类，不包含品牌和包装信息 */
  category: string
  cardNo: string
  healthValue: number
  harmValue: number
  ingredientCount: number
  additiveCount: number
  highRiskCount: number
  cautionCount: number
  processingLevel: ProcessingLevel
  rarity: CardRarity
  ingredients: CardIngredientView[]
  highlight: string
  scoreVersion: string
}

export interface MaskedIngredient {
  label: string
  masked: boolean
}

export interface CardBack {
  category: string
  cardNo: string
  rarity: CardRarity
  ingredientCount: number
  additiveCount: number
  highRiskCount: number
  processingLevel: ProcessingLevel
  preview: MaskedIngredient[]
  hint: string
}

export interface CardStats {
  healthValue: number
  harmValue: number
  additiveCount: number
  ingredientCount: number
  highRiskCount: number
  cautionCount: number
}

export interface CardRecord {
  id: string
  analysisId: string | null
  foodName: string
  category: string
  cardNo: string
  healthValue: number
  harmValue: number
  ingredientCount: number
  additiveCount: number
  highRiskCount: number
  cautionCount: number
  processingLevel: ProcessingLevel
  rarity: CardRarity
  verification: CardVerification
  scoreVersion: string
  face: CardFace
  back: CardBack
  /** 是否已经作为出战卡打过一场 */
  usedAsChallenger: boolean
  /** 被挑战过的次数（上限 1） */
  defendedCount: number
  createdAt: string
}

export interface MarketListing {
  id: string
  cardId: string
  cardBack: CardBack
  ownerLabel: string
  rarity: CardRarity
  challengeCount: number
  maxChallenges: number
  createdAt: string
  isMine: boolean
}

export interface DuelRecord {
  id: string
  dimension: DuelDimension
  outcome: DuelOutcome
  myRole: 'challenger' | 'owner'
  challengerPoints: number
  ownerPoints: number
  challengerCard: CardFace
  defenderCard: CardFace
  seen: boolean
  createdAt: string
}

export interface CardLevels {
  analysis: number
  duel: number
  market: number
}

export interface CardLimits {
  analysisPerDay: number
  duelsPerDay: number
  marketSlots: number
}

export interface UpgradeOffer {
  kind: UpgradeKind
  label: string
  description: string
  level: number
  maxLevel: number
  nextCost: number | null
  /** true 表示当天有效：购买次数不累积等级，次日归零 */
  daily: boolean
}

export interface CardProfileSummary {
  points: number
  lifetimePoints: number
  wins: number
  losses: number
  draws: number
  levels: CardLevels
  limits: CardLimits
  upgrades: UpgradeOffer[]
}

interface UpgradeDef {
  kind: UpgradeKind
  label: string
  description: string
  perLevel: number
  maxLevel: number
  baseCost: number
}

const UPGRADE_DEFS: Record<UpgradeKind, UpgradeDef> = {
  analysis: {
    kind: 'analysis',
    label: '今日分析 +1',
    description: '当天分析次数 +1，次日恢复',
    perLevel: 1,
    maxLevel: 0,
    baseCost: ANALYSIS_BOOST_COST
  },
  duel: {
    kind: 'duel',
    label: '出战强化',
    description: '每日出战次数 +2',
    perLevel: 2,
    maxLevel: 5,
    baseCost: 80
  },
  market: {
    kind: 'market',
    label: '市场扩张',
    description: '同时挂卡数 +2',
    perLevel: 2,
    maxLevel: 5,
    baseCost: 50
  }
}

export const UPGRADE_KINDS: UpgradeKind[] = ['analysis', 'duel', 'market']

export function isUpgradeKind(value: unknown): value is UpgradeKind {
  return value === 'analysis' || value === 'duel' || value === 'market'
}

export function upgradeCost(kind: UpgradeKind, level: number) {
  const def = UPGRADE_DEFS[kind]
  // 分析加购是固定价，其余升级按等级翻倍。
  if (kind === 'analysis') return ANALYSIS_BOOST_COST
  return def.baseCost * Math.pow(2, level)
}

export function upgradeLabel(kind: UpgradeKind) {
  return UPGRADE_DEFS[kind].label
}

export function limitsForLevels(
  levels: CardLevels,
  analysisBonusToday = 0
): CardLimits {
  return {
    // 分析次数不再永久累加：基础 3 次 + 当天额外购买次数。
    analysisPerDay: BASE_ANALYSIS_LIMIT + Math.max(0, Math.floor(analysisBonusToday)),
    duelsPerDay: BASE_DAILY_DUELS + UPGRADE_DEFS.duel.perLevel * levels.duel,
    marketSlots: BASE_MARKET_SLOTS + UPGRADE_DEFS.market.perLevel * levels.market
  }
}

export function buildUpgradeOffers(
  levels: CardLevels,
  analysisBonusToday = 0
): UpgradeOffer[] {
  return UPGRADE_KINDS.map(kind => {
    if (kind === 'analysis') {
      return {
        kind,
        label: UPGRADE_DEFS.analysis.label,
        description: UPGRADE_DEFS.analysis.description,
        level: Math.max(0, Math.floor(analysisBonusToday)),
        maxLevel: 0,
        nextCost: ANALYSIS_BOOST_COST,
        daily: true
      }
    }

    const def = UPGRADE_DEFS[kind]
    const level = levels[kind]
    return {
      kind,
      label: def.label,
      description: def.description,
      level,
      maxLevel: def.maxLevel,
      nextCost: level >= def.maxLevel ? null : upgradeCost(kind, level),
      daily: false
    }
  })
}

function round1(value: number) {
  return Math.round(value * 10) / 10
}

function clamp(value: number, min: number, max: number) {
  return Math.max(min, Math.min(max, value))
}

export function computeHarmValue(result: FoodAnalysisResult): number {
  const highRisk = result.ingredients.filter(item => item.riskLevel === 'high').length
  const caution = result.ingredients.filter(item => item.riskLevel === 'caution').length
  const issues = result.compliance.issues.length

  return round1(clamp(highRisk * 3 + caution * 1 + issues * 1.5, 0, 20))
}

export function computeRarity(
  healthValue: number,
  harmValue: number,
  additiveCount: number
): CardRarity {
  if ((healthValue >= 8.5 && additiveCount <= 1) || harmValue >= 12) {
    return 'legendary'
  }
  if (healthValue >= 7.5 || harmValue >= 8 || additiveCount >= 8) {
    return 'epic'
  }
  if (healthValue >= 6 || harmValue >= 5 || additiveCount >= 5) {
    return 'rare'
  }
  return 'common'
}

export function shouldMaskIngredient(ingredient: IngredientAnalysis) {
  return (
    ingredient.isAdditive ||
    ingredient.riskLevel === 'high' ||
    ingredient.riskLevel === 'caution'
  )
}

function maskLabel(name: string) {
  return '█'.repeat(clamp(name.length || 2, 2, 4))
}

export function buildMaskedPreview(
  ingredients: IngredientAnalysis[]
): MaskedIngredient[] {
  const sorted = [...ingredients].sort((a, b) => a.position - b.position).slice(0, 6)
  const preview = sorted.map(item => ({
    label: shouldMaskIngredient(item) ? maskLabel(item.ingredientName) : item.ingredientName,
    masked: shouldMaskIngredient(item)
  }))

  // 至少留一格悬念：如果前六项全是可以公开的天然配料，把第三项遮掉。
  if (preview.length > 0 && !preview.some(item => item.masked)) {
    const index = Math.min(2, preview.length - 1)
    const hidden = sorted[index]
    if (hidden) {
      preview[index] = {
        label: maskLabel(hidden.ingredientName),
        masked: true
      }
    }
  }

  return preview
}

function buildHighlight(result: FoodAnalysisResult, healthValue: number): string {
  const highRisk = result.ingredients.find(item => item.riskLevel === 'high')
  if (highRisk) {
    return `争议成分：${highRisk.ingredientName}`
  }
  const caution = result.ingredients.find(item => item.riskLevel === 'caution')
  if (caution) {
    return `需留意：${caution.ingredientName}`
  }
  if (healthValue >= 8) {
    return '配料表极简'
  }
  return '未发现明显争议成分'
}

export function buildCardFace(
  result: FoodAnalysisResult,
  cardNo: string,
  category: string
): CardFace {
  const ingredients = [...result.ingredients].sort((a, b) => a.position - b.position)
  const healthValue = round1(clamp(result.healthScore, 0, 10))
  const harmValue = computeHarmValue(result)
  const additiveCount = ingredients.filter(item => item.isAdditive).length
  const highRiskCount = ingredients.filter(item => item.riskLevel === 'high').length
  const cautionCount = ingredients.filter(item => item.riskLevel === 'caution').length

  return {
    category,
    cardNo,
    healthValue,
    harmValue,
    ingredientCount: ingredients.length,
    additiveCount,
    highRiskCount,
    cautionCount,
    processingLevel: result.processing.level,
    rarity: computeRarity(healthValue, harmValue, additiveCount),
    ingredients: ingredients.map(item => ({
      name: item.ingredientName,
      position: item.position,
      isAdditive: item.isAdditive,
      riskLevel: item.riskLevel,
      role: item.function,
      masked: shouldMaskIngredient(item)
    })),
    highlight: buildHighlight(result, healthValue),
    scoreVersion: result.scoreVersion
  }
}

export function buildCardBack(face: CardFace, result: FoodAnalysisResult): CardBack {
  return {
    category: face.category,
    cardNo: face.cardNo,
    rarity: face.rarity,
    ingredientCount: face.ingredientCount,
    additiveCount: face.additiveCount,
    highRiskCount: face.highRiskCount,
    processingLevel: face.processingLevel,
    preview: buildMaskedPreview(result.ingredients),
    hint:
      face.highRiskCount > 0
        ? `${face.highRiskCount} 项成分被标注为高危`
        : face.additiveCount >= 5
          ? '添加剂数量偏多'
          : face.healthValue >= 8
            ? '配料表看起来相当干净'
            : '数据已锁定，翻牌揭晓'
  }
}

export function cardStats(face: CardFace): CardStats {
  return {
    healthValue: face.healthValue,
    harmValue: face.harmValue,
    additiveCount: face.additiveCount,
    ingredientCount: face.ingredientCount,
    highRiskCount: face.highRiskCount,
    cautionCount: face.cautionCount
  }
}

/**
 * 返回 1 表示先手方胜，-1 表示后手方胜，0 表示平局。
 * 平局裁决顺序固定，保证同样的输入永远得到同样的结果。
 */
export function compareCardStats(
  dimension: DuelDimension,
  challenger: CardStats,
  defender: CardStats
): 1 | 0 | -1 {
  const compare = (a: number, b: number): 1 | 0 | -1 => (a === b ? 0 : a > b ? 1 : -1)

  if (dimension === 'health') {
    const primary = compare(challenger.healthValue, defender.healthValue)
    if (primary !== 0) return primary

    const additive = compare(defender.additiveCount, challenger.additiveCount)
    if (additive !== 0) return additive

    return compare(defender.ingredientCount, challenger.ingredientCount)
  }

  const primary = compare(challenger.harmValue, defender.harmValue)
  if (primary !== 0) return primary

  const highRisk = compare(challenger.highRiskCount, defender.highRiskCount)
  if (highRisk !== 0) return highRisk

  return compare(challenger.cautionCount, defender.cautionCount)
}

export function resolveOutcome(
  dimension: DuelDimension,
  challenger: CardStats,
  defender: CardStats
): DuelOutcome {
  const result = compareCardStats(dimension, challenger, defender)
  if (result === 1) return 'challenger'
  if (result === -1) return 'owner'
  return 'draw'
}

export function duelPoints(outcome: DuelOutcome): {
  challenger: number
  owner: number
} {
  switch (outcome) {
    case 'challenger':
      return { challenger: 30, owner: 4 }
    case 'owner':
      return { challenger: 6, owner: 25 }
    default:
      return { challenger: 12, owner: 10 }
  }
}

/**
 * 防守胜出时挂单继续留在市场，输或平则下架。
 * 无论胜负，累计被挑战次数达到上限后都会关闭。
 */
export function shouldCloseListing(
  outcome: DuelOutcome,
  nextChallengeCount: number,
  maxChallenges: number
) {
  if (outcome !== 'owner') {
    return true
  }
  return nextChallengeCount >= maxChallenges
}

export function duelDimensionLabel(dimension: DuelDimension) {
  return dimension === 'health' ? '健康性' : '有害性'
}

export function duelOutcomeLabel(outcome: DuelOutcome) {
  switch (outcome) {
    case 'challenger':
      return '挑战者胜'
    case 'owner':
      return '防守方胜'
    default:
      return '平局'
  }
}
