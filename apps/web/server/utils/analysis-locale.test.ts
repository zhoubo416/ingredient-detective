import { describe, expect, it } from 'vitest'
import { analysisLabels } from './analysis-labels'
import { analysisLanguages, parseAcceptLanguage } from './analysis-locale'
import { buildMealPrompts } from './calories'
import { getPromptSet } from './prompts'

describe('app analysis languages', () => {
  it('resolves region, script, quality weights and unsupported tags', () => {
    expect(parseAcceptLanguage('zh-TW')).toBe('zh-Hant')
    expect(parseAcceptLanguage('zh-HK')).toBe('zh-Hant')
    expect(parseAcceptLanguage('zh-Hans-HK')).toBe('zh-CN')
    expect(parseAcceptLanguage('zh-Hant-TW')).toBe('zh-Hant')
    expect(parseAcceptLanguage('pt_PT')).toBe('pt-PT')
    expect(parseAcceptLanguage('pt')).toBe('pt-BR')
    expect(parseAcceptLanguage('es-AR')).toBe('es-ES')
    expect(parseAcceptLanguage('es-MX,en-US;q=0.5')).toBe('es-MX')
    expect(parseAcceptLanguage('en;q=0.4,fr-ca;q=0.8')).toBe('fr-CA')
    expect(parseAcceptLanguage('fi,ar-EG,ja;q=0')).toBe('ar')
    expect(parseAcceptLanguage('en;q=0,*')).toBe('zh-CN')
    expect(parseAcceptLanguage('')).toBe('zh-CN')
  })

  it('uses all app locales for prompts and report headings', () => {
    expect(Object.keys(analysisLanguages)).toHaveLength(23)
    for (const [tag, language] of Object.entries(analysisLanguages)) {
      expect(parseAcceptLanguage(tag)).toBe(tag)
      const labels = analysisLabels(tag)
      expect(labels.riskLabels.high).toContain('🔴')
      if (!tag.startsWith('zh')) expect(labels.ingredients).not.toBe('配料分析')
      if (['zh-CN', 'en', 'ja', 'ko'].includes(tag)) continue
      const prompt = getPromptSet(tag)
      expect(prompt.system).toContain(language)
      const request = prompt.buildUserPrompt(['Milch'], '', '')
      expect(request).toContain(language)
      expect(request).toContain('Milch')
    }
  })

  it('requests localized meal names, advice and portion tips without changing nutrient codes', () => {
    for (const [tag, language] of Object.entries(analysisLanguages)) {
      const meal = buildMealPrompts(tag, 'profile')
      expect(meal.system).toContain('portionTips')
      expect(meal.system).toContain('"focus":"kcal"')
      expect(meal.system).toContain(language)
      expect(meal.user).toContain(language)
      expect(meal.user).toContain('profile')
      expect(analysisLabels(tag).unknownFood).toBeTruthy()
    }
  })

  it('only puts a known language into prompt instructions', () => {
    const prompt = getPromptSet('de;unexpected=INJECTED')
    expect(prompt.system).toContain('German')
    expect(prompt.system).not.toContain('INJECTED')
    expect(prompt.buildUserPrompt(['Salz'], '', '')).not.toContain('INJECTED')
  })
})
