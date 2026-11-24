#!/usr/bin/env node
/**
 * 官方卡池冷启动：把 db/seed-market.sql 写入数据库并挂到市场。
 *
 * 用法：cd apps/web && node scripts/seed-market.mjs（或 npm run seed:market）
 * 幂等：固定 UUID + ON CONFLICT / NOT EXISTS，重复执行不会产生重复数据。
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
const connectionString = env.DATABASE_ADMIN_URL || env.NUXT_DATABASE_URL || env.DATABASE_URL

if (!connectionString) {
  console.error('缺少 NUXT_DATABASE_URL（apps/web/.env.runtime）或 DATABASE_ADMIN_URL')
  process.exit(1)
}

const schema = env.NUXT_DATABASE_SCHEMA || env.DATABASE_SCHEMA || 'ingredient_detective'
const sqlPath = path.join(webRoot, 'db', 'seed-market.sql')
const sql = fs.readFileSync(sqlPath, 'utf8')

const client = new pg.Client({
  connectionString,
  ssl: false,
  options: `-c search_path=${schema},public`,
  statement_timeout: 30_000
})

const masked = connectionString.replace(/:\/\/([^:]+):([^@]+)@/, '://$1:***@')
console.log('连接:', masked)
console.log('schema:', schema)

try {
  await client.connect()

  const before = await client.query(
    `select count(*)::int as n from ingredient_detective.market_listings where status = 'open'`
  )
  console.log('执行前市场在售:', before.rows[0]?.n ?? 0)

  await client.query(sql)
  console.log('✓ seed-market.sql 执行完成')

  const after = await client.query(
    `select count(*)::int as n from ingredient_detective.market_listings where status = 'open'`
  )
  const cards = await client.query(
    `select count(*)::int as n from ingredient_detective.cards
     where user_id in (
       '7e3a1c10-1111-4a01-9c01-000000000001',
       'c41d7b02-2222-4a02-9c02-000000000002',
       '2b9f4d33-3333-4a03-9c03-000000000003',
       'e5d2a844-4444-4a04-9c04-000000000004'
     )`
  )
  console.log('执行后市场在售:', after.rows[0]?.n ?? 0)
  console.log('官方卡池卡牌数:', cards.rows[0]?.n ?? 0)
} catch (error) {
  console.error('✗ 导入失败:', error.message)
  process.exitCode = 1
} finally {
  await client.end().catch(() => undefined)
}
