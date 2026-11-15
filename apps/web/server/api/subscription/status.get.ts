import { FREE_MODE, getSubscriptionStatusForUser } from '~/server/utils/subscription'
import { requireApiUser } from '~/server/utils/auth'

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  const status = await getSubscriptionStatusForUser(user.id)

  // 免费模式：让未升级的旧版本客户端也解锁分析功能
  return FREE_MODE ? { ...status, isPro: true } : status
})
