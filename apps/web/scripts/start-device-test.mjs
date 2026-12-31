// Run from apps/web after npm run build. Only use the isolated local test DB.
import { randomBytes } from 'node:crypto'
import { readFileSync } from 'node:fs'
import { parseEnv } from 'node:util'
import { isIPv4 } from 'node:net'

const host = process.argv[2]
if (!isIPv4(host) || !/^(192\.168\.|10\.|172\.(1[6-9]|2\d|3[01])\.|127\.)/.test(host)) {
  throw new Error('Specify the Mac LAN IPv4 address')
}
const env = parseEnv(readFileSync('.env.runtime', 'utf8'))
for (const key of ['NUXT_ALIYUN_ACCESS_KEY_ID', 'NUXT_ALIYUN_ACCESS_KEY_SECRET', 'NUXT_DASHSCOPE_API_KEY']) {
  if (!env[key]?.trim()) throw new Error('Missing ' + key)
}
for (const key of ['NUXT_ALIYUN_ACCESS_KEY_ID', 'NUXT_ALIYUN_ACCESS_KEY_SECRET',
  'NUXT_ALIYUN_OCR_ENDPOINT', 'NUXT_ALIYUN_REGION_ID', 'NUXT_DASHSCOPE_API_KEY', 'NUXT_DEEPSEEK_API_KEY']) {
  if (env[key]) process.env[key] = env[key]
}
Object.assign(process.env, {
  NUXT_DATABASE_URL: 'postgresql://postgres@127.0.0.1:55438/postgres',
  NUXT_AUTH_JWT_SECRET: randomBytes(48).toString('hex'),
  HOST: host, PORT: '3100'
})
await import('../.output/server/index.mjs')
