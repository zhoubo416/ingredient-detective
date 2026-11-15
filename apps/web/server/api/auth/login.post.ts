import { createError, getHeader, readBody } from 'h3'
import { z } from 'zod'
import { createSession, findUserWithPassword, setAuthCookies } from '~/server/utils/auth'
import { consumeDummyVerify, verifyPassword } from '~/server/utils/password'
import { checkRateLimit } from '~/server/utils/rate-limit'

const bodySchema = z.object({
  email: z.string().trim().min(3).max(254),
  password: z.string().min(1).max(128)
})

export default defineEventHandler(async event => {
  const ip = getHeader(event, 'x-forwarded-for')?.split(',')[0]?.trim() || 'local'
  const body = bodySchema.parse(await readBody(event))
  const email = body.email.toLowerCase()

  const ipLimit = checkRateLimit(`login:ip:${ip}`, 20, 60_000)
  const emailLimit = checkRateLimit(`login:email:${email}`, 8, 60_000)
  if (!ipLimit.allowed || !emailLimit.allowed) {
    throw createError({
      statusCode: 429,
      statusMessage: 'rate_limited',
      data: {
        retryAfterSeconds: Math.max(ipLimit.retryAfterSeconds, emailLimit.retryAfterSeconds)
      }
    })
  }

  const user = await findUserWithPassword(email)

  if (!user) {
    await consumeDummyVerify(body.password)
    throw createError({
      statusCode: 401,
      statusMessage: 'invalid_credentials'
    })
  }

  const valid = await verifyPassword(body.password, user.password_hash)
  if (!valid) {
    throw createError({
      statusCode: 401,
      statusMessage: 'invalid_credentials'
    })
  }

  const authenticated = { id: user.id, email: user.email }
  const tokens = await createSession(authenticated)
  setAuthCookies(event, tokens)

  return {
    user: {
      id: user.id,
      email: user.email,
      createdAt: new Date(user.created_at).toISOString()
    },
    ...tokens
  }
})
