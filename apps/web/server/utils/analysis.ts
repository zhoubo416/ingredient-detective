import { useRuntimeConfig } from '#imports'
import type {
  ComplianceStatus,
  FoodAnalysisResult,
  IngredientAnalysis,
  IngredientCategory,
  ProcessingLevel,
  RiskLevel
} from '~/shared/analysis'
import {
  ANALYSIS_SCHEMA_VERSION,
  SCORE_VERSION,
  guessFoodName
} from '~/shared/analysis'
import { computeHealthScore } from '~/shared/scoring'
import { pickModel } from '~/server/utils/llm-model'
import {
  NdjsonParser,
  extractJsonObjects,
  iterateLlmContent
} from '~/server/utils/analysis-stream'
import { getPromptSet } from '~/server/utils/prompts'
import { ADDITIVE_BASIS, matchAdditive } from '~/server/utils/rules/additives'
import type { TimingMap } from '~/server/utils/timing'
import { recordTiming } from '~/server/utils/timing'

interface LlmConfig {
  apiKey: string
  model: string
  provider: 'qwen' | 'deepseek'
  url: string
}

const REQUEST_TIMEOUT_MS = 120_000
const IDLE_TIMEOUT_MS = 30_000
const DASHSCOPE_BASE_URL = 'https://dashscope.aliyuncs.com/compatible-mode/v1/chat/completions'
const DEEPSEEK_BASE_URL = 'https://api.deepseek.com/v1/chat/completions'

export function resolveLlmConfig(): LlmConfig | null {
  const config = useRuntimeConfig()
  const preferredProvider = String(config.llmProvider || '').trim().toLowerCase()
  const configuredModel = String(config.llmModel || '').trim()

  if (
    (preferredProvider === 'deepseek' || (!preferredProvider && config.deepseekApiKey)) &&
    config.deepseekApiKey
  ) {
    return {
      provider: 'deepseek',
      apiKey: config.deepseekApiKey,
      model: pickModel(configuredModel, 'deepseek'),
      url: DEEPSEEK_BASE_URL
    }
  }

  if (config.dashscopeApiKey) {
    return {
      provider: 'qwen',
      apiKey: config.dashscopeApiKey,
      model: pickModel(configuredModel, 'qwen'),
      url: DASHSCOPE_BASE_URL
    }
  }

  return null
}

export interface UserHealthProfileContext {
  gender?: string
  heightCm?: number
  weightKg?: number
  healthConditions?: string[]
}

export function buildUserHealthContextPrompt(
  profile?: UserHealthProfileContext | null
) {
  if (!profile) {
    return ''
  }

  const lines: string[] = []

  if (profile.gender?.trim()) {
    lines.push(`- 性别: ${profile.gender.trim()}`)
  }
  if (typeof profile.heightCm === 'number' && profile.heightCm > 0) {
    lines.push(`- 身高: ${profile.heightCm} cm`)
  }
  if (typeof profile.weightKg === 'number' && profile.weightKg > 0) {
    lines.push(`- 体重: ${profile.weightKg} kg`)
  }
  if (Array.isArray(profile.healthConditions) && profile.healthConditions.length > 0) {
    lines.push(`- 既往健康情况: ${profile.healthConditions.join('、')}`)
  }

  if (lines.length === 0) {
    return ''
  }

  return `以下是用户健康背景，请在评估中给出个性化饮食提醒（使用“建议/可能/需注意”，不要做医疗诊断）：\n${lines.join('\n')}`
}

export interface AnalysisHeader {
  foodName: string
  processing: {
    level: ProcessingLevel
    description: string
    score: number
  }
  compliance: {
    status: ComplianceStatus
    description: string
    issues: string[]
  }
  overallAssessment: string
}

interface SummaryPayload {
  recommendations: string
  warnings: string[]
}

export interface RunAnalysisOptions {
  ingredients: string[]
  productName: string
  userHealthProfile?: UserHealthProfileContext | null
  lang?: string
  signal?: AbortSignal
  timings?: TimingMap
  onHeader?: (header: AnalysisHeader) => void
  onIngredient?: (ingredient: IngredientAnalysis, index: number) => void
}

