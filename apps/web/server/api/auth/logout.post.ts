import { readBody } from 'h3'
import {
  clearAuthCookies,
  getRefreshTokenFromCookie,
  revokeRefreshToken
} from '~/server/utils/auth'

export default defineEventHandler(async event => {
  const cookieToken = getRefreshTokenFromCookie(event)

  let bodyToken: string | undefined
  try {
    const body = (await readBody(event)) as { refreshToken?: unknown } | undefined
    if (typeof body?.refreshToken === 'string') {
      bodyToken = body.refreshToken
    }
  } catch {
    bodyToken = undefined
  }

  const raw = bodyToken || cookieToken
  if (raw) {
    await revokeRefreshToken(raw)
  }

  clearAuthCookies(event)

  return { success: true }
})
