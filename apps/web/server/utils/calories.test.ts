import { describe, expect, it } from 'vitest'
import { mealTimestamp, parseMeal } from './calories'

const rice = { name: '米饭', grams: 150, kcal: 174, low: 140, high: 200, protein: 4, carbs: 38, fat: 0.5 }
describe('meal estimates', () => {
  it('computes totals and discards model-supplied totals and private fields', () => {
    const result = parseMeal(JSON.stringify({
      title: '两份米饭', items: [rice, rice], totals: { kcal: 1 }, personalized: true, image: 'x'
    }), false)
    expect(result.totals).toEqual({ kcal: 348, low: 280, high: 400, protein: 8, carbs: 76, fat: 1 })
    expect(result.personalized).toBe(false)
    expect(result).not.toHaveProperty('image')
  })
  it('keeps the selected nutrient and tips and tolerates missing suggestions', () => {
    const portionTips = { less: '少', more: '多', same: '不变' }
    const input = { title: '米饭', items: [rice], focus: 'carbs', portionTips }
    expect(parseMeal(JSON.stringify(input), true)).toMatchObject({ focus: 'carbs', portionTips, personalized: true })
    const fallback = parseMeal(JSON.stringify({ ...input, focus: 'invalid', portionTips: {} }), false)
    expect(fallback.focus).toBe('kcal')
    expect(fallback.portionTips).toBeUndefined()
  })
  it('rejects non-food and malformed responses before persistence', () => {
    expect(() => parseMeal('{"food":false}', false)).toThrow('no_food')
    expect(() => parseMeal('invalid', true)).toThrow('invalid_meal')
    for (const change of [{grams:0},{high:120},{low:175},{fat:-1},{protein:400}]) {
      expect(() => parseMeal(JSON.stringify({title:'米饭', items:[{...rice,...change}]}), false)).toThrow('invalid_meal')
    }
  })
})

it('accepts backdated meals and rejects malformed and future times', () => {
  expect(mealTimestamp.safeParse('2024-02-29T23:00:00.000Z').success).toBe(true)
  expect(mealTimestamp.safeParse('2024-02-29').success).toBe(false)
  expect(mealTimestamp.safeParse(new Date(Date.now() + 86400000).toISOString()).success).toBe(false)
})
