import { requireApiUser } from '~/server/utils/auth'
import { getDailyDuelUsage, getProfileSummary } from '~/server/utils/card-game'
import { getQuotaStatus } from '~/server/utils/quota'

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  const [profile, duelsUsed, quota] = await Promise.all([
    getProfileSummary(user.id),
    getDailyDuelUsage(user.id),
    getQuotaStatus(user.id)
  ])

  return {
    profile,
    today: {
      duelsUsed,
      analysesUsed: quota.used,
      analysesLimit: quota.limit,
      quotaResetAt: quota.resetAt
    }
  }
})
