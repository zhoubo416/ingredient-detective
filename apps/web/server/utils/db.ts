import pg from 'pg'
import { createError } from 'h3'
import { useRuntimeConfig } from '#imports'

const { Pool } = pg

export const DEFAULT_SCHEMA = 'ingredient_detective'
const STATEMENT_TIMEOUT_MS = 8_000

let pool: pg.Pool | null = null

function readConfig() {
  const config = useRuntimeConfig()
  const connectionString = String(config.databaseUrl || '').trim()
  const schema = String(config.databaseSchema || DEFAULT_SCHEMA).trim() || DEFAULT_SCHEMA

  if (!connectionString) {
    throw createError({
      statusCode: 500,
      statusMessage: 'DATABASE_URL is not configured.'
    })
  }

  if (!/^[a-z_][a-z0-9_]*$/i.test(schema)) {
    throw createError({
      statusCode: 500,
      statusMessage: 'DATABASE_SCHEMA is invalid.'
    })
  }

  return { connectionString, schema }
}

export function getSchema() {
  return readConfig().schema
}

export function getPool() {
  if (pool) {
    return pool
  }

  const { connectionString, schema } = readConfig()

  pool = new Pool({
    connectionString,
    max: Number(useRuntimeConfig().databasePoolSize) || 10,
    idleTimeoutMillis: 30_000,
    connectionTimeoutMillis: 8_000,
    // statement_timeout 防止慢查询拖垮整个请求；search_path 让 SQL 可以省略 schema 前缀
    options: `-c search_path=${schema},public -c statement_timeout=${STATEMENT_TIMEOUT_MS}`
  })

  pool.on('error', error => {
    console.error('[pg-pool-error]', error.message)
  })

  return pool
}

export async function query<T extends pg.QueryResultRow = pg.QueryResultRow>(
  sql: string,
  params: unknown[] = []
): Promise<T[]> {
  try {
    const result = await getPool().query<T>(sql, params)
    return result.rows
  } catch (error) {
    throw toDatabaseError(error)
  }
}

export async function queryOne<T extends pg.QueryResultRow = pg.QueryResultRow>(
  sql: string,
  params: unknown[] = []
): Promise<T | null> {
  const rows = await query<T>(sql, params)
  return rows[0] ?? null
}

export async function withTransaction<T>(
  action: (client: pg.PoolClient) => Promise<T>
): Promise<T> {
  const client = await getPool().connect()
  try {
    await client.query('begin')
    const result = await action(client)
    await client.query('commit')
    return result
  } catch (error) {
    await client.query('rollback').catch(() => undefined)
    throw toDatabaseError(error)
  } finally {
    client.release()
  }
}

/** 把底层网络/超时/连接错误转换成 503，避免把内部细节泄露给客户端。 */
export function toDatabaseError(error: unknown) {
  if (error && typeof error === 'object' && 'statusCode' in error) {
    return error
  }

  const candidate = error as { message?: string; code?: string } | null
  const message = candidate?.message ?? ''
  const code = candidate?.code ?? ''

  const isConnectionIssue =
    code === 'ECONNREFUSED' ||
    code === 'ETIMEDOUT' ||
    code === 'ENOTFOUND' ||
    code === '57P01' ||
    code === '57014' || // statement_timeout
    /timeout|terminated|connection|connect/i.test(message)

  console.error('[db-error]', code || '-', message)

  if (isConnectionIssue) {
    return createError({
      statusCode: 503,
      statusMessage: 'database_unavailable'
    })
  }

  return createError({
    statusCode: 500,
    statusMessage: 'database_error'
  })
}

/** 测试用：关闭连接池。 */
export async function closePool() {
  if (pool) {
    await pool.end()
    pool = null
  }
}
