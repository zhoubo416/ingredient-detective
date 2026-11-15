export interface AuthUser {
  id: string
  email: string
  createdAt: string
}

const USER_STATE_KEY = 'authUser'

export function useAuthUserState() {
  return useState<AuthUser | null>(USER_STATE_KEY, () => null)
}

type RequestOptions = {
  method?: 'GET' | 'POST' | 'PUT' | 'DELETE'
  body?: unknown
  credentials?: 'include' | 'omit' | 'same-origin'
}

async function requestJson<T>(path: string, options: RequestOptions = {}): Promise<T> {
  const fetcher = import.meta.server ? useRequestFetch() : $fetch
  return (await fetcher(path, {
    credentials: 'include',
    ...options
  } as never)) as T
}

export function useAuth() {
  const user = useAuthUserState()
  const loading = useState<boolean>('authLoading', () => false)

  /** 拉取当前会话；401 时尝试用 refresh cookie 续期一次。 */
  async function fetchMe(): Promise<AuthUser | null> {
    loading.value = true
    try {
      const me = await requestJson<AuthUser>('/api/auth/me')
      user.value = me
      return me
    } catch (error) {
      const status = (error as { statusCode?: number }).statusCode
      if (status !== 401) {
        user.value = null
        return null
      }

      try {
        await requestJson('/api/auth/refresh', { method: 'POST' })
        const me = await requestJson<AuthUser>('/api/auth/me')
        user.value = me
        return me
      } catch {
        user.value = null
        return null
      }
    } finally {
      loading.value = false
    }
  }

  async function login(email: string, password: string): Promise<AuthUser> {
    const result = await requestJson<{ user: AuthUser }>('/api/auth/login', {
      method: 'POST',
      body: { email, password }
    })
    user.value = result.user
    return result.user
  }

  async function signup(email: string, password: string): Promise<AuthUser> {
    const result = await requestJson<{ user: AuthUser }>('/api/auth/signup', {
      method: 'POST',
      body: { email, password }
    })
    user.value = result.user
    return result.user
  }

  async function logout() {
    try {
      await requestJson('/api/auth/logout', { method: 'POST' })
    } finally {
      user.value = null
    }
  }

  return {
    user,
    loading,
    fetchMe,
    login,
    signup,
    logout
  }
}
