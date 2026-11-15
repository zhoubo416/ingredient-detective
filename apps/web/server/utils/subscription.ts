import { createError } from 'h3'
import { PRO_ENTITLEMENT_ID } from '~/shared/subscription'
import type { SubscriptionStatusResponse } from '~/shared/subscription'
import { queryOne } from '~/server/utils/db'

// 免费模式：关闭 Pro 门禁。保留全部订阅逻辑，未来恢复付费时改为 false。
export const FREE_MODE = true

type MetadataRecord = Record<string, unknown>

interface SubscriptionUpdateInput {
  isPro: boolean
  source?: string | null
  subscriptionStatus?: string | null
  expirationDate?: string | null
}

function asRecord(value: unknown): MetadataRecord {
  if (!value || typeof value !== 'object' || Array.isArray(value)) {
    return {}
  }

  return value as MetadataRecord
}

function asNullableString(value: unknown) {
  if (typeof value !== 'string') {
    return null
  }

  const trimmed = value.trim()
  return trimmed ? trimmed : null
}

function normalizeSubscriptionStatus(metadata: MetadataRecord): SubscriptionStatusResponse {
  const subscription = asRecord(metadata.subscription)
  const nestedIsPro = typeof subscription.isPro === 'boolean' ? subscription.isPro : null
  const topLevelIsPro = typeof metadata[PRO_ENTITLEMENT_ID] === 'boolean'
    ? metadata[PRO_ENTITLEMENT_ID] as boolean
    : null

  return {
    isPro: nestedIsPro ?? topLevelIsPro ?? false,
    entitlementId: PRO_ENTITLEMENT_ID,
    source: asNullableString(subscription.source),
    subscriptionStatus: asNullableString(subscription.subscriptionStatus),
    expirationDate: asNullableString(subscription.expirationDate),
    syncedAt: asNullableString(subscription.syncedAt)
  }
}

async function loadUserMetadata(userId: string) {
  const row = await queryOne<{ metadata: MetadataRecord | null }>(
    `select metadata from users where id = $1`,
    [userId]
  )

  if (!row) {
    throw createError({
      statusCode: 401,
      statusMessage: 'invalid_session'
    })
  }

  return asRecord(row.metadata)
}

export async function getSubscriptionStatusForUser(userId: string) {
  return normalizeSubscriptionStatus(await loadUserMetadata(userId))
}

export async function updateSubscriptionStatusForUser(
  userId: string,
  input: SubscriptionUpdateInput
) {
  const metadata = await loadUserMetadata(userId)
  const currentSubscription = asRecord(metadata.subscription)

  const nextMetadata: MetadataRecord = {
    ...metadata,
    [PRO_ENTITLEMENT_ID]: input.isPro,
    subscription: {
      ...currentSubscription,
      entitlementId: PRO_ENTITLEMENT_ID,
      isPro: input.isPro,
      source: input.source ?? asNullableString(currentSubscription.source),
      subscriptionStatus: input.subscriptionStatus ?? null,
      expirationDate: input.expirationDate ?? null,
      syncedAt: new Date().toISOString()
    }
  }

  await queryOne(
    `update users set metadata = $2::jsonb, updated_at = now() where id = $1 returning id`,
    [userId, JSON.stringify(nextMetadata)]
  )

  return normalizeSubscriptionStatus(nextMetadata)
}

export async function requireProAccess(userId: string) {
  if (FREE_MODE) {
    return {
      isPro: true,
      entitlementId: PRO_ENTITLEMENT_ID,
      source: 'free_mode',
      subscriptionStatus: null,
      expirationDate: null,
      syncedAt: null
    } satisfies SubscriptionStatusResponse
  }

  const status = await getSubscriptionStatusForUser(userId)

  if (status.isPro) {
    return status
  }

  throw createError({
    statusCode: 403,
    statusMessage: '当前账号未开通 Pro，暂无法使用图片上传或文字配料分析。请先在移动端升级 Pro。'
  })
}
