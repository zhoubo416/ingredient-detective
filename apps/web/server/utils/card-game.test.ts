import { describe, expect, it } from 'vitest'
import type { FoodAnalysisResult, IngredientAnalysis } from '~/shared/analysis'
import {
  buildCardBack,
  buildCardFace,
  buildMaskedPreview,
  compareCardStats,
  computeHarmValue,
  computeRarity,
  duelPoints,
  buildUpgradeOffers,
  limitsForBoosts,
  resolveOutcome,
  shouldCloseListing,
  upgradeCost
} from '~/shared/card-game'

function ingredient(
  position: number,
  name: string,
  overrides: Partial<IngredientAnalysis> = {}
): IngredientAnalysis {
  return {
    ingredientName: name,
    category: overrides.category ?? 'natural',
    function: overrides.function ?? '原料',
    nutritionalValue: '',
    riskLevel: overrides.riskLevel ?? 'normal',
    riskReason: '',
    negativeImpact: '',
    actionableAdvice: '',
    isAdditive: overrides.isAdditive ?? false,
    position,
    verified: overrides.verified ?? true
  }
}

function result(overrides: Partial<FoodAnalysisResult> = {}): FoodAnalysisResult {
  return {
    schemaVersion: 2,
    foodName: '饮料',
    ingredients: [
      ingredient(1, '水'),
      ingredient(2, '白砂糖', { riskLevel: 'caution' }),
      ingredient(3, '柠檬酸', { isAdditive: true, category: 'additive', riskLevel: 'safe' }),
      ingredient(4, '苯甲酸钠', { isAdditive: true, category: 'additive', riskLevel: 'high' })
    ],
    healthScore: 5.5,
    scoreVersion: 'test-r1',
    scoreBreakdown: [],
    compliance: { status: 'no_obvious_issue', description: '', issues: [] },
    processing: { level: 'high', description: '', score: 0 },
    overallAssessment: '',
    recommendations: '',
    warnings: [],
    analysisTime: '2026-11-21T00:00:00.000Z',
    ...overrides
  }
}

describe('card values', () => {
  it('combines high risk, caution and compliance issues into harm value', () => {
    const value = computeHarmValue(
      result({
        compliance: { status: 'check_label', description: '', issues: ['标签不合规'] }
      })
    )
    // 1 high × 3 + 1 caution × 1 + 1 issue × 1.5
    expect(value).toBe(5.5)
  })

  it('caps harm value at 20', () => {
    const ingredients = Array.from({ length: 10 }, (_, index) =>
      ingredient(index + 1, `高危${index}`, { isAdditive: true, riskLevel: 'high' })
    )
    expect(computeHarmValue(result({ ingredients }))).toBe(20)
  })

  it('marks either extreme as legendary regardless of direction', () => {
    expect(computeRarity(9, 1, 0)).toBe('legendary')
    expect(computeRarity(3, 12, 9)).toBe('legendary')
    expect(computeRarity(7.5, 3, 2)).toBe('epic')
    expect(computeRarity(6, 2, 1)).toBe('rare')
    expect(computeRarity(5, 1, 1)).toBe('common')
  })
})

describe('card back clues', () => {
  it('reveals natural ingredients and masks additives and risky items', () => {
    const preview = buildMaskedPreview(result().ingredients)
    expect(preview[0]).toEqual({ label: '水', masked: false })
    expect(preview[1]).toEqual({ label: '███', masked: true })
    expect(preview[2]?.masked).toBe(true)
    expect(preview[3]?.masked).toBe(true)
  })

  it('always hides at least one slot when everything looks safe', () => {
    const preview = buildMaskedPreview([
      ingredient(1, '水'),
      ingredient(2, '燕麦'),
      ingredient(3, '牛奶')
    ])
    expect(preview.some(item => item.masked)).toBe(true)
  })

  it('builds a face and back without exposing brand or raw text', () => {
    const face = buildCardFace(result(), '#ABC', '饮料')
    const back = buildCardBack(face, result())

    expect(face.healthValue).toBe(5.5)
    expect(face.harmValue).toBe(4)
    expect(face.additiveCount).toBe(2)
    expect(back.category).toBe('饮料')
    expect(back.preview).toHaveLength(4)
    expect(back.ingredientCount).toBe(4)
  })
})

