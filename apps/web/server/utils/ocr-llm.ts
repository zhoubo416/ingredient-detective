import { resolveLlmConfig } from '~/server/utils/analysis'
import { extractJsonObjects } from '~/server/utils/analysis-stream'

const EXTRACT_TIMEOUT_MS = 20_000
const MAX_INPUT_CHARS = 4_000

/**
 * 用一次小请求从包装文字中抽取配料表。
 * 作为多语言正则的兜底，避免为每种语言维护关键词表。
 */
export async function extractIngredientLinesWithLlm(
  rawText: string,
  _lang: string
): Promise<string[]> {
  const text = rawText.trim()
  if (!text) {
    return []
  }

  const llm = resolveLlmConfig()
  if (!llm) {
    return []
  }

  const controller = new AbortController()
  const timeout = setTimeout(() => controller.abort(), EXTRACT_TIMEOUT_MS)

  try {
    const response = await fetch(llm.url, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        Authorization: `Bearer ${llm.apiKey}`
      },
      body: JSON.stringify({
        model: llm.model,
        temperature: 0,
        max_tokens: 800,
        messages: [
          {
            role: 'system',
            content:
              '你是配料表抽取器。只输出 JSON 对象 {"ingredients": ["配料1", "配料2"]}。保留原文语言，不要翻译，不要解释，不要输出其他文字。'
          },
          {
            role: 'user',
            content: `请从以下包装文字中提取配料表：\n"""\n${text.slice(0, MAX_INPUT_CHARS)}\n"""`
          }
        ]
      }),
      signal: controller.signal
    })

    if (!response.ok) {
      return []
    }

    const payload = (await response.json()) as {
      choices?: Array<{ message?: { content?: string } }>
    }
    const content = payload.choices?.[0]?.message?.content ?? ''
    if (!content) {
      return []
    }

    const objects = extractJsonObjects(content)
    const target = objects.find(item => Array.isArray(item.ingredients))
    const items = target?.ingredients
    if (!Array.isArray(items)) {
      return []
    }

    return items
      .map(item => String(item).trim())
      .filter(item => item.length > 0 && item.length <= 80)
  } catch {
    return []
  } finally {
    clearTimeout(timeout)
  }
}
