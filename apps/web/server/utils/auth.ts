import { createHash, randomBytes } from 'node:crypto'
import type { H3Event } from 'h3'
import { createError, deleteCookie, getCookie, getHeader, setCookie } from 'h3'
import { SignJWT, jwtVerify, errors as joseErrors } from 'jose'
import { useRuntimeConfig } from '#imports'
import { query, queryOne } from '~/server/utils/db'

const ACCESS_TOKEN_TTL_SECONDS = 2 * 60 * 60
const REFRESH_TOKEN_TTL_DAYS = 60

const JWT_ISSUER = 'ingredient-detective'
const JWT_AUDIENCE = 'ingredient-detective-app'

const ACCESS_COOKIE = 'id_at'
const REFRESH_COOKIE = 'id_rt'

export interface AuthenticatedUser {
  id: string
  email: string | null
}

interface UserRow {
  id: string
  email: string
  password_hash: string
  metadata: Record<string, unknown> | null
  created_at: string | Date
}

export interface AuthTokens {
  accessToken: string
  refreshToken: string
  expiresIn: number
}

function getJwtSecret() {
  const secret = String(useRuntimeConfig().authJwtSecret || '').trim()
  if (!secret) {
    throw createError({
      statusCode: 500,
      statusMessage: 'AUTH_JWT_SECRET is not configured.'
    })
  }
  return new TextEncoder().encode(secret)
}

export async function signAccessToken(user: AuthenticatedUser) {
  return new SignJWT({ email: user.email })
    .setProtectedHeader({ alg: 'HS256', typ: 'JWT' })
    .setSubject(user.id)
    .setIssuer(JWT_ISSUER)
    .setAudience(JWT_AUDIENCE)
    .setIssuedAt()
    .setExpirationTime(`${ACCESS_TOKEN_TTL_SECONDS}s`)
    .sign(getJwtSecret())
}

export type AccessTokenResult =
  | { ok: true; user: AuthenticatedUser }
  | { ok: false; reason: 'expired' | 'invalid' }

export async function verifyAccessToken(token: string): Promise<AccessTokenResult> {
  try {
    const { payload } = await jwtVerify(token, getJwtSecret(), {
      issuer: JWT_ISSUER,
      audience: JWT_AUDIENCE
    })

    const id = typeof payload.sub === 'string' ? payload.sub : ''
    if (!id) {
      return { ok: false, reason: 'invalid' }
    }

    return {
      ok: true,
      user: {
        id,
        email: typeof payload.email === 'string' ? payload.email : null
      }
    }
  } catch (error) {
    if (error instanceof joseErrors.JWTExpired) {
      return { ok: false, reason: 'expired' }
    }
    return { ok: false, reason: 'invalid' }
  }
}

function hashRefreshToken(raw: string) {
  return createHash('sha256').update(raw).digest('hex')
}

export async function issueRefreshToken(userId: string) {
  const raw = randomBytes(32).toString('base64url')
  const expiresAt = new Date(Date.now() + REFRESH_TOKEN_TTL_DAYS * 86_400_000)

  await query(
    `insert into refresh_tokens (token_hash, user_id, expires_at) values ($1, $2, $3)`,
    [hashRefreshToken(raw), userId, expiresAt.toISOString()]
  )

  return { raw, expiresAt }
}

export async function revokeRefreshToken(raw: string) {
  await query(
    `update refresh_tokens set revoked_at = now()
     where token_hash = $1 and revoked_at is null`,
    [hashRefreshToken(raw)]
  )
}

export async function revokeAllRefreshTokens(userId: string) {
  await query(
    `update refresh_tokens set revoked_at = now()
     where user_id = $1 and revoked_at is null`,
    [userId]
  )
}

export interface RefreshResult {
  user: AuthenticatedUser
  tokens: AuthTokens
}

