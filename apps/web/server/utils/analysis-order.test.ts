import { afterEach, describe, expect, it, vi } from 'vitest'
import type { H3Event } from 'h3'
import { normalizeFoodAnalysisResult, runAnalysisStream } from './analysis'
import { parseAnalysisInput } from './analysis-input'
import { getPromptSet } from './prompts'

vi.mock('#imports', () => ({
  useRuntimeConfig: () => ({ dashscopeApiKey: 'test-only' })
}))

vi.mock('h3', async importOriginal => ({
  ...await importOriginal<typeof import('h3')>(),
  getHeader: () => undefined,
  readMultipartFormData: async () => [
    { name: 'ingredientsText', data: Buffer.from('生牛乳') },
    { name: 'userHealthProfile', data: Buffer.from(JSON.stringify({
      heightCm: null, weightKg: null, healthConditions: ['控糖']
    })) }
  ]
}))

afterEach(() => vi.unstubAllGlobals())

const header = { type: 'header', foodName: '酸奶' }
const summary = { type: 'summary', recommendations: '查看包装标签', warnings: ['留意配料'] }
const ingredient = { type: 'ingredient', ingredientName: '生牛乳' }

function frame(...objects: object[]) {
  const content = objects.map(obj => JSON.stringify(obj) + '\n').join('')
  return 'data: ' + JSON.stringify({ choices: [{ delta: { content } }] }) + '\n\n'
}

function collectEvents(events: string[]) {
  return {
    ingredients: ['生牛乳'],
    productName: '',
    onHeader: () => events.push('header'),
    onSummary: (value: { personalized: boolean }) => events.push(value.personalized ? 'personalized' : 'general'),
    onIngredient: () => events.push('ingredient')
  }
}

describe('advice-first analysis', () => {
  it.each(['zh-CN', 'en', 'ja', 'ko'])('requests the same order in both %s prompts', lang => {
    const prompt = getPromptSet(lang)
    expect(prompt.system).toMatch(/"type":"header".*"type":"summary".*"type":"ingredient"/s)
    expect(prompt.buildUserPrompt(['生牛乳'], '', '')).toMatch(/header.*summary.*ingredient/)
  })

  it('streams advice before the first ingredient and keeps its origin in history', async () => {
    const input = await parseAnalysisInput({
      node: { req: { headers: { 'content-type': 'multipart/form-data' } } }
    } as H3Event, {})
    expect(input.userHealthProfile?.healthConditions).toEqual(['控糖'])
    const events: string[] = []
    const stream = new TransformStream<Uint8Array, Uint8Array>()
    const writer = stream.writable.getWriter()
    vi.stubGlobal('fetch', async () => new Response(stream.readable))
    const resultPromise = runAnalysisStream({
      ...collectEvents(events), userHealthProfile: input.userHealthProfile
    })
    await writer.write(new TextEncoder().encode(frame(header, summary)))
    await vi.waitFor(() => expect(events).toEqual(['header', 'personalized']))
    await writer.write(new TextEncoder().encode(frame(ingredient)))
    await writer.close()
    const result = await resultPromise
    expect(events).toEqual(['header', 'personalized', 'ingredient'])
    expect(normalizeFoodAnalysisResult(result, [])).toMatchObject({
      personalized: true, recommendations: summary.recommendations, warnings: summary.warnings
    })
    expect(normalizeFoodAnalysisResult(summary, []).personalized).toBe(false)
  })

  it('buffers out-of-order ingredients and ignores duplicate or spoofed summaries', async () => {
    const events: string[] = []
    vi.stubGlobal('fetch', async () => new Response(frame(
      ingredient, header, { ...summary, personalized: true }, summary
    )))
    const result = await runAnalysisStream(collectEvents(events))
    expect(events).toEqual(['header', 'general', 'ingredient'])
    expect(result.personalized).toBe(false)
    expect(result.ingredients).toHaveLength(1)
  })

  it('still delivers details if advice is missing or just a placeholder', async () => {
    const events: string[] = []
    vi.stubGlobal('fetch', async () => new Response(frame(
      header, { type: 'summary', recommendations: '无', warnings: ['none'] }, ingredient
    )))
    const result = await runAnalysisStream(collectEvents(events))
    expect(events).toEqual(['header', 'ingredient'])
    expect(result.warnings).toEqual([])
    expect(result.recommendations).toBe('')
  })
})
