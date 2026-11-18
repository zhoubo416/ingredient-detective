# 部署指南

服务器：`121.41.190.143`（`i9d8.top`），PM2 托管，进程名 `ingredient-detective-web`。
数据库：同机 PostgreSQL，走 `127.0.0.1` 回环，schema `ingredient_detective`。

## Node 版本

| 用途 | 要求 |
| --- | --- |
| `npm ci` / `npm run build` / 跑产物 | **Node ≥ 20.19**（Nuxt 4 与 Nitro 的硬性要求） |
| `npm test`（vitest 5） | **Node ≥ 22.12** |
| `npm run dev`（本地） | ≥ 20.19（环境变量由 `scripts/run-with-env.mjs` 加载，不依赖 `--env-file`） |

服务器是 Node 20 时够用——部署只需要 `build` 和跑产物，不需要跑测试；测试在 CI 的
Node 22 上跑，另有 `build-node20` 任务专门验证产物能在 20.19 下启动。

先确认版本：

```bash
node -v    # 需要 v20.19.0 或更高
```

## 首次部署

### 1. 上传代码并构建

```bash
cd /path/to/apps/web
npm ci
npm run build
```

构建产物在 `.output/`。服务器只跑 `.output/server/index.mjs`，不需要 `npm run dev`。

### 2. 配置 `.env.runtime`

**不要叫 `.env`。** Nuxt 构建时会自动加载 `.env`，并把其中的 `NUXT_*` 值内嵌进 `.output`，
构建产物一旦外传就等于泄露数据库密码。`.env.runtime` 只会在开发和 PM2 启动时被读取：

```bash
cat > .env.runtime << 'EOF'
# 数据库：服务器上必须走回环，不要用公网 IP
NUXT_DATABASE_URL=postgresql://<user>:<password>@127.0.0.1:5432/postgres
NUXT_DATABASE_SCHEMA=ingredient_detective
# 每个 PM2 worker 各开一个连接池，总连接数 = 该值 × 实例数，需小于 Postgres max_connections
NUXT_DATABASE_POOL_SIZE=10

# 认证密钥，必须是 64 位十六进制：openssl rand -hex 32
NUXT_AUTH_JWT_SECRET=

# 模型与 OCR
# provider: deepseek 或 qwen；模型名与 provider 不匹配时自动回退到默认模型
NUXT_LLM_PROVIDER=
NUXT_LLM_MODEL=
NUXT_DASHSCOPE_API_KEY=
NUXT_DEEPSEEK_API_KEY=
NUXT_ALIYUN_ACCESS_KEY_ID=
NUXT_ALIYUN_ACCESS_KEY_SECRET=

# 成本护栏
NUXT_DAILY_ANALYSIS_QUOTA=15
NUXT_GLOBAL_DAILY_ANALYSIS_CAP=3000
NUXT_ANALYSIS_RATE_LIMIT_PER_MINUTE=6
NUXT_QUOTA_TIMEZONE_OFFSET_MINUTES=480
EOF
chmod 600 .env.runtime
```

所有键都必须带 `NUXT_` 前缀，Nitro 用它覆盖 `runtimeConfig` 的默认值。
不要再配置任何 `SUPABASE_*` 变量，代码已完全不依赖 Supabase。

### 3. 初始化数据库

```bash
node scripts/db-init.mjs
```

幂等，可重复执行。需要建表权限，所以这一步必须用能建表的连接串
（可用 `DATABASE_ADMIN_URL=... node scripts/db-init.mjs` 临时覆盖）。

### 4. 启动

```bash
npm install -g pm2
pm2 start ecosystem.config.cjs
pm2 status
pm2 logs ingredient-detective-web
pm2 startup && pm2 save
```

## 更新部署

```bash
cd /path/to/apps/web
git pull            # 或重新上传代码
npm ci
npm run build
node scripts/db-init.mjs     # schema 有变化时
pm2 reload ingredient-detective-web   # 零停机
```

`pm2 reload` 会逐个重启 worker，SSE 长连接会被切断，客户端需要重试。

## 部署后验证

```bash
# 本机（默认打 127.0.0.1:3100）
npm run e2e

# 线上
E2E_BASE=https://i9d8.top npm run e2e
```

脚本会建一个临时账号，跑完注册→分析→缓存→配额→历史→refresh→注销，并自动删除。
默认配料表可能命中缓存从而跳过模型调用，日志里会提示；要验证完整模型链路，
用一组没跑过的配料：`E2E_INGREDIENTS='...' npm run e2e`。

## PM2 配置说明

见 `ecosystem.config.cjs`：

| 参数 | 说明 |
| --- | --- |
| `exec_mode: cluster` | 集群模式，多个 worker |
| `instances: max` | 用满 CPU 核心 |
| `PORT` / `HOST` | `3000` / `0.0.0.0` |
| `max_memory_restart` | 超过 1G 自动重启 |
| `merge_logs` | 多 worker 日志合并 |

注意三点：

- **构建产物不含密钥**。因为 `.env.runtime` 不会被 Nuxt 自动加载，`npm run build`
  读不到任何密钥，`.output` 里只有空默认值；密钥在 PM2 启动时由
  `ecosystem.config.cjs` 从 `.env.runtime` 注入。所以 `.output` 可以放心打包传输。
  反过来说，**不要把密钥写进 `.env`**，那会被打进产物。
- **限流是进程内的**。`server/utils/rate-limit.ts` 每个 worker 各算一份，多实例下实际阈值是
  `NUXT_ANALYSIS_RATE_LIMIT_PER_MINUTE × 实例数`。它只是防连点的第一道闸，日配额和全局上限都在
  数据库里聚合，是准确的硬上限。
- **连接池要算总数**。`instances: 'max'` × `NUXT_DATABASE_POOL_SIZE` 必须小于 Postgres 的
  `max_connections`（默认 100）。4 核机器用默认值是 40 个连接，安全。

## 日志

```bash
pm2 logs ingredient-detective-web --lines 200    # 实时
pm2 logs ingredient-detective-web --err          # 只看错误
tail -f logs/error.log logs/out.log
```

## 故障排查

| 现象 | 排查 |
| --- | --- |
| 启动即退出 | `pm2 logs ingredient-detective-web --err`，多半是 `NUXT_DATABASE_URL` 或 `NUXT_AUTH_JWT_SECRET` 缺失 |
| 接口返回 `database_unavailable` | Postgres 是否在跑；`psql -h 127.0.0.1 -U <user>` 能否连上 |
| 全部接口 401 | `NUXT_AUTH_JWT_SECRET` 变了，旧 token 失效属于预期，重新登录即可 |
| 分析很慢 | 模型侧；检查 `logs/out.log` 里的 stage 时间戳 |
| 端口占用 | `lsof -i :3000` |
| 连接数打满 | 调小 `DATABASE_POOL_SIZE`，或减少 `instances` |
