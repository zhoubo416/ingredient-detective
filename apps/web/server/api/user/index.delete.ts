import { getSupabaseAdminClient, requireApiUser } from '~/server/utils/supabase'

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)

  const supabase = getSupabaseAdminClient()

  // 1. 清空用户订阅数据的 app_metadata，防止残留
  await supabase.auth.admin.updateUserById(user.id, {
    app_metadata: {}
  })

  // 2. 删除分析记录
  const { error: dbError } = await supabase
    .from('analysis_results')
    .delete()
    .eq('user_id', user.id)

  if (dbError) {
    throw createError({
      statusCode: 500,
      statusMessage: dbError.message
    })
  }

  // 3. 删除 Auth 用户
  const { error: authError } = await supabase.auth.admin.deleteUser(user.id)

  if (authError) {
    throw createError({
      statusCode: 500,
      statusMessage: authError.message
    })
  }

  return {
    success: true
  }
})
