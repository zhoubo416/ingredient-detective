import { describe, expect, it } from 'vitest'
import { NdjsonParser, extractJsonObjects } from './analysis-stream'

describe('NdjsonParser', () => {
  it('parses one object per line', () => {
    const objects: Record<string, unknown>[] = []
    const parser = new NdjsonParser(value => objects.push(value))

    parser.push('{"type":"header","foodName":"酸奶"}\n')
    parser.push('{"type":"ingredient","ingredientName":"生牛乳"}\n{"type":"summary"}\n')

    expect(objects).toHaveLength(3)
    expect(objects[0]?.type).toBe('header')
    expect(objects[1]?.ingredientName).toBe('生牛乳')
  })

  it('handles objects split across chunks', () => {
    const objects: Record<string, unknown>[] = []
    const parser = new NdjsonParser(value => objects.push(value))

    parser.push('{"type":"ingre')
    parser.push('dient","ingredientName":"水"}\n')

    expect(objects).toHaveLength(1)
    expect(objects[0]?.ingredientName).toBe('水')
  })

  it('strips markdown fences', () => {
    const objects: Record<string, unknown>[] = []
    const parser = new NdjsonParser(value => objects.push(value))

    parser.push('```json\n{"type":"header"}\n```\n')

    expect(objects).toHaveLength(1)
    expect(objects[0]?.type).toBe('header')
  })

  it('keeps unparseable lines as leftovers', () => {
    const objects: Record<string, unknown>[] = []
    const parser = new NdjsonParser(value => objects.push(value))

    parser.push('not json\n')
    const leftovers = parser.flush()

    expect(objects).toHaveLength(0)
    expect(leftovers).toEqual(['not json'])
  })
})

describe('extractJsonObjects', () => {
  it('recovers pretty-printed objects', () => {
    const objects = extractJsonObjects(`
{
  "type": "header",
  "foodName": "饼干"
}
{
  "type": "ingredient",
  "ingredientName": "小麦粉"
}
`)

    expect(objects).toHaveLength(2)
    expect(objects[1]?.ingredientName).toBe('小麦粉')
  })

  it('ignores braces inside strings', () => {
    const objects = extractJsonObjects(
      '{"type":"summary","recommendations":"注意 {括号} 不影响解析"}'
    )
    expect(objects).toHaveLength(1)
    expect(objects[0]?.recommendations).toBe('注意 {括号} 不影响解析')
  })

  it('handles fenced output and trailing text', () => {
    const objects = extractJsonObjects('```json\n{"type":"header"}\n```\n以上是结果。')
    expect(objects).toHaveLength(1)
  })

  it('returns an empty array for invalid input', () => {
    expect(extractJsonObjects('没有 JSON')).toEqual([])
  })
})
