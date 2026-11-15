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
  const primaryLang = lang.split('-')[0]!.split(',')[0]!.trim().toLowerCase()
  const exact = promptSets[lang]
  if (exact) return exact
  const byPrimary = promptSets[primaryLang]
  if (byPrimary) return byPrimary
  return promptSets['zh-CN']!
}
