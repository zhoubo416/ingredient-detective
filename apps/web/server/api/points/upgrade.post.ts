import { createError, readBody } from 'h3'
import type { UpgradeKind } from '~/shared/card-game'
import { requireApiUser } from '~/server/utils/auth'
import { upgradeProfile } from '~/server/utils/card-game'

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  const body = await readBody<{ kind?: string }>(event).catch(() => null)
  const kind = body?.kind

  if (kind !== 'analysis' && kind !== 'duel' && kind !== 'market') {
    throw createError({ statusCode: 400, statusMessage: 'invalid_upgrade_kind' })
  }

  return { profile: await upgradeProfile(user.id, kind as UpgradeKind) }
})
