import { createError, readBody } from 'h3'
import { requireApiUser } from '~/server/utils/auth'
import { mintCard } from '~/server/utils/card-game'

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  const body = await readBody<{ analysisId?: string }>(event).catch(() => null)
  const analysisId = body?.analysisId?.trim()

  if (!analysisId) {
    throw createError({ statusCode: 400, statusMessage: 'analysis_id_required' })
  }

  const card = await mintCard(user.id, analysisId)
  return { card }
})
