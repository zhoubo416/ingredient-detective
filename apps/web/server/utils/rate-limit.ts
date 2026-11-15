/**
 * 进程内滑动窗口限流。
 *
 * 单实例部署下是精确的；多实例部署时每个实例各算一份，
 * 只作为「防止连点/脚本刷」的第一道闸，日配额才是硬上限。
 */

const buckets = new Map<string, number[]>()
let lastCleanupAt = 0

export interface RateLimitResult {
  allowed: boolean
  retryAfterSeconds: number
}

export function checkRateLimit(
  key: string,
  limit = 6,
  windowMs = 60_000
): RateLimitResult {
  const now = Date.now()
  cleanup(now, windowMs)

  const recent = (buckets.get(key) ?? []).filter(at => now - at < windowMs)

  if (recent.length >= limit) {
    buckets.set(key, recent)
    const oldest = recent[0] ?? now
    return {
      allowed: false,
      retryAfterSeconds: Math.max(1, Math.ceil((windowMs - (now - oldest)) / 1000))
    }
  }

  recent.push(now)
  buckets.set(key, recent)
  return { allowed: true, retryAfterSeconds: 0 }
}

function cleanup(now: number, windowMs: number) {
  if (now - lastCleanupAt < 60_000) {
    return
  }
  lastCleanupAt = now

  for (const [key, stamps] of buckets) {
    const alive = stamps.filter(at => now - at < windowMs)
    if (alive.length === 0) {
      buckets.delete(key)
    } else {
      buckets.set(key, alive)
    }
  }
}

/** 测试用：清空所有计数。 */
export function resetRateLimitStore() {
  buckets.clear()
  lastCleanupAt = 0
}
