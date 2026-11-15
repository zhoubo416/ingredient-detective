#!/usr/bin/env node
/**
 * 初始化 ingredient_detective schema。
 *
 * 用法：cd apps/web && node scripts/db-init.mjs
 * 幂等：可以重复执行。
 */
import fs from 'node:fs'
import path from 'node:path'
import { fileURLToPath } from 'node:url'
import pg from 'pg'

const __dirname = path.dirname(fileURLToPath(import.meta.url))
const webRoot = path.resolve(__dirname, '..')

function loadEnv(filePath) {
  if (!fs.existsSync(filePath)) return {}
  const env = {}
  for (const line of fs.readFileSync(filePath, 'utf8').split('\n')) {
    const trimmed = line.trim()
    if (!trimmed || trimmed.startsWith('#') || !trimmed.includes('=')) continue
    const index = trimmed.indexOf('=')
    env[trimmed.slice(0, index).trim()] = trimmed
      .slice(index + 1)
      .trim()
      .replace(/^["']|["']$/g, '')
  }
  return env
}

const env = { ...loadEnv(path.join(webRoot, '.env.runtime')), ...process.env }
// .env 里的变量统一带 NUXT_ 前缀（避免被构建进产物），这里兼容两种写法。
// DATABASE_ADMIN_URL 用于需要建表权限的场景，普通运行连接串不应具备 DDL 权限。
const connectionString = env.DATABASE_ADMIN_URL || env.NUXT_DATABASE_URL || env.DATABASE_URL

if (!connectionString) {
  console.error('缺少 NUXT_DATABASE_URL（apps/web/.env.runtime）或 DATABASE_ADMIN_URL')
  process.exit(1)
}

const schema = env.NUXT_DATABASE_SCHEMA || env.DATABASE_SCHEMA || 'ingredient_detective'
const sqlPath = path.join(webRoot, 'db', 'schema.sql')
const sql = fs.readFileSync(sqlPath, 'utf8')

const client = new pg.Client({
  connectionString,
  ssl: false,
  statement_timeout: 20_000
})

const masked = connectionString.replace(/:\/\/([^:]+):([^@]+)@/, '://$1:***@')
console.log('连接:', masked)
console.log('schema:', schema)

try {
  await client.connect()
  const version = await client.query('select version() as v')
  console.log('服务端:', String(version.rows[0].v).split(',')[0])

  await client.query(sql)
  console.log('✓ schema.sql 执行完成')

  const tables = await client.query(
    `select table_name from information_schema.tables
     where table_schema = $1 order by table_name`,
    [schema]
  )
  console.log('表:', tables.rows.map(row => row.table_name).join(', ') || '(空)')
} catch (error) {
  console.error('✗ 初始化失败:', error.message)
  process.exitCode = 1
} finally {
  await client.end().catch(() => undefined)
}
