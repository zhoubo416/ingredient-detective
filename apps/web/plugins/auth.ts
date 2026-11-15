/**
 * 启动时恢复会话：SSR 通过 useRequestFetch 透传 cookie，
 * 客户端直接请求 /api/auth/me（401 时会自动尝试 refresh）。
 */
export default defineNuxtPlugin(async () => {
  const { fetchMe } = useAuth()
  await fetchMe()
})