export async function runAnalysisStream(
  options: RunAnalysisOptions
): Promise<FoodAnalysisResult> {
  const startedAt = Date.now()
  const llm = resolveLlmConfig()
  if (!llm) {
    throw new Error('LLM is not configured')
  }

  const lang = options.lang || 'zh-CN'
  const promptSet = getPromptSet(lang)
  const healthPrompt = buildUserHealthContextPrompt(options.userHealthProfile)

  const requestBody = {
    model: llm.model,
    temperature: 0.2,
    max_tokens: 6000,
    stream: true,
    messages: [
      { role: 'system', content: promptSet.system },
      {
        role: 'user',
        content: promptSet.buildUserPrompt(
          options.ingredients,
          options.productName,
          healthPrompt
        )
      }
    ]
  }

  const controller = new AbortController()
  const timeout = setTimeout(() => controller.abort(), REQUEST_TIMEOUT_MS)
  const onExternalAbort = () => controller.abort()
  options.signal?.addEventListener('abort', onExternalAbort)

  const state: { header: AnalysisHeader | null } = { header: null }
  let summary: SummaryPayload = { recommendations: '', warnings: [] }
  const ingredients: IngredientAnalysis[] = []
  const rawChunks: string[] = []

  const handleObject = (obj: Record<string, unknown>) => {
    const type = typeof obj.type === 'string' ? obj.type : ''
    if (type === 'header' && !state.header) {
      const parsedHeader = normalizeHeader(obj)
      state.header = parsedHeader
      options.onHeader?.(parsedHeader)
      return
    }
    if (type === 'ingredient') {
      const normalized = normalizeIngredientEntry(obj, ingredients.length + 1)
      if (!normalized) {
        return
      }
      const ingredient = applyAdditiveRules(normalized)
      ingredients.push(ingredient)
      options.onIngredient?.(ingredient, ingredients.length)
      return
    }
    if (type === 'summary') {
      summary = normalizeSummary(obj)
    }
  }

  try {
    const fetchStartedAt = Date.now()
    const response = await fetch(llm.url, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        Authorization: `Bearer ${llm.apiKey}`
      },
      body: JSON.stringify(requestBody),
      signal: controller.signal
    })

    if (!response.ok) {
      const text = await response.text().catch(() => '')
      throw new Error(`LLM request failed (${response.status}): ${text.slice(0, 200)}`)
    }

    recordTiming(options.timings ?? {}, 'ai.fetch_headers', Date.now() - fetchStartedAt, {
      provider: llm.provider,
      model: llm.model
    })

    const parser = new NdjsonParser(handleObject)
    let firstTokenAt: number | null = null

    for await (const delta of iterateLlmContent(response, controller, IDLE_TIMEOUT_MS)) {
      if (firstTokenAt === null) {
        firstTokenAt = Date.now()
        recordTiming(options.timings ?? {}, 'ai.first_token', firstTokenAt - startedAt)
      }
      rawChunks.push(delta)
      parser.push(delta)
    }

    const leftovers = parser.flush()

    if (!state.header || ingredients.length === 0) {
      const fullText = rawChunks.join('')
      const recovered = extractJsonObjects(fullText)
      if (recovered.length > 0) {
        for (const obj of recovered) {
          handleObject(obj)
        }
      } else if (leftovers.length > 0) {
        for (const line of leftovers) {
          for (const obj of extractJsonObjects(line)) {
            handleObject(obj)
          }
        }
      }
    }

    if (!state.header || ingredients.length === 0) {
      const repaired = await repairAnalysisOutput(
        llm,
        promptSet,
        options,
        healthPrompt,
        rawChunks.join(''),
        controller.signal
      )
      for (const obj of repaired) {
        handleObject(obj)
      }
    }

    const resolvedHeader = state.header
    if (!resolvedHeader || ingredients.length === 0) {
      throw new Error('analysis_output_invalid')
    }

    ingredients.forEach((item, index) => {
      item.position = index + 1
    })

    const scored = computeHealthScore({
      ingredients,
      processingLevel: resolvedHeader.processing.level
    })

    const result: FoodAnalysisResult = {
      schemaVersion: ANALYSIS_SCHEMA_VERSION,
      foodName: resolvedHeader.foodName || guessFoodName(options.ingredients),
      ingredients,
      healthScore: scored.score,
      scoreVersion: SCORE_VERSION,
      scoreBreakdown: scored.breakdown,
      compliance: resolvedHeader.compliance,
      processing: resolvedHeader.processing,
      overallAssessment: resolvedHeader.overallAssessment,
      recommendations: summary.recommendations,
      warnings: summary.warnings,
      analysisTime: new Date().toISOString()
    }
    result.rawMarkdown = buildRawMarkdown(result, lang)

    recordTiming(options.timings ?? {}, 'ai.total', Date.now() - startedAt, {
      ingredientCount: ingredients.length
    })

    return result
  } finally {
    clearTimeout(timeout)
    options.signal?.removeEventListener('abort', onExternalAbort)
  }
}