describe('duel resolution', () => {
  const base = {
    healthValue: 6,
    harmValue: 3,
    additiveCount: 2,
    ingredientCount: 5,
    highRiskCount: 0,
    cautionCount: 1
  }

  it('compares the chosen dimension only', () => {
    const challenger = { ...base, healthValue: 4, harmValue: 9 }
    const defender = { ...base, healthValue: 7, harmValue: 2 }

    expect(resolveOutcome('health', challenger, defender)).toBe('owner')
    expect(resolveOutcome('harm', challenger, defender)).toBe('challenger')
  })

  it('breaks ties by fewer additives and then fewer ingredients on health', () => {
    const challenger = { ...base, healthValue: 6, additiveCount: 1 }
    const defender = { ...base, healthValue: 6, additiveCount: 3 }
    expect(compareCardStats('health', challenger, defender)).toBe(1)

    expect(
      compareCardStats(
        'health',
        { ...base, additiveCount: 2, ingredientCount: 4 },
        { ...base, additiveCount: 2, ingredientCount: 6 }
      )
    ).toBe(1)
  })

  it('breaks ties by high risk and caution counts on harm', () => {
    expect(
      compareCardStats(
        'harm',
        { ...base, harmValue: 5, highRiskCount: 2 },
        { ...base, harmValue: 5, highRiskCount: 1 }
      )
    ).toBe(1)
    expect(
      compareCardStats(
        'harm',
        { ...base, harmValue: 5, highRiskCount: 1, cautionCount: 3 },
        { ...base, harmValue: 5, highRiskCount: 1, cautionCount: 2 }
      )
    ).toBe(1)
  })

  it('returns a draw when both dimensions and tie-breakers match', () => {
    expect(resolveOutcome('health', base, { ...base })).toBe('draw')
  })

  it('awards points to both sides', () => {
    expect(duelPoints('challenger')).toEqual({ challenger: 30, owner: 4 })
    expect(duelPoints('owner')).toEqual({ challenger: 6, owner: 25 })
    expect(duelPoints('draw')).toEqual({ challenger: 12, owner: 10 })
  })

  it('keeps the listing open only when the defender wins', () => {
    expect(shouldCloseListing('owner', 1, 3)).toBe(false)
    expect(shouldCloseListing('owner', 2, 3)).toBe(false)
    expect(shouldCloseListing('owner', 3, 3)).toBe(true)
    expect(shouldCloseListing('challenger', 1, 3)).toBe(true)
    expect(shouldCloseListing('draw', 1, 3)).toBe(true)
  })
})

describe('limits and upgrades', () => {
  it('raises limits per level', () => {
    expect(limitsForBoosts({ analysis: 0, duel: 0, market: 0 })).toEqual({
      analysisPerDay: 3,
      duelsPerDay: 5,
      marketSlots: 3
    })
    // 当天加购逐次叠加，次日归零
    expect(limitsForBoosts({ analysis: 2, duel: 3, market: 1 })).toEqual({
      analysisPerDay: 5,
      duelsPerDay: 8,
      marketSlots: 4
    })
  })

  it('分析加购固定价，其余升级按等级翻倍', () => {
    expect(upgradeCost('analysis', 0)).toBe(60)
    expect(upgradeCost('analysis', 3)).toBe(60)
    expect(upgradeCost('duel', 0)).toBe(80)
    expect(upgradeCost('market', 2)).toBe(200)
  })

  it('三项升级都是当天有效的加购项', () => {
    const offers = buildUpgradeOffers({ analysis: 2, duel: 1, market: 0 })

    for (const offer of offers) {
      expect(offer.daily).toBe(true)
      expect(offer.maxLevel).toBe(0)
    }

    const analysis = offers.find(item => item.kind === 'analysis')!
    expect(analysis.level).toBe(2)
    expect(analysis.nextCost).toBe(60) // 固定价

    const duel = offers.find(item => item.kind === 'duel')!
    expect(duel.level).toBe(1)
    expect(duel.nextCost).toBe(160) // 80 × 2^1

    const market = offers.find(item => item.kind === 'market')!
    expect(market.level).toBe(0)
    expect(market.nextCost).toBe(50)
  })
})
