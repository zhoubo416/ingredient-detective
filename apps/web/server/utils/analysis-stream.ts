/**
 * 上游 SSE 读取 + NDJSON 逐行解析。
 *
 * 模型侧要求每行一个完整 JSON 对象；解析器对代码块围栏、空行、
 * pretty-print（多行对象）都做了容错，最坏情况下退化为「流结束后整体解析」。
 */

export class NdjsonParser {
  private buffer = ''
  private leftovers: string[] = []

  constructor(private readonly onObject: (value: Record<string, unknown>) => void) {}

  push(chunk: string) {
    this.buffer += chunk

    let newlineIndex: number
    while ((newlineIndex = this.buffer.indexOf('\n')) >= 0) {
      const line = this.buffer.slice(0, newlineIndex).replace(/\r$/, '').trim()
      this.buffer = this.buffer.slice(newlineIndex + 1)
      this.consumeLine(line)
    }
  }

  /** 返回无法按单行解析的片段，供整体兜底解析使用。 */
  flush(): string[] {
    const rest = this.buffer.trim()
    this.buffer = ''
    if (rest) {
      this.consumeLine(rest)
    }
    return this.leftovers
  }

  private consumeLine(rawLine: string) {
    const line = stripFence(rawLine)
    if (!line) {
      return
    }
    if (!line.startsWith('{')) {
      this.leftovers.push(rawLine)
      return
    }

    try {
      const parsed = JSON.parse(line) as unknown
      if (parsed && typeof parsed === 'object' && !Array.isArray(parsed)) {
        this.onObject(parsed as Record<string, unknown>)
      } else {
        this.leftovers.push(rawLine)
      }
    } catch {
      this.leftovers.push(rawLine)
    }
  }
}

function stripFence(line: string) {
  return line
    .replace(/^```(?:json|ndjson)?/i, '')
    .replace(/```$/, '')
    .trim()
}

/**
 * 从任意文本中提取所有平衡的 JSON 对象。
 * 用于模型未遵守「一行一个对象」时的兜底恢复。
 */
export function extractJsonObjects(text: string): Record<string, unknown>[] {
  const cleaned = text.replace(/```(?:json|ndjson)?/gi, '').replace(/```/g, '')
  const objects: Record<string, unknown>[] = []

  let depth = 0
  let start = -1
  let inString = false
  let escaped = false

  for (let index = 0; index < cleaned.length; index += 1) {
    const char = cleaned[index]

    if (inString) {
      if (escaped) {
        escaped = false
      } else if (char === '\\') {
        escaped = true
      } else if (char === '"') {
        inString = false
      }
      continue
    }

    if (char === '"') {
      inString = true
      continue
    }

    if (char === '{') {
      if (depth === 0) {
        start = index
      }
      depth += 1
      continue
    }

    if (char === '}') {
      depth -= 1
      if (depth === 0 && start >= 0) {
        const candidate = cleaned.slice(start, index + 1)
        start = -1
        try {
          const parsed = JSON.parse(candidate) as unknown
          if (parsed && typeof parsed === 'object' && !Array.isArray(parsed)) {
            objects.push(parsed as Record<string, unknown>)
          }
        } catch {
          // 忽略无法解析的片段
        }
      }
      if (depth < 0) {
        depth = 0
      }
    }
  }

  return objects
}

function parseSseDataLine(line: string): string {
  const trimmed = line.trim()
  if (!trimmed.startsWith('data:')) {
    return ''
  }

  const data = trimmed.slice(5).trim()
  if (!data || data === '[DONE]') {
    return ''
  }

  try {
    const payload = JSON.parse(data) as {
      choices?: Array<{
        delta?: { content?: string }
        message?: { content?: string }
      }>
    }
    const choice = payload.choices?.[0]
    const content = choice?.delta?.content ?? choice?.message?.content
    return typeof content === 'string' ? content : ''
  } catch {
    return ''
  }
}

export async function* iterateLlmContent(
  response: Response,
  controller?: AbortController,
  idleTimeoutMs = 30_000
): AsyncGenerator<string> {
  const reader = response.body?.getReader()
  if (!reader) {
    return
  }

  const decoder = new TextDecoder()
  let buffer = ''
  let lastChunkAt = Date.now()

  const idleTimer = setInterval(() => {
    if (Date.now() - lastChunkAt > idleTimeoutMs) {
      controller?.abort()
    }
  }, 5_000)

  try {
    while (true) {
      const { done, value } = await reader.read()
      if (done) {
        break
      }
      lastChunkAt = Date.now()
      buffer += decoder.decode(value, { stream: true })

      let newlineIndex: number
      while ((newlineIndex = buffer.indexOf('\n')) >= 0) {
        const line = buffer.slice(0, newlineIndex).replace(/\r$/, '')
        buffer = buffer.slice(newlineIndex + 1)
        const content = parseSseDataLine(line)
        if (content) {
          yield content
        }
      }
    }

    buffer += decoder.decode()
    if (buffer.trim()) {
      const content = parseSseDataLine(buffer)
      if (content) {
        yield content
      }
    }
  } finally {
    clearInterval(idleTimer)
    try {
      await reader.cancel()
    } catch {
      // 连接已关闭
    }
  }
}
