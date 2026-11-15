function extractAuthError(error: unknown) {
  if (!error || typeof error !== 'object') {
    return { code: '', message: '', statusCode: 0 }
  }

  const record = error as Record<string, unknown>
  const data =
    record.data && typeof record.data === 'object'
      ? (record.data as Record<string, unknown>)
      : {}

  const statusCode =
    typeof record.statusCode === 'number'
      ? record.statusCode
      : typeof data.statusCode === 'number'
        ? data.statusCode
        : 0

  const code =
    (typeof data.statusMessage === 'string' && data.statusMessage) ||
    (typeof record.statusMessage === 'string' && record.statusMessage) ||
    ''

  const message =
    (typeof data.message === 'string' && data.message) ||
    (typeof record.message === 'string' && record.message) ||
    ''

  return { code, message, statusCode }
}

export function useAuthFeedback() {
  function mapAuthError(error: unknown) {
    const { code, message, statusCode } = extractAuthError(error)

    switch (code) {
      case 'invalid_credentials':
        return '邮箱或密码不正确。'
      case 'email_already_registered':
        return '该邮箱已经注册，请直接登录。'
      case 'rate_limited':
        return '请求过于频繁，请稍后再试。'
      case 'database_unavailable':
        return '服务暂时不可用，请稍后重试。'
      case 'token_expired':
      case 'invalid_session':
        return '登录状态已失效，请重新登录。'
    }

    if (statusCode === 429) {
      return '请求过于频繁，请稍后再试。'
    }
    if (statusCode >= 500) {
      return '服务暂时不可用，请稍后重试。'
    }

    return message || '认证请求失败，请稍后重试。'
  }

  return { mapAuthError }
}
