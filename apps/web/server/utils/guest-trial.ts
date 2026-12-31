import { createHash, randomUUID } from 'node:crypto'
import { createError, getHeader, getRequestIP, type H3Event } from 'h3'
import { requireApiUser } from '~/server/utils/auth'
import { queryOne } from '~/server/utils/db'
import { assertGlobalCapacity } from '~/server/utils/quota'
import { checkRateLimit } from '~/server/utils/rate-limit'

type AnalysisAccess =
  | { userId: string; guestKey: null }
  | { userId: null; guestKey: string }

// 仅 OCR、配料流式分析、热量估算接受显式的游客凭据。失效的登录态不能降级为游客。
export async function getAnalysisAccess(event: H3Event): Promise<AnalysisAccess> {
  const auth = getHeader(event, 'authorization') ?? ''
  const token = /^Guest ([a-f0-9]{64})$/.exec(auth)?.[1]
  if (!token) {
    const user = await requireApiUser(event)
    return { userId: user.id, guestKey: null }
  }

  // 网关应覆盖客户端传入的转发头。按来源限流，防止频繁更换安装标识。
  const ip = getRequestIP(event, { xForwardedFor: true }) ?? 'local'
  if (!checkRateLimit(`guest-ip:${ip}`, 12).allowed) {
    throw createError({ statusCode: 429, statusMessage: 'rate_limited' })
  }
  return { userId: null, guestKey: createHash('sha256').update(token).digest('hex') }
}

export async function checkGuestTrial(key: string) {
  const row = await queryOne<{ completed_at: Date | null }>(
    `select completed_at from guest_trials
     where token_hash = $1 and (completed_at is not null or started_at > now() - interval '5 minutes')`,
    [key]
  )
  if (row?.completed_at) {
    throw createError({ statusCode: 409, statusMessage: 'guest_trial_used' })
  }
  if (row) throw createError({ statusCode: 429, statusMessage: 'rate_limited' })
}

// 两种分析共用同一行。条件写入防止并发双扣，超时可接管崩溃进程留下的占位。
// 模型调用期间不占用数据库连接，迟到的旧请求不能完成或删除新请求的占位。
export async function runGuestTrial<T>(key: string, analyze: () => Promise<T>): Promise<T> {
  await assertGlobalCapacity()
  const params = [key, randomUUID()]
  const reserved = await queryOne(
    `insert into guest_trials (token_hash, request_id) values ($1, $2)
     on conflict (token_hash) do update set request_id = excluded.request_id, started_at = now()
     where guest_trials.completed_at is null and guest_trials.started_at <= now() - interval '5 minutes'
     returning request_id`, params
  )
  if (!reserved) {
    await checkGuestTrial(key)
    throw createError({ statusCode: 429, statusMessage: 'rate_limited' })
  }
  try {
    const result = await analyze()
    const completed = await queryOne(
      `update guest_trials set completed_at = now()
       where token_hash = $1 and request_id = $2 and completed_at is null returning request_id`, params
    )
    if (!completed) throw createError({ statusCode: 409, statusMessage: 'guest_trial_expired' })
    return result
  } catch (error) {
    await queryOne(
      'delete from guest_trials where token_hash = $1 and request_id = $2 and completed_at is null',
      params
    ).catch(() => undefined)
    throw error
  }
}
