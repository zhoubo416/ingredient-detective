#!/usr/bin/env node
/**
 * 用 .env.runtime 里的变量启动一个 Node 脚本。
 *
 * 为什么不直接用 `node --env-file`：`--env-file` 要 Node 20.6+，
 * `--env-file-if-exists` 要 Node 22.9+，而线上可能还是 Node 20。
 * 这里自己读文件，Node 20 也能跑。
 *
 * 用法：
 *   node scripts/run-with-env.mjs ./.output/server/index.mjs
 *   node scripts/run-with-env.mjs ./node_modules/nuxt/bin/nuxt.mjs dev --port 3100
 *
 * 与 `--env-file` 语义一致：已存在的环境变量优先，文件只补空缺。
 */
import { spawn } from 'node:child_process'
import fs from 'node:fs'
import path from 'node:path'
import { fileURLToPath } from 'node:url'

const webRoot = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..')
const envFile = path.join(webRoot, '.env.runtime')

function parseEnv(text) {
  const env = {}
  for (const line of text.split('\n')) {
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

const [target, ...args] = process.argv.slice(2)
if (!target) {
  console.error('用法: node scripts/run-with-env.mjs <script> [args...]')
  process.exit(1)
}

const merged = { ...process.env }

if (fs.existsSync(envFile)) {
  for (const [key, value] of Object.entries(parseEnv(fs.readFileSync(envFile, 'utf8')))) {
    if (merged[key] === undefined) merged[key] = value
  }
} else {
  console.warn(`[run-with-env] 未找到 ${path.relative(process.cwd(), envFile)}，使用当前环境变量`)
}

for (const required of ['NUXT_DATABASE_URL', 'NUXT_AUTH_JWT_SECRET']) {
  if (!merged[required]) {
    console.warn(`[run-with-env] 缺少 ${required}，相关接口会返回 503`)
  }
}

const child = spawn(process.execPath, [target, ...args], {
  stdio: 'inherit',
  env: merged,
  cwd: process.cwd()
})

child.on('exit', (code, signal) => {
  if (signal) process.kill(process.pid, signal)
  else process.exit(code ?? 0)
})

for (const signal of ['SIGINT', 'SIGTERM']) {
  process.on(signal, () => child.kill(signal))
}
