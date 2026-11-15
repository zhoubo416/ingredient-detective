import { clearAuthCookies, requireApiUser } from '~/server/utils/auth'
import { query } from '~/server/utils/db'

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)

  // 外键级联删除分析记录与 refresh token
  await query(`delete from users where id = $1`, [user.id])

  clearAuthCookies(event)

  return { success: true }
})