async function repairAnalysisOutput(
  llm: LlmConfig,
  promptSet: ReturnType<typeof getPromptSet>,
  options: RunAnalysisOptions,
  healthPrompt: string,
  rawOutput: string,
  signal?: AbortSignal
): Promise<Record<string, unknown>[]> {
  const response = await fetch(llm.url, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      Authorization: `Bearer ${llm.apiKey}`
    },
    body: JSON.stringify({
      model: llm.model,
      temperature: 0,
      max_tokens: 6000,
      messages: [
        { role: 'system', content: promptSet.system },
        {
          role: 'user',
          content: `${promptSet.buildUserPrompt(
            options.ingredients,
            options.productName,
            healthPrompt
          )}\n\n上一次输出格式不符合要求。请只输出修正后的 NDJSON，不要任何解释。`
        },
        {
          role: 'assistant',
          content: rawOutput.slice(0, 4000)
        }
      ]
    }),
    signal
  })

  if (!response.ok) {
    return []
  }

  const payload = (await response.json()) as {
    choices?: Array<{ message?: { content?: string } }>
  }
  const content = payload.choices?.[0]?.message?.content ?? ''
  return extractJsonObjects(content)
}

export function normalizeHeader(input: Record<string, unknown>): AnalysisHeader {
  const processing = asRecord(input.processing)
  const compliance = asRecord(input.compliance)

  return {
    foodName: asString(input.foodName),
    processing: {
      level: normalizeProcessingLevel(processing.level),
      description: asString(processing.description),
      score: clampNumber(Number(processing.score), 1, 5, 3)
    },
    compliance: {
      status: normalizeComplianceStatus(compliance.status),
      description: asString(compliance.description),
      issues: []
    },
    overallAssessment: asString(input.overallAssessment)
  }
}

export function normalizeSummary(input: Record<string, unknown>): SummaryPayload {
  return {
    recommendations: asString(input.recommendations),
    warnings: Array.isArray(input.warnings)
      ? input.warnings.map(item => asString(item)).filter(Boolean)
      : []
  }
}

export function normalizeIngredientEntry(
  entry: unknown,
  position: number
): IngredientAnalysis | null {
  if (typeof entry === 'string') {
    const ingredientName = entry.trim()
    if (!ingredientName) return null
    return {
      ingredientName,
      category: 'natural',
      function: '',
      nutritionalValue: '',
      riskLevel: 'normal',
      riskReason: '',
      negativeImpact: '',
      actionableAdvice: '',
      isAdditive: false,
      position,
      verified: false
    }
  }

  if (!entry || typeof entry !== 'object') {
    return null
  }

  const candidate = entry as Record<string, unknown>
  const ingredientName = asString(
    candidate.ingredientName ?? candidate.name ?? candidate.ingredient ?? candidate.title
  )
  if (!ingredientName) {
    return null
  }

  const isAdditive = asBool(candidate.isAdditive ?? candidate.is_additive)
  const category = normalizeCategory(candidate.category, isAdditive)

  return {
    ingredientName,
    category,
    function: asString(candidate.function ?? candidate.role),
    nutritionalValue: asString(candidate.nutritionalValue ?? candidate.nutrition),
    riskLevel: normalizeRiskLevel(
      candidate.riskLevel ?? candidate.risk_level ?? candidate.risk
    ),
    riskReason: asString(candidate.riskReason ?? candidate.risk_reason),
    negativeImpact: asString(candidate.negativeImpact ?? candidate.negative_impact),
    actionableAdvice: asString(
      candidate.actionableAdvice ?? candidate.actionable_advice ?? candidate.advice
    ),
    isAdditive,
    position,
    verified: false
  }
}

export function applyAdditiveRules(ingredient: IngredientAnalysis): IngredientAnalysis {
  const rule = matchAdditive(ingredient.ingredientName)
  if (!rule) {
    return ingredient
  }

  return {
    ...ingredient,
    isAdditive: true,
    category: 'additive',
    riskLevel: rule.risk,
    riskReason: ingredient.riskReason || rule.note,
    ruleId: rule.id,
    basis: rule.eNumber ? `${ADDITIVE_BASIS} (${rule.eNumber})` : ADDITIVE_BASIS,
    verified: true
  }
}

