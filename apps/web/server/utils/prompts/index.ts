import { quickZhSystemPrompt, buildQuickZhUserPrompt } from './quick-zh'
import { detailedZhSystemPrompt, buildDetailedZhUserPrompt } from './detailed-zh'
import { quickEnSystemPrompt, buildQuickEnUserPrompt } from './quick-en'
import { detailedEnSystemPrompt, buildDetailedEnUserPrompt } from './detailed-en'
import { quickJaSystemPrompt, buildQuickJaUserPrompt } from './quick-ja'
import { detailedJaSystemPrompt, buildDetailedJaUserPrompt } from './detailed-ja'
import { quickKoSystemPrompt, buildQuickKoUserPrompt } from './quick-ko'
import { detailedKoSystemPrompt, buildDetailedKoUserPrompt } from './detailed-ko'

export interface PromptSet {
  quick: {
    system: string
    buildUserPrompt: (ingredients: string[], productName: string, healthPrompt: string) => string
  }
  detailed: {
    system: string
    buildUserPrompt: (ingredientBatch: string[], productName: string, healthPrompt: string) => string
  }
}

const zhPromptSet: PromptSet = {
  quick: { system: quickZhSystemPrompt, buildUserPrompt: buildQuickZhUserPrompt },
  detailed: { system: detailedZhSystemPrompt, buildUserPrompt: buildDetailedZhUserPrompt },
}

const enPromptSet: PromptSet = {
  quick: { system: quickEnSystemPrompt, buildUserPrompt: buildQuickEnUserPrompt },
  detailed: { system: detailedEnSystemPrompt, buildUserPrompt: buildDetailedEnUserPrompt },
}

const jaPromptSet: PromptSet = {
  quick: { system: quickJaSystemPrompt, buildUserPrompt: buildQuickJaUserPrompt },
  detailed: { system: detailedJaSystemPrompt, buildUserPrompt: buildDetailedJaUserPrompt },
}

const koPromptSet: PromptSet = {
  quick: { system: quickKoSystemPrompt, buildUserPrompt: buildQuickKoUserPrompt },
  detailed: { system: detailedKoSystemPrompt, buildUserPrompt: buildDetailedKoUserPrompt },
}

const promptSets: Record<string, PromptSet> = {
  'zh-CN': zhPromptSet,
  'zh': zhPromptSet,
  'en': enPromptSet,
  'ja': jaPromptSet,
  'ko': koPromptSet,
}

export function getPromptSet(lang: string): PromptSet {
  const primaryLang = lang.split('-')[0]!.split(',')[0]!.trim().toLowerCase()
  const exact = promptSets[lang]
  if (exact) return exact
  const byPrimary = promptSets[primaryLang]
  if (byPrimary) return byPrimary
  return promptSets['zh-CN']!
}
