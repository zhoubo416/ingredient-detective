/**
 * 模型名与 provider 的匹配。
 *
 * 单独成文件是为了可测：`analysis.ts` 依赖 Nuxt 的 `#imports`，
 * 在 vitest 里加载不了。
 */

export type LlmProvider = 'deepseek' | 'qwen'

export const DEFAULT_MODELS: Record<LlmProvider, string> = {
  deepseek: 'deepseek-v4-flash',
  qwen: 'qwen-plus'
}

/**
 * 选模型名。
 *
 * `LLM_MODEL` 是单个配置项，但两个 provider 的模型名不通用：把
 * `deepseek-v4-flash` 发给 DashScope 会直接报模型不存在。所以当配置的模型名
 * 明显属于另一个 provider 时，回退到该 provider 的默认模型，而不是发一个必然
 * 失败的请求。无法判断归属的自定义模型名（如微调模型）保持原样。
 */
export function pickModel(configured: string, provider: LlmProvider): string {
  const fallback = DEFAULT_MODELS[provider]
  const trimmed = configured.trim()

  if (!trimmed) {
    return fallback
  }

  const looksDeepseek = trimmed.startsWith('deepseek')
  const looksQwen = trimmed.startsWith('qwen')

  if (provider === 'qwen' && looksDeepseek) {
    return fallback
  }
  if (provider === 'deepseek' && looksQwen) {
    return fallback
  }

  return trimmed
}
