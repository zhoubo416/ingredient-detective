import { getQuery } from 'h3'
import { requireApiUser } from '~/server/utils/auth'
import { listDuels } from '~/server/utils/card-game'

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  const queryParams = getQuery(event)
  const limit = Math.min(Math.max(Number(queryParams.limit ?? 30), 1), 50)

  return { items: await listDuels(user.id, limit) }
})
