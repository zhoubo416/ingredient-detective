import { normalizeIngredientLines } from '~/shared/analysis'

/** 纯文本解析逻辑：不依赖 Nuxt runtime，便于单元测试。 */

export const ingredientKeywords = [
  '小麦粉', '面粉', '白砂糖', '糖', '植物油', '食用油', '油', '食盐', '盐', '水',
  '奶粉', '牛奶', '鸡蛋', '蛋', '牛乳', '乳', '大豆', '豆', '肉', '猪肉', '牛肉', '鸡肉',
  '淀粉', '玉米淀粉', '马铃薯', '土豆', '米', '大米',
  '谷氨酸钠', '味精', '香精', '香料', '酵母', '发酵粉', '泡打粉',
  '添加剂', '防腐剂', '色素', '甜味剂', '增稠剂', '乳化剂', '抗氧化剂',
  '可可', '巧克力', '奶油', '黄油', '芝麻', '花生', '核桃', '杏仁',
  '柠檬酸', '维生素', '钙', '铁', '锌',
  'sugar', 'salt', 'wheat', 'flour', 'oil', 'water', 'milk', 'egg', 'soy',
  'starch', 'cocoa', 'butter', 'cream', 'flavor', 'preservative', 'color',
  'sweetener', 'emulsifier', 'stabilizer', 'antioxidant',
  '砂糖', '食塩', '小麦粉', '植物油', '乳', '卵', '大豆', 'でん粉', '香料',
  '설탕', '소금', '밀가루', '식물유', '우유', '계란', '대두', '전분', '향료'
]

export const excludeWords = [
  '营养成分', '保质期', '生产日期', '厂家', '地址', '电话', '网址', '条码',
  'nutrition facts', 'best before', 'use by', 'net weight', 'manufacturer',
  'distributor', 'serving size', 'calories',
  '栄養成分', '賞味期限', '保存方法', '内容量', '製造者', '販売者',
  '영양정보', '유통기한', '보관방법', '내용량', '제조원'
]

export const ingredientSectionLabels = [
  '配料表', '产品配料', '配料', '主要成分', '成分表', '成分', '原料',
  'ingredients list', 'ingredient list', 'ingredients',
  '原材料名', '原材料',
  '원재료명', '원재료', '재료', '성분'
]

export const sectionStopMarkers = [
  '营养成分表',
  '营养成分',
  '食用方法',
  '贮存条件',
  '储存条件',
  '保质期',
  '生产日期',
  '生产商',
  '制造商',
  '委托方',
  '地址',
  '电话',
  '净含量',
  '执行标准',
  '产品类型',
  '过敏原',
  'nutrition facts',
  'nutrition information',
  'best before',
  'use by',
  'storage',
  'net weight',
  'manufacturer',
  'distributor',
  'serving size',
  'allergen',
  '栄養成分表示',
  '栄養成分',
  '賞味期限',
  '保存方法',
  '内容量',
  '製造者',
  '販売者',
  'アレルギー',
  '영양정보',
  '유통기한',
  '보관방법',
  '내용량',
  '제조원',
  '알레르기'
]

export function parseIngredientsFromText(text: string) {
  const lines = text.split('\n')
  const ingredients = new Set<string>()

  for (const rawLine of lines) {
    const line = rawLine.trim()
    if (!line) {
      continue
    }

    const lowerLine = line.toLowerCase()
    if (sectionStopMarkers.some(marker => lowerLine.includes(marker.toLowerCase()))) {
      // 配料表通常位于营养成分/厂家信息之前，遇到停止标记即结束
      break
    }

    const cleanedLine = stripIngredientLabels(line)
      .replace(/[【】[\]]/g, ' ')
      .replace(/[：:]/g, ' ')
      .trim()

    const rawTokens = cleanedLine
      .split(/[，,、；;。/]/g)
      .map(token => normalizeToken(token))
      .filter(Boolean)

    const hasKeywordInLine = ingredientKeywords.some(keyword =>
      lowerLine.includes(keyword.toLowerCase())
    )

    for (const token of rawTokens) {
      if (!isLikelyIngredientToken(token)) {
        continue
      }

      if (
        hasKeywordInLine ||
        ingredientKeywords.some(keyword =>
          token.toLowerCase().includes(keyword.toLowerCase())
        )
      ) {
        ingredients.add(token)
        continue
      }

      // 拉丁字母 token 也需要保留（用于英文/日文/韩文包装）
      if (token.length <= 40 && /[a-zA-Z]{2,}/.test(token)) {
        ingredients.add(token)
        continue
      }

      // 对没有命中关键词的 token 做保守保留：长度较短且含中日韩文字
      if (token.length <= 40 && /[\p{Script=Han}\p{Script=Hangul}\p{Script=Hiragana}\p{Script=Katakana}]{2,}/u.test(token)) {
        ingredients.add(token)
      }
    }
  }

  return Array.from(ingredients)
}

