import { describe, expect, it } from 'vitest'
import { extractIngredientLines } from './ocr-text'

describe('extractIngredientLines', () => {
  it('parses a Chinese ingredient list', () => {
    const lines = extractIngredientLines(
      '配料表：小麦粉、白砂糖、植物油、食用盐、碳酸氢钠、食用香精'
    )
    expect(lines).toContain('小麦粉')
    expect(lines).toContain('白砂糖')
    expect(lines).toContain('食用盐')
    expect(lines).toContain('食用香精')
  })

  it('parses an English ingredient list', () => {
    const lines = extractIngredientLines(
      'INGREDIENTS: Wheat flour, Sugar, Vegetable oil, Salt, Sodium bicarbonate, Natural flavor'
    )
    expect(lines).toContain('Wheat flour')
    expect(lines).toContain('Sugar')
    expect(lines).toContain('Salt')
  })

  it('parses a Japanese ingredient list', () => {
    const lines = extractIngredientLines(
      '原材料名：小麦粉、砂糖、植物油、食塩、炭酸水素ナトリウム'
    )
    expect(lines).toContain('小麦粉')
    expect(lines).toContain('砂糖')
    expect(lines).toContain('食塩')
  })

  it('parses a Korean ingredient list', () => {
    const lines = extractIngredientLines(
      '원재료명: 밀가루, 설탕, 식물유, 소금, 탄산수소나트륨'
    )
    expect(lines).toContain('밀가루')
    expect(lines).toContain('설탕')
    expect(lines).toContain('소금')
  })

  it('stops at nutrition facts', () => {
    const lines = extractIngredientLines(
      '配料：小麦粉，白砂糖\n营养成分表\n能量 1000kJ 蛋白质 5g'
    )
    expect(lines).toContain('小麦粉')
    expect(lines.some(line => line.includes('能量'))).toBe(false)
    expect(lines.some(line => line.includes('蛋白质'))).toBe(false)
  })

  it('drops units, dates and numbers', () => {
    const lines = extractIngredientLines('配料：小麦粉，2026-01-01，100g，4.5%')
    expect(lines).toEqual(['小麦粉'])
  })
})
