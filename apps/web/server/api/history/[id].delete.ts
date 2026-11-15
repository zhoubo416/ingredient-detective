import { createError, getRouterParam } from 'h3'
import { requireApiUser } from '~/server/utils/auth'
import { query } from '~/server/utils/db'

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  const id = getRouterParam(event, 'id')

  if (!id) {
    throw createError({
      statusCode: 400,
      statusMessage: 'History id is required.'
    })
  }

  await query(`delete from analysis_results where id = $1 and user_id = $2`, [
    id,
    user.id
  ])

  return { success: true }
})
