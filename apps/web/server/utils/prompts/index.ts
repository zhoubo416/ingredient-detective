import { analysisLanguages, parseAcceptLanguage } from '../analysis-locale'
import {
  analysisZhSystemPrompt,
  buildAnalysisZhUserPrompt
} from './analysis-zh'
import {
  analysisEnSystemPrompt,
  buildAnalysisEnUserPrompt
} from './analysis-en'
import {
  analysisJaSystemPrompt,
  buildAnalysisJaUserPrompt
} from './analysis-ja'
import {
  analysisKoSystemPrompt,
  buildAnalysisKoUserPrompt
} from './analysis-ko'

export interface AnalysisPromptSet {
  system: string
  buildUserPrompt: (
    ingredients: string[],
    productName: string,
    healthPrompt: string
  ) => string
}

const zhPromptSet: AnalysisPromptSet = {
  system: analysisZhSystemPrompt,
  buildUserPrompt: buildAnalysisZhUserPrompt
}

const enPromptSet: AnalysisPromptSet = {
  system: analysisEnSystemPrompt,
  buildUserPrompt: buildAnalysisEnUserPrompt
}

const jaPromptSet: AnalysisPromptSet = {
  system: analysisJaSystemPrompt,
  buildUserPrompt: buildAnalysisJaUserPrompt
}

const koPromptSet: AnalysisPromptSet = {
  system: analysisKoSystemPrompt,
  buildUserPrompt: buildAnalysisKoUserPrompt
}

const promptSets: Record<string, AnalysisPromptSet> = {
  'zh-CN': zhPromptSet,
  zh: zhPromptSet,
  en: enPromptSet,
  ja: jaPromptSet,
  ko: koPromptSet
}

export function getPromptSet(lang: string): AnalysisPromptSet {
  const tag = parseAcceptLanguage(lang)
  const existing = promptSets[tag]
  if (existing) return existing

  const instruction = `Write all user-facing descriptions, advice, warnings and food names in ${analysisLanguages[tag]}. Preserve the original ingredientName for matching labels. Keep JSON keys, type values and enum codes unchanged.`
  return {
    system: `${enPromptSet.system}\n${instruction}`,
    buildUserPrompt: (...args) => `${enPromptSet.buildUserPrompt(...args)}\n${instruction}`
  }
}
