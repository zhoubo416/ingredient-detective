import { requireApiUser } from '~/server/utils/auth'
import {
  getDailyDuelUsage,
  getProfileSummary,
  listMyCards
} from '~/server/utils/card-game'

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  const [profile, cards, duelsUsed] = await Promise.all([
    getProfileSummary(user.id),
    listMyCards(user.id),
    getDailyDuelUsage(user.id)
  ])

  return {
    profile,
    cards,
    today: { duelsUsed }
  }
})