function escapeRegExp(input: string) {
  return input.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')
}

function stripIngredientLabels(text: string) {
  return ingredientSectionLabels.reduce((current, label) => {
    return current.replace(
      new RegExp(`${escapeRegExp(label)}[：:]?`, 'gi'),
      ' '
    )
  }, text)
}

export function findLabelIndex(text: string, label: string) {
  return text.toLowerCase().indexOf(label.toLowerCase())
}

function extractIngredientSection(text: string) {
  const matchedLabel = ingredientSectionLabels.find(
    label => findLabelIndex(text, label) >= 0
  )
  if (!matchedLabel) {
    return text
  }

  const index = findLabelIndex(text, matchedLabel)
  const section = text.slice(index + matchedLabel.length)
  const lowerSection = section.toLowerCase()
  const stopIndexes = sectionStopMarkers
    .map(marker => lowerSection.indexOf(marker.toLowerCase()))
    .filter(pos => pos >= 0)

  if (stopIndexes.length === 0) {
    return section
  }

  return section.slice(0, Math.min(...stopIndexes))
}

function parseIngredientsFromLooseText(text: string) {
  const baseText = stripIngredientLabels(extractIngredientSection(text))
    .replace(/[·•]/g, ' ')
    .replace(/[【】\[\]]/g, ' ')
    .replace(/\s+/g, ' ')
    .trim()

  if (!baseText) {
    return []
  }

  const tokens = normalizeIngredientLines(
    baseText
      .replace(/\s+/g, '\n')
      .replace(/[（(][^）)]*[）)]/g, match => match.replace(/[，,、；;]/g, ' '))
  )

  const candidates = tokens
    .map(item => normalizeToken(item))
    .filter(Boolean)
    .filter(item => isLikelyIngredientToken(item))

  return Array.from(new Set(candidates))
}

function normalizeToken(input: string) {
  const stripped = input
    .replace(/^[：:\-•\d.\s]+/, '')
    .replace(/[()（）]/g, '')
    .trim()

  const hasCjk = /[\p{Script=Han}\p{Script=Hangul}\p{Script=Hiragana}\p{Script=Katakana}]/u.test(
    stripped
  )
  if (hasCjk) {
    return stripped.replace(/\s+/g, '').trim()
  }
  return stripped.replace(/\s+/g, ' ').trim()
}

export function isLikelyIngredientToken(token: string) {
  if (!token) return false
  if (token.length < 2 || token.length > 40) return false
  const lower = token.toLowerCase()
  if (excludeWords.some(word => lower.includes(word.toLowerCase()))) return false
  if (sectionStopMarkers.some(marker => lower.includes(marker.toLowerCase()))) return false

  if (/^\d+([./-]\d+)*$/.test(token)) return false
  if (/^\d+(g|kg|ml|l|kcal|%)$/i.test(token)) return false
  if (/^\d{4}[./-]\d{1,2}[./-]\d{1,2}$/.test(token)) return false

  // 纯数字/单位/日期视为噪音；拉丁字母词与 E 编号保留
  if (/^[\d%.\-/]+$/.test(token)) return false

  return /[\p{Script=Han}\p{Script=Hangul}\p{Script=Hiragana}\p{Script=Katakana}a-zA-Z]/u.test(token)
}

export function extractIngredientLines(text: string) {
  const strictMatches = parseIngredientsFromText(text)
  if (strictMatches.length > 0) {
    return strictMatches
  }

  const looseMatches = parseIngredientsFromLooseText(text)
  if (looseMatches.length > 0) {
    return looseMatches
  }

  return []
}

export function mergeIngredientLines(primary: string[], fallback: string[]) {
  const seen = new Set<string>()
  const result: string[] = []

  for (const item of [...primary, ...fallback]) {
    const trimmed = item.trim()
    const key = trimmed.toLowerCase()
    if (!trimmed || seen.has(key)) {
      continue
    }
    seen.add(key)
    result.push(trimmed)
  }

  return result
}
