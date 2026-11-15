import type {
  IngredientAnalysis,
  ProcessingLevel,
  ScoreBreakdownItem
} from './analysis'

/**
 * 确定性评分：同样的结构化输入必然得到同样的分数。
 * 模型不参与打分，只提供解释文案。
 */

const BASE_SCORE = 10
const HIGH_RISK_PENALTY = 2.0
const HIGH_RISK_CAP = 4.0
const CAUTION_PENALTY = 0.6
const CAUTION_CAP = 2.4
const ADDITIVE_COUNT_THRESHOLD = 5
const ADDITIVE_COUNT_STRONG_THRESHOLD = 8

const SUGAR_TERMS = [
  '糖浆',
  '白砂糖',
  '砂糖',
  '蔗糖',
  '果葡糖',
  '葡萄糖',
  '麦芽糖',
  '蜂蜜',
  '冰糖',
  '红糖',
  'sugar',
  'syrup',
  'honey',
  'sucrose',
  'glucose',
  'fructose'
]
const SALT_TERMS = ['食用盐', '食盐', '盐', '酱油', 'sodium chloride', 'salt', 'soy sauce']
const FAT_TERMS = [
  '植物油',
  '棕榈油',
  '大豆油',
  '菜籽油',
  '玉米油',
  '花生油',
  '黄油',
  '奶油',
  '植脂末',
  '起酥油',
  '猪油',
  '牛油',
  'oil',
  'butter',
  'cream',
  'shortening'
]

const FLAVOR_PATTERN = /香精|香料|flavor/i
const COLOR_PATTERN = /色素|着色剂|柠檬黄|日落黄|胭脂红|诱惑红|亮蓝|焦糖色|color/i
const THICKENER_PATTERN = /增稠|卡拉胶|黄原胶|瓜尔胶|羧甲基纤维素|改性淀粉|thickener|gum/i

function includesAny(text: string, terms: string[]) {
  const lower = text.toLowerCase()
  return terms.some(term => lower.includes(term.toLowerCase()))
}

function round1(value: number) {
  return Math.round(value * 10) / 10
}

export interface HealthScoreInput {
  ingredients: IngredientAnalysis[]
  processingLevel: ProcessingLevel
}

export interface HealthScoreResult {
  score: number
  breakdown: ScoreBreakdownItem[]
}

export function computeHealthScore(input: HealthScoreInput): HealthScoreResult {
  const ingredients = [...input.ingredients].sort((a, b) => a.position - b.position)
  if (ingredients.length === 0) {
    return { score: 0, breakdown: [] }
  }

  const breakdown: ScoreBreakdownItem[] = []
  const push = (code: string, delta: number, detail?: string) => {
    if (delta !== 0) {
      breakdown.push({ code, delta: round1(delta), ...(detail ? { detail } : {}) })
    }
  }

  const highRisk = ingredients.filter(item => item.riskLevel === 'high')
  if (highRisk.length > 0) {
    push(
      'high_risk_additive',
      -Math.min(HIGH_RISK_PENALTY * highRisk.length, HIGH_RISK_CAP),
      `${highRisk.length}`
    )
  }

  const caution = ingredients.filter(item => item.riskLevel === 'caution')
  if (caution.length > 0) {
    push(
      'caution_additive',
      -Math.min(CAUTION_PENALTY * caution.length, CAUTION_CAP),
      `${caution.length}`
    )
  }

  const additiveCount = ingredients.filter(item => item.isAdditive).length
  if (additiveCount >= ADDITIVE_COUNT_STRONG_THRESHOLD) {
    push('additive_count', -1.0, `${additiveCount}`)
  } else if (additiveCount >= ADDITIVE_COUNT_THRESHOLD) {
    push('additive_count', -0.5, `${additiveCount}`)
  }

  // 只考察非添加剂的前三位配料，避免「三氯蔗糖」「苯甲酸钠」被误判为糖/盐
  const leading = ingredients.filter(item => item.position <= 3 && !item.isAdditive)
  const leadingText = leading.map(item => item.ingredientName)

  if (leadingText.some(name => includesAny(name, SUGAR_TERMS))) {
    push('sugar_first', -1.5)
  }
  if (leadingText.some(name => includesAny(name, SALT_TERMS))) {
    push('salt_first', -1.0)
  }
  if (leadingText.some(name => includesAny(name, FAT_TERMS))) {
    push('fat_first', -0.5)
  }

  const allNames = ingredients.map(item => item.ingredientName)
  const hasFlavor = allNames.some(name => FLAVOR_PATTERN.test(name))
  const hasColor = allNames.some(name => COLOR_PATTERN.test(name))
  const hasThickener = allNames.some(name => THICKENER_PATTERN.test(name))
  if (hasFlavor && hasColor && hasThickener) {
    push('ultra_processed', -1.0)
  }

  if (input.processingLevel === 'high') {
    push('processing_high', -0.5)
  }

  const totalPenalty = breakdown.reduce((sum, item) => sum + item.delta, 0)
  const score = Math.max(0, Math.min(10, round1(BASE_SCORE + totalPenalty)))

  return { score, breakdown }
}
