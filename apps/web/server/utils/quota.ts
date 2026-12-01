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
  const row = userId
    ? await queryOne<{ count: number }>(
        `select count(*)::int as count from analysis_results
         where user_id = $1 and created_at >= $2 and created_at < $3 and cache_hit = false`,
        [userId, start.toISOString(), end.toISOString()]
      )
    : await queryOne<{ count: number }>(
        `select count(*)::int as count from analysis_results
         where created_at >= $1 and created_at < $2 and cache_hit = false`,
        [start.toISOString(), end.toISOString()]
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

export async function assertWithinQuota(userId: string): Promise<QuotaStatus> {
  const { dailyLimit, globalCap, offsetMinutes } = readConfig()
  const { start, end } = getQuotaWindow(offsetMinutes)
  const limit = dailyLimit + (await getAnalysisBonus(userId, start, end))

  const [used, globalUsed] = await Promise.all([
    countAnalyses(userId, start, end),
    countAnalyses(null, start, end)
  ])

  if (globalUsed >= globalCap) {
    throw createError({
      statusCode: 503,
      statusMessage: 'service_capacity_reached',
      data: { globalCap }
    })
  }

  const status: QuotaStatus = {
    limit,
    used,
    remaining: Math.max(0, limit - used),
    resetAt: end.toISOString()
  }

  if (used >= limit) {
    throw createError({
      statusCode: 429,
      statusMessage: 'daily_quota_exceeded',
      data: { quota: status }
    })
  }

  return status
}
