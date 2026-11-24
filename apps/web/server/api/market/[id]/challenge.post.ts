import { createError, getRouterParam, readBody } from 'h3'
import type { DuelDimension } from '~/shared/card-game'
import { requireApiUser } from '~/server/utils/auth'
import { challengeListing } from '~/server/utils/card-game'

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  const listingId = getRouterParam(event, 'id')
  const body = await readBody<{ cardId?: string; dimension?: string }>(event).catch(
    () => null
  )

  if (!listingId) {
    throw createError({ statusCode: 400, statusMessage: 'listing_id_required' })
  }
  const cardId = body?.cardId?.trim()
  if (!cardId) {
    throw createError({ statusCode: 400, statusMessage: 'card_id_required' })
  }
  if (body?.dimension !== 'health' && body?.dimension !== 'harm') {
    throw createError({ statusCode: 400, statusMessage: 'invalid_dimension' })
  }

  const duel = await challengeListing(
    user.id,
    listingId,
    cardId,
    body.dimension as DuelDimension
  )
  return { duel }
})
