import { createError, getRouterParam } from 'h3'
import { requireApiUser } from '~/server/utils/auth'
import { cancelListing } from '~/server/utils/card-game'

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  const listingId = getRouterParam(event, 'id')

  if (!listingId) {
    throw createError({ statusCode: 400, statusMessage: 'listing_id_required' })
  }

  return cancelListing(user.id, listingId)
})
