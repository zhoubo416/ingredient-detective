import { createError, getRouterParam } from 'h3'
import { z } from 'zod'
import { requireApiUser } from '~/server/utils/auth'
import { query } from '~/server/utils/db'

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  const id = z.string().uuid().safeParse(getRouterParam(event, 'id'))
  if (!id.success) throw createError({ statusCode: 400, statusMessage: 'invalid_id' })
  // Clear the content but retain the usage event for daily quota accounting.
  await query(
    `update calorie_results set deleted_at = now(), result = '{}'::jsonb, portions = null
     where id = $1 and user_id = $2 and deleted_at is null`, [id.data, user.id]
  )
  return { success: true }
})