export function normalizeFoodAnalysisResult(
  input: unknown,
  _ingredientLines: string[],
  fallback: {
    foodName?: string
    healthScore?: number
    analysisTime?: string
  } = {}
): FoodAnalysisResult {
  const data = input && typeof input === 'object' ? (input as Record<string, unknown>) : {}
  const rawIngredients = Array.isArray(data.ingredients) ? data.ingredients : []
  const ingredients = rawIngredients
    .map((entry, index) => normalizeIngredientEntry(entry, index + 1))
    .filter((entry): entry is IngredientAnalysis => Boolean(entry))
    .map(applyAdditiveRules)
    .sort((a, b) => a.position - b.position)

  const compliance = asRecord(data.compliance)
  const processing = asRecord(data.processing)

  return {
    schemaVersion:
      typeof data.schemaVersion === 'number'
        ? data.schemaVersion
        : typeof data.schema_version === 'number'
          ? data.schema_version
          : 1,
    foodName: asString(data.foodName) || fallback.foodName || '',
    ingredients,
    healthScore:
      typeof data.healthScore === 'number'
        ? data.healthScore
        : typeof data.health_score === 'number'
          ? data.health_score
          : fallback.healthScore ?? 0,
    scoreVersion: asString(data.scoreVersion ?? data.score_version),
    scoreBreakdown: normalizeScoreBreakdown(data.scoreBreakdown ?? data.score_breakdown),
    compliance: {
      status: normalizeComplianceStatus(compliance.status),
      description: asString(compliance.description),
      issues: Array.isArray(compliance.issues)
        ? compliance.issues.map(item => asString(item)).filter(Boolean)
        : []
    },
    processing: {
      level: normalizeProcessingLevel(processing.level),
      description: asString(processing.description),
      score:
        typeof processing.score === 'number'
          ? processing.score
          : Number(processing.score) || 0
    },
    overallAssessment: asString(data.overallAssessment),
    recommendations: asString(data.recommendations),
    warnings: Array.isArray(data.warnings)
      ? data.warnings.map(item => asString(item)).filter(Boolean)
      : [],
    analysisTime:
      asString(data.analysisTime) || fallback.analysisTime || new Date(0).toISOString(),
    rawMarkdown: asString(data.rawMarkdown ?? data.raw_markdown),
    detailedStatus:
      data.detailedStatus === 'complete' || data.detailedStatus === 'failed'
        ? data.detailedStatus
        : undefined,
    detailedError: asString(data.detailedError) || undefined
  }
}

function normalizeScoreBreakdown(input: unknown) {
  if (!Array.isArray(input)) {
    return []
  }
  return input
    .map(item => {
      const record = asRecord(item)
      const delta = typeof record.delta === 'number' ? record.delta : Number(record.delta)
      if (!Number.isFinite(delta)) return null
      const detail = asString(record.detail)
      return {
        code: asString(record.code),
        delta,
        ...(detail ? { detail } : {})
      }
    })
    .filter((item): item is { code: string; delta: number; detail?: string } => Boolean(item))
}

function normalizeRiskLevel(value: unknown): RiskLevel {
  const text = asString(value).toLowerCase()
  switch (text) {
    case 'high':
    case 'safe':
    case 'normal':
      return text
    case 'caution':
    case 'additive':
      return 'caution'
    default:
      return 'normal'
  }
}

function normalizeComplianceStatus(value: unknown): ComplianceStatus {
  const text = asString(value).toLowerCase()
  if (text === 'no_obvious_issue' || text === 'noobviousissue') return 'no_obvious_issue'
  if (text === 'check_label' || text === 'checklabel') return 'check_label'
  if (text === 'insufficient_info' || text === 'insufficientinfo') return 'insufficient_info'

  if (
    text.includes('不合规') ||
    text.includes('不適合') ||
    text.includes('부적합') ||
    text.includes('non-compliant')
  ) {
    return 'check_label'
  }
  if (
    text.includes('合规') ||
    text.includes('適合') ||
    text.includes('적합') ||
    text.includes('compliant')
  ) {
    return 'no_obvious_issue'
  }
  return 'insufficient_info'
}

