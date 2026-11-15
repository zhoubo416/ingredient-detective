export default defineNuxtRouteMiddleware(async () => {
  const { user, fetchMe } = useAuth()

  if (user.value) {
    return
  }

  const current = await fetchMe()
  if (!current) {
    return navigateTo('/login')
  }
})
