import { createError, getHeader, readBody } from 'h3'
import { z } from 'zod'
import { createSession, findUserByEmail, setAuthCookies } from '~/server/utils/auth'
import { hashPassword } from '~/server/utils/password'
import { queryOne } from '~/server/utils/db'
import { checkRateLimit } from '~/server/utils/rate-limit'

const bodySchema = z.object({
  email: z.string().trim().email().max(254),
  password: z.string().min(6).max(128)
})

export default defineEventHandler(async event => {
  const ip = getHeader(event, 'x-forwarded-for')?.split(',')[0]?.trim() || 'local'
  const ipLimit = checkRateLimit(`signup:ip:${ip}`, 10, 60_000)
  if (!ipLimit.allowed) {
    throw createError({
      statusCode: 429,
      statusMessage: 'rate_limited',
      data: { retryAfterSeconds: ipLimit.retryAfterSeconds }
    })
  }

  const body = bodySchema.parse(await readBody(event))
  const email = body.email.toLowerCase()

  const existing = await findUserByEmail(email)
  if (existing) {
    throw createError({
      statusCode: 409,
      statusMessage: 'email_already_registered'
    })
  }

  const passwordHash = await hashPassword(body.password)
  const created = await queryOne<{ id: string; email: string; created_at: string | Date }>(
    `insert into users (email, password_hash) values ($1, $2)
     returning id, email, created_at`,
    [email, passwordHash]
  )

  if (!created) {
    throw createError({
      statusCode: 500,
      statusMessage: 'signup_failed'
    })
  }

  const tokens = await createSession({ id: created.id, email: created.email })
  setAuthCookies(event, tokens)

  return {
    user: {
      id: created.id,
      email: created.email,
      createdAt: new Date(created.created_at).toISOString()
    },
    ...tokens
  }
})
