const fs = require('node:fs')
const path = require('node:path')

/**
 * 读取 .env.runtime，把其中的 NUXT_* 变量注入 worker 进程。
 *
 * 为什么不叫 .env：Nuxt 在**构建时**会自动加载 .env，Nitro 会把这些 NUXT_*
 * 值直接内嵌进 .output。构建产物一旦外传，数据库密码和 API Key 就泄露了。
 * 所以运行时配置单独放 .env.runtime（Nuxt 不会自动加载），构建时读不到，
 * 启动时再由这里注入。开发用 `npm run dev`（scripts/run-with-env.mjs）
 * 加载的是同一个文件，两者语义一致。
 */
const ENV_FILE = '.env.runtime'

function loadDotenv() {
  const file = path.join(__dirname, ENV_FILE)
  if (!fs.existsSync(file)) return {}
  const env = {}
  for (const line of fs.readFileSync(file, 'utf8').split('\n')) {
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

const dotenv = loadDotenv()
const runtimeEnv = Object.fromEntries(
  Object.entries(dotenv).filter(([key]) => key.startsWith('NUXT_'))
)

for (const required of ['NUXT_DATABASE_URL', 'NUXT_AUTH_JWT_SECRET']) {
  if (!runtimeEnv[required]) {
    console.warn(`[pm2] ${ENV_FILE} 缺少 ${required}，启动后接口会返回 503`)
  }
}

module.exports = {
  apps: [
    {
      name: 'ingredient-detective-web',
      exec_mode: 'cluster',
      instances: 'max',
      script: './.output/server/index.mjs',
      env: {
        NODE_ENV: 'production',
        PORT: 3000,
        HOST: '0.0.0.0',
        ...runtimeEnv
      },
      error_file: './logs/error.log',
      out_file: './logs/out.log',
      log_file: './logs/combined.log',
      time: true,
      max_memory_restart: '1G',
      restart_delay: 4000,
      max_restarts: 10,
      min_uptime: '10s',
      autorestart: true,
      watch: false,
      ignore_watch: ['node_modules', 'logs', '.output'],
      merge_logs: true
    }
  ]
}
