import { createHash } from 'node:crypto'
import {
  ANALYSIS_SCHEMA_VERSION,
  PROMPT_VERSION,
  SCORE_VERSION
} from '~/shared/analysis'

const FIELD_SEPARATOR = String.fromCharCode(0)
const RECORD_SEPARATOR = String.fromCharCode(1)

/**
 * 缓存 key 包含语言与三个版本号：prompt / schema / 评分规则任一变化都会自然失效。
 * 缓存内容不包含用户标识、健康信息或原始图片。
 */
export function buildAnalysisCacheKey(lines: string[], lang: string) {
  const normalized = lines
    .map(line => line.trim())
    .filter(Boolean)
    .join(FIELD_SEPARATOR)

  const versioned = [
    normalized,
    lang,
    `schema:${ANALYSIS_SCHEMA_VERSION}`,
    `score:${SCORE_VERSION}`,
    `prompt:${PROMPT_VERSION}`
  ].join(RECORD_SEPARATOR)

  return createHash('sha256').update(versioned).digest('hex')
}
