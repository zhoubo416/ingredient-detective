import { requireApiUser } from '~/server/utils/auth'
import { markDuelsSeen } from '~/server/utils/card-game'

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  return markDuelsSeen(user.id)
})