function normalizeProcessingLevel(value: unknown): ProcessingLevel {
  const text = asString(value).toLowerCase()
  switch (text) {
    case 'light':
    case 'low':
      return 'light'
    case 'medium':
    case 'moderate':
      return 'medium'
    case 'high':
    case 'ultra':
      return 'high'
    case 'unknown':
      return 'unknown'
  }
  if (text.includes('轻') || text.includes('低') || text.includes('軽')) return 'light'
  if (text.includes('中')) return 'medium'
  if (text.includes('高') || text.includes('超')) return 'high'
  return 'unknown'
}

function normalizeCategory(value: unknown, isAdditive: boolean): IngredientCategory {
  const text = asString(value).toLowerCase()
  if (text === 'additive' || text === 'natural' || text === 'base') {
    return text
  }
  return isAdditive ? 'additive' : 'natural'
}

function asRecord(value: unknown): Record<string, unknown> {
  if (!value || typeof value !== 'object' || Array.isArray(value)) {
    return {}
  }
  return value as Record<string, unknown>
}

function asString(value: unknown): string {
  return typeof value === 'string' ? value.trim() : ''
}

function asBool(value: unknown): boolean {
  if (typeof value === 'boolean') return value
  if (typeof value === 'number') return value !== 0
  if (typeof value === 'string') {
    const text = value.trim().toLowerCase()
    return text === 'true' || text === '1' || text === 'yes'
  }
  return false
}

function clampNumber(value: number, min: number, max: number, fallback: number) {
  if (!Number.isFinite(value)) return fallback
  return Math.max(min, Math.min(max, value))
}

// ---------------------------------------------------------------------------
// Markdown 投影（供 Web 历史页与旧记录展示）
// ---------------------------------------------------------------------------

const MARKDOWN_LABELS: Record<
  string,
  {
    ingredients: string
    function: string
    risk: string
    advice: string
    summary: string
    warnings: string
    riskLabels: Record<string, string>
  }
> = {
  zh: {
    ingredients: '配料分析',
    function: '作用',
    risk: '风险',
    advice: '建议',
    summary: '综合建议',
    warnings: '注意事项',
    riskLabels: { high: '🔴高风险', caution: '🟡需注意', safe: '🟢安全', normal: '🟢常规' }
  },
  en: {
    ingredients: 'Ingredient Analysis',
    function: 'Purpose',
    risk: 'Risk',
    advice: 'Advice',
    summary: 'Recommendations',
    warnings: 'Warnings',
    riskLabels: { high: '🔴High risk', caution: '🟡Caution', safe: '🟢Safe', normal: '🟢Normal' }
  },
  ja: {
    ingredients: '原材料分析',
    function: '役割',
    risk: 'リスク',
    advice: '提案',
    summary: '総合的な提案',
    warnings: '注意事項',
    riskLabels: { high: '🔴高リスク', caution: '🟡注意', safe: '🟢安全', normal: '🟢通常' }
  },
  ko: {
    ingredients: '원재료 분석',
    function: '역할',
    risk: '위험',
    advice: '제안',
    summary: '종합 제안',
    warnings: '주의사항',
    riskLabels: { high: '🔴고위험', caution: '🟡주의', safe: '🟢안전', normal: '🟢일반' }
  }
}

export function buildRawMarkdown(result: FoodAnalysisResult, lang: string): string {
  const primary = lang.split('-')[0]!.toLowerCase()
  const labels = MARKDOWN_LABELS[primary] ?? MARKDOWN_LABELS.zh!
  const lines: string[] = [`## ${labels.ingredients}`]

  for (const item of result.ingredients) {
    lines.push(`### ${item.ingredientName}`)
    if (item.function) lines.push(`- ${labels.function}: ${item.function}`)
    const riskLabel = labels.riskLabels[item.riskLevel] ?? labels.riskLabels.normal
    if (item.riskReason) lines.push(`- ${labels.risk}: ${riskLabel} · ${item.riskReason}`)
    if (item.actionableAdvice) lines.push(`- ${labels.advice}: ${item.actionableAdvice}`)
  }

  if (result.recommendations) {
    lines.push(`## ${labels.summary}`, result.recommendations)
  }
  if (result.warnings.length > 0) {
    lines.push(`## ${labels.warnings}`)
    for (const warning of result.warnings) {
      lines.push(`- ${warning}`)
    }
  }

  return lines.join('\n')
}