export async function rotateRefreshToken(raw: string): Promise<RefreshResult | null> {
  const tokenHash = hashRefreshToken(raw)

  const row = await queryOne<{
    user_id: string
    expires_at: string | Date
    revoked_at: string | Date | null
  }>(
    `select user_id, expires_at, revoked_at from refresh_tokens where token_hash = $1`,
    [tokenHash]
  )

  if (!row || row.revoked_at) {
    return null
  }

  if (new Date(row.expires_at).getTime() <= Date.now()) {
    return null
  }

  const user = await queryOne<{ id: string; email: string }>(
    `select id, email from users where id = $1`,
    [row.user_id]
  )
  if (!user) {
    return null
  }

  await revokeRefreshToken(raw)

  const authenticatedUser: AuthenticatedUser = { id: user.id, email: user.email }
  const tokens = await createSession(authenticatedUser)

  return { user: authenticatedUser, tokens }
}

export async function createSession(user: AuthenticatedUser): Promise<AuthTokens> {
  const accessToken = await signAccessToken(user)
  const { raw } = await issueRefreshToken(user.id)

  return {
    accessToken,
    refreshToken: raw,
    expiresIn: ACCESS_TOKEN_TTL_SECONDS
  }
}

function isSecureRequest(event: H3Event) {
  const proto = getHeader(event, 'x-forwarded-proto')
  if (proto) {
    return proto.split(',')[0]!.trim() === 'https'
  }
  return process.env.NODE_ENV === 'production'
}

export function setAuthCookies(event: H3Event, tokens: AuthTokens) {
  const secure = isSecureRequest(event)

  setCookie(event, ACCESS_COOKIE, tokens.accessToken, {
    httpOnly: true,
    sameSite: 'lax',
    secure,
    path: '/',
    maxAge: tokens.expiresIn
  })

  setCookie(event, REFRESH_COOKIE, tokens.refreshToken, {
    httpOnly: true,
    sameSite: 'lax',
    secure,
    path: '/api/auth',
    maxAge: REFRESH_TOKEN_TTL_DAYS * 86_400
  })
}

export function clearAuthCookies(event: H3Event) {
  deleteCookie(event, ACCESS_COOKIE, { path: '/' })
  deleteCookie(event, REFRESH_COOKIE, { path: '/api/auth' })
}

export function getBearerToken(event: H3Event) {
  const header = getHeader(event, 'authorization')
  if (!header?.startsWith('Bearer ')) {
    return null
  }
  const token = header.slice('Bearer '.length).trim()
  return token || null
}

export function getRefreshTokenFromCookie(event: H3Event) {
  return getCookie(event, REFRESH_COOKIE) || null
}

/**
 * 校验请求身份：先看 Bearer（移动端），再看 httpOnly cookie（Web）。
 * 全程本地验签，不产生任何外部网络调用。
 */
export async function requireApiUser(event: H3Event): Promise<AuthenticatedUser> {
  const bearer = getBearerToken(event)
  const cookieToken = bearer ? null : getCookie(event, ACCESS_COOKIE)
  const token = bearer || cookieToken

  if (!token) {
    throw createError({
      statusCode: 401,
      statusMessage: 'Authentication required.'
    })
  }

  const result = await verifyAccessToken(token)
  if (!result.ok) {
    throw createError({
      statusCode: 401,
      statusMessage: result.reason === 'expired' ? 'token_expired' : 'invalid_session'
    })
  }

  // 验签只证明 token 由本服务签发，不证明账号还在：注销账号后旧 access token
  // 仍会在有效期内通过验签。这里补一次主键查询，让注销立即生效。
  const existing = await queryOne<{ id: string }>(
    `select id from users where id = $1`,
    [result.user.id]
  )
  if (!existing) {
    throw createError({
      statusCode: 401,
      statusMessage: 'invalid_session'
    })
  }

  return result.user
}

export async function findUserByEmail(email: string) {
  return queryOne<{ id: string; email: string }>(
    `select id, email from users where lower(email) = lower($1)`,
    [email]
  )
}

export async function findUserWithPassword(email: string) {
  return queryOne<UserRow>(
    `select id, email, password_hash, metadata, created_at
     from users where lower(email) = lower($1)`,
    [email]
  )
}

export async function findUserById(id: string) {
  return queryOne<{ id: string; email: string; created_at: string | Date }>(
    `select id, email, created_at from users where id = $1`,
    [id]
  )
}
