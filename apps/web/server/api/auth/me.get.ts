import { createError } from 'h3'
import { findUserById, requireApiUser } from '~/server/utils/auth'

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  const record = await findUserById(user.id)

  if (!record) {
    throw createError({
      statusCode: 401,
      statusMessage: 'invalid_session'
    })
  }

  return {
    id: record.id,
    email: record.email,
    createdAt: new Date(record.created_at).toISOString()
  }
})
