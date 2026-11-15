import { describe, expect, it } from 'vitest'
import type { IngredientAnalysis } from './analysis'
import { computeHealthScore } from './scoring'

function ingredient(
  partial: Partial<IngredientAnalysis> & { ingredientName: string; position: number }
): IngredientAnalysis {
  return {
    category: 'natural',
    function: '',
    nutritionalValue: '',
    riskLevel: 'normal',
    riskReason: '',
    negativeImpact: '',
    actionableAdvice: '',
    isAdditive: false,
    verified: false,
    ...partial
  }
}

describe('computeHealthScore', () => {
  it('returns 0 for an empty ingredient list', () => {
    expect(computeHealthScore({ ingredients: [], processingLevel: 'unknown' })).toEqual({
      score: 0,
      breakdown: []
    })
  })

  it('gives a clean list a perfect score', () => {
    const result = computeHealthScore({
      ingredients: [
        ingredient({ ingredientName: '生牛乳', position: 1 }),
        ingredient({ ingredientName: '水', position: 2 })
      ],
      processingLevel: 'light'
    })
    expect(result.score).toBe(10)
    expect(result.breakdown).toHaveLength(0)
  })

  it('is deterministic for the same input', () => {
    const input = {
      ingredients: [
        ingredient({ ingredientName: '小麦粉', position: 1 }),
        ingredient({ ingredientName: '白砂糖', position: 2 }),
        ingredient({
          ingredientName: '亚硝酸钠',
          position: 3,
          riskLevel: 'high',
          isAdditive: true,
          category: 'additive'
        })
      ],
      processingLevel: 'high' as const
    }
    expect(computeHealthScore(input)).toEqual(computeHealthScore(input))
  })

  it('caps the high-risk deduction at 4 points', () => {
    const ingredients = Array.from({ length: 5 }, (_, index) =>
      ingredient({
        ingredientName: `高风险添加剂${index}`,
        position: index + 1,
        riskLevel: 'high',
        isAdditive: true,
        category: 'additive'
      })
    )
    const result = computeHealthScore({ ingredients, processingLevel: 'medium' })
    const highRisk = result.breakdown.find(item => item.code === 'high_risk_additive')
    expect(highRisk?.delta).toBe(-4)
  })

  it('deducts sugar in the first three non-additive ingredients', () => {
    const result = computeHealthScore({
      ingredients: [
        ingredient({ ingredientName: '白砂糖', position: 1 }),
        ingredient({ ingredientName: '小麦粉', position: 2 })
      ],
      processingLevel: 'medium'
    })
    expect(result.breakdown.some(item => item.code === 'sugar_first')).toBe(true)
    expect(result.score).toBe(8.5)
  })

  it('does not treat a sweetener additive as sugar', () => {
    const result = computeHealthScore({
      ingredients: [
        ingredient({
          ingredientName: '三氯蔗糖',
          position: 1,
          isAdditive: true,
          category: 'additive',
          riskLevel: 'caution'
        }),
        ingredient({ ingredientName: '水', position: 2 })
      ],
      processingLevel: 'light'
    })
    expect(result.breakdown.some(item => item.code === 'sugar_first')).toBe(false)
  })

  it('detects ultra-processed combinations', () => {
    const result = computeHealthScore({
      ingredients: [
        ingredient({ ingredientName: '小麦粉', position: 1 }),
        ingredient({ ingredientName: '食用香精', position: 2, isAdditive: true, category: 'additive' }),
        ingredient({ ingredientName: '柠檬黄', position: 3, isAdditive: true, category: 'additive' }),
        ingredient({ ingredientName: '卡拉胶', position: 4, isAdditive: true, category: 'additive' })
      ],
      processingLevel: 'high'
    })
    expect(result.breakdown.some(item => item.code === 'ultra_processed')).toBe(true)
  })

  it('never goes below zero', () => {
    const ingredients = Array.from({ length: 20 }, (_, index) =>
      ingredient({
        ingredientName: `配料${index}`,
        position: index + 1,
        riskLevel: index < 5 ? 'high' : 'caution',
        isAdditive: true,
        category: 'additive'
      })
    )
    const result = computeHealthScore({ ingredients, processingLevel: 'high' })
    expect(result.score).toBeGreaterThanOrEqual(0)
  })
})
