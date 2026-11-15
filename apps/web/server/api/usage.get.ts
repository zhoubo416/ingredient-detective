import { getQuotaStatus } from '~/server/utils/quota'
import { requireApiUser } from '~/server/utils/auth'

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  return getQuotaStatus(user.id)
})
