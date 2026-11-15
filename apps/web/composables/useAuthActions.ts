export function useAuthActions() {
  const auth = useAuth()

  async function signIn(email: string, password: string) {
    return auth.login(email, password)
  }

  async function signUp(email: string, password: string) {
    return auth.signup(email, password)
  }

  async function signOut() {
    await auth.logout()
  }

  return {
    signIn,
    signUp,
    signOut
  }
}
