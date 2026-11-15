import { createError, readBody } from 'h3'
import { z } from 'zod'
import {
  getRefreshTokenFromCookie,
  rotateRefreshToken,
  setAuthCookies
} from '~/server/utils/auth'

const bodySchema = z.object({
  refreshToken: z.string().trim().min(10).optional()
})

export default defineEventHandler(async event => {
  const cookieToken = getRefreshTokenFromCookie(event)

  let bodyToken: string | undefined
  try {
    const body = await readBody(event)
    bodyToken = bodySchema.parse(body ?? {}).refreshToken
  } catch {
    bodyToken = undefined
  }

  const raw = bodyToken || cookieToken
  if (!raw) {
    throw createError({
      statusCode: 401,
      statusMessage: 'missing_refresh_token'
    })
  }

  const result = await rotateRefreshToken(raw)
  if (!result) {
    throw createError({
      statusCode: 401,
      statusMessage: 'invalid_refresh_token'
    })
  }

  setAuthCookies(event, result.tokens)

  return {
    user: result.user,
    ...result.tokens
  }
})
