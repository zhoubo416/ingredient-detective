import { createError, readBody } from 'h3'
import { requireApiUser } from '~/server/utils/auth'
import { createListing } from '~/server/utils/card-game'

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  const body = await readBody<{ cardId?: string }>(event).catch(() => null)
  const cardId = body?.cardId?.trim()

  if (!cardId) {
    throw createError({ statusCode: 400, statusMessage: 'card_id_required' })
  }

  return { listing: await createListing(user.id, cardId) }
})
