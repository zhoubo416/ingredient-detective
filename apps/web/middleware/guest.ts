export default defineNuxtRouteMiddleware(async () => {
  const { user, fetchMe } = useAuth()

  const current = user.value ?? (await fetchMe())
  if (current) {
    return navigateTo('/dashboard')
  }
})
