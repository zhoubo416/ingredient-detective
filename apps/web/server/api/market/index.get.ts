import { requireApiUser } from '~/server/utils/auth'
import { listMarket } from '~/server/utils/card-game'

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  return { listings: await listMarket(user.id) }
})
