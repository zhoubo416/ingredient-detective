/**
 * 分析结果 v2：语言无关的枚举 + 结构化配料条目。
 * 评分由服务端规则计算，模型只负责解释与文案。
 */

export const ANALYSIS_SCHEMA_VERSION = 2
export const SCORE_VERSION = '2026-11-r1'
export const PROMPT_VERSION = '2026-12-16'

export type AnalysisSourceType = 'image' | 'manual'

/** high = 有明确健康争议；caution = 适量可用但长期大量需注意；safe = 安全性明确；normal = 天然配料/基础原料 */
export type RiskLevel = 'high' | 'caution' | 'safe' | 'normal'

export type ComplianceStatus =
  | 'no_obvious_issue'
  | 'check_label'
  | 'insufficient_info'

export type ProcessingLevel = 'light' | 'medium' | 'high' | 'unknown'

export type IngredientCategory = 'additive' | 'natural' | 'base'

export interface IngredientAnalysis {
  ingredientName: string
  category: IngredientCategory
  /** 该配料在产品中的作用 */
  function: string
  nutritionalValue: string
  riskLevel: RiskLevel
  riskReason: string
  negativeImpact: string
  actionableAdvice: string
  isAdditive: boolean
  /** 配料表顺序，由服务端赋值 */
  position: number
  /** 命中的规则表条目 */
  ruleId?: string
  /** 规则依据，如 GB 2760-2024 表A.1 */
  basis?: string
  /** true = 规则表确认；false = 模型判断 */
  verified: boolean
}

export interface ScoreBreakdownItem {
  code: string
  delta: number
  detail?: string
}

export interface ComplianceAnalysis {
  status: ComplianceStatus
  description: string
  issues: string[]
}

export interface ProcessingAnalysis {
  level: ProcessingLevel
  description: string
  score: number
}

export interface FoodAnalysisResult {
  schemaVersion: number
  foodName: string
  ingredients: IngredientAnalysis[]
  healthScore: number
  scoreVersion: string
  scoreBreakdown: ScoreBreakdownItem[]
  compliance: ComplianceAnalysis
  processing: ProcessingAnalysis
  overallAssessment: string
  recommendations: string
  /** 仅标记本次生成建议时是否使用了健康档案，旧记录无此字段。 */
  personalized?: boolean
  warnings: string[]
  analysisTime: string
  /** 服务端生成的展示视图，供 Web 历史页渲染旧记录 */
  rawMarkdown?: string
  /** @deprecated 仅为 v1.2.x 客户端兼容保留 */
  detailedStatus?: 'pending' | 'complete' | 'failed'
  /** @deprecated 仅为 v1.2.x 客户端兼容保留 */
  detailedError?: string
}

export interface AnalysisHistoryItem {
  id: string
  sourceType: AnalysisSourceType
  imageFilename: string | null
  ingredientLines: string[]
  rawOcrText: string | null
  foodName: string
  healthScore: number
  createdAt: string
  result: FoodAnalysisResult
}

/** 旧版接口/旧客户端仍在使用的快速结果投影（状态为已本地化的字符串） */
export interface LegacyQuickAnalysisResult {
  foodName: string
  healthScore: number
  overallAssessment: string
  compliance: {
    status: string
    description: string
  }
  processing: {
    level: string
    score: number
  }
  recommendations: string
}

/** 旧版 /api/analysis 的响应格式，保持 v1.2.x 客户端可用 */
export interface AnalysisResponse {
  id: string
  quick: LegacyQuickAnalysisResult
  detailed?: FoodAnalysisResult
  isComplete: boolean
}

export function normalizeIngredientLines(input: string): string[] {
  return input
    .split(/\r?\n|[，,、；;]/g)
    .map(line => line.trim())
    .filter(Boolean)
}

export function guessFoodName(ingredients: string[]): string {
  const first = ingredients[0]?.toLowerCase() ?? ''

  if (first.includes('小麦粉') || first.includes('面粉')) {
    return '面食制品'
  }
  if (first.includes('牛乳') || first.includes('牛奶')) {
    return '乳制品'
  }
  if (first.includes('可可') || first.includes('巧克力')) {
    return '巧克力制品'
  }
  if (first.includes('猪肉') || first.includes('牛肉') || first.includes('鸡肉')) {
    return '肉制品'
  }
  if (first.includes('马铃薯') || first.includes('土豆')) {
    return '薯类零食'
  }
  if (first.includes('水') && ingredients.length <= 3) {
    return '饮料'
  }
  if (first.includes('糖') || first.includes('甜味')) {
    return '甜味食品'
  }

  return '加工食品'
}

export function getScoreTone(score: number) {
  if (score >= 8) {
    return {
      tone: 'excellent' as const,
      color: 'success' as const,
      hex: '#1B8A5A',
      softHex: '#EAF8F1',
      borderHex: '#1B8A5A26'
    }
  }
  if (score >= 6) {
    return {
      tone: 'good' as const,
      color: 'warning' as const,
      hex: '#D68C00',
      softHex: '#FFF4DA',
      borderHex: '#D68C0026'
    }
  }
  if (score >= 4) {
    return {
      tone: 'fair' as const,
      color: 'warning' as const,
      hex: '#E56B00',
      softHex: '#FFEBDD',
      borderHex: '#E56B0026'
    }
  }

  return {
    tone: 'poor' as const,
    color: 'error' as const,
    hex: '#C73535',
    softHex: '#FEEBEC',
    borderHex: '#C7353526'
  }
}
