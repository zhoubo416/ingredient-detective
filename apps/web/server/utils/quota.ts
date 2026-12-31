import { createError } from 'h3'
import { useRuntimeConfig } from '#imports'
import { queryOne } from '~/server/utils/db'

export interface QuotaStatus {
  limit: number
  used: number
  remaining: number
  resetAt: string
}

interface QuotaConfig {
  dailyLimit: number
  globalCap: number
  offsetMinutes: number
}

function readConfig(): QuotaConfig {
  const config = useRuntimeConfig()
  return {
    dailyLimit: Number(config.dailyAnalysisQuota) || 3,
    globalCap: Number(config.globalDailyAnalysisCap) || 3000,
    offsetMinutes: Number(config.quotaTimezoneOffsetMinutes) || 480
  }
}

/** 以固定时区计算「今天」的窗口（默认 UTC+8）。 */
export function getQuotaWindow(offsetMinutes = 480, now = new Date()) {
  const shifted = new Date(now.getTime() + offsetMinutes * 60_000)
  const shiftedStart = Date.UTC(
    shifted.getUTCFullYear(),
    shifted.getUTCMonth(),
    shifted.getUTCDate()
  )

  const start = new Date(shiftedStart - offsetMinutes * 60_000)
  const end = new Date(start.getTime() + 86_400_000)
  return { start, end }
}

async function countAnalyses(userId: string | null, start: Date, end: Date) {
  const row = await queryOne<{ count: number }>(
    `select (
       (select count(*) from analysis_results where cache_hit = false
         and created_at >= $1 and created_at < $2 and ($3::uuid is null or user_id = $3))
       + (select count(*) from calorie_results
         where created_at >= $1 and created_at < $2 and ($3::uuid is null or user_id = $3))
       + (select count(*) from guest_trials
         where $3::uuid is null and completed_at >= $1 and completed_at < $2)
     )::int as count`,
    [start.toISOString(), end.toISOString(), userId]
  )
  return Number(row?.count ?? 0)
}

/** 当天加购的分析次数；表不存在或查询失败时按 0 处理。 */
async function getAnalysisBonus(
  userId: string,
  start: Date,
  end: Date
): Promise<number> {
  try {
    const row = await queryOne<{ count: number }>(
      `select count(*)::int as count from analysis_boosts
       where user_id = $1 and kind = 'analysis'
         and created_at >= $2 and created_at < $3`,
      [userId, start.toISOString(), end.toISOString()]
    )
    return Number(row?.count ?? 0)
  } catch {
    return 0
  }
}

export async function getQuotaStatus(userId: string): Promise<QuotaStatus> {
  const { dailyLimit, offsetMinutes } = readConfig()
  const { start, end } = getQuotaWindow(offsetMinutes)
  const limit = dailyLimit + (await getAnalysisBonus(userId, start, end))
  const used = await countAnalyses(userId, start, end)

  return {
    limit,
    used,
    remaining: Math.max(0, limit - used),
    resetAt: end.toISOString()
  }
}

export async function assertGlobalCapacity() {
  const { globalCap, offsetMinutes } = readConfig()
  const { start, end } = getQuotaWindow(offsetMinutes)
  if (await countAnalyses(null, start, end) >= globalCap) {
    throw createError({
      statusCode: 503,
      statusMessage: 'service_capacity_reached',
      data: { globalCap }
    })
  }
}

export async function assertWithinQuota(userId: string): Promise<QuotaStatus> {
  const [status] = await Promise.all([getQuotaStatus(userId), assertGlobalCapacity()])
  if (status.used >= status.limit) {
    throw createError({
      statusCode: 429,
      statusMessage: 'daily_quota_exceeded',
      data: { quota: status }
    })
  }

  return status
}
