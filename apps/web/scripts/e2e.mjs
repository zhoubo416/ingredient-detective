#!/usr/bin/env node
/**
 * 端到端冒烟测试：注册 → 分析 → 缓存 → 配额 → 历史 → refresh 轮换 → 注销。
 *
 *   npm run e2e                          # 默认打 http://127.0.0.1:3100
 *   E2E_BASE=https://i9d8.top npm run e2e
 *
 * 会消耗一次真实模型调用；缓存已命中时不消耗配额。脚本自建临时账号并在末尾删除。
 */

const BASE = (process.env.E2E_BASE ?? 'http://127.0.0.1:3100').replace(/\/+$/, '')
const email = `e2e.${Date.now()}@example.com`
const password = 'test-password-123'
// 默认配料表会命中已有缓存，从而跳过真实模型调用。想验证完整链路时用
//   E2E_INGREDIENTS='...' npm run e2e
// 传入一组没跑过的配料。
const INGREDIENTS = process.env.E2E_INGREDIENTS?.trim()
  || '小麦粉，白砂糖，植物油，食用盐，碳酸氢钠，食用香精，柠檬黄，山梨酸钾'

let accessToken = ''
let failures = 0

function ok(label, value) {
  console.log(`  ✓ ${label}`, value === undefined ? '' : value)
}

function fail(label, extra) {
  failures += 1
  process.exitCode = 1
  console.log(`  ✗ ${label}`, extra ?? '')
}

function assertEqual(label, actual, expected) {
  actual === expected ? ok(label, actual) : fail(label, `${actual} 应为 ${expected}`)
}

async function json(path, options = {}) {
  const response = await fetch(`${BASE}${path}`, {
    headers: {
      'Content-Type': 'application/json',
      ...(accessToken ? { Authorization: `Bearer ${accessToken}` } : {}),
      ...(options.headers ?? {})
    },
    ...options,
    body: options.body ? JSON.stringify(options.body) : undefined
  })
  const text = await response.text()
  let data = null
  try {
    data = text ? JSON.parse(text) : null
  } catch {
    data = text
  }
  return { status: response.status, data, headers: response.headers }
}

/** 读取 SSE 直到连接结束，返回每个事件出现的次数和最后一份载荷。 */
async function readSse(response) {
  const counts = {}
  const last = {}
  let buffer = ''
  const decoder = new TextDecoder()

  for await (const chunk of response.body) {
    buffer += decoder.decode(chunk, { stream: true }).replaceAll('\r\n', '\n')
    let index
    while ((index = buffer.indexOf('\n\n')) >= 0) {
      const raw = buffer.slice(0, index)
      buffer = buffer.slice(index + 2)
      let event = null
      const dataLines = []
      for (const line of raw.split('\n')) {
        if (!line || line.startsWith(':')) continue
        const colon = line.indexOf(':')
        const field = colon === -1 ? line : line.slice(0, colon)
        let value = colon === -1 ? '' : line.slice(colon + 1)
        if (value.startsWith(' ')) value = value.slice(1)
        if (field === 'event') event = value
        else if (field === 'data') dataLines.push(value)
      }
      if (!event) continue
      counts[event] = (counts[event] ?? 0) + 1
      try {
        last[event] = dataLines.length ? JSON.parse(dataLines.join('\n')) : null
      } catch {
        last[event] = null
      }
    }
  }

  return { counts, last }
}

function analyze() {
  return fetch(`${BASE}/api/analysis/stream`, {
    method: 'POST',
    headers: {
      Authorization: `Bearer ${accessToken}`,
      'Content-Type': 'application/json',
      Accept: 'text/event-stream',
      'Accept-Language': 'zh-CN'
    },
    body: JSON.stringify({ productName: 'E2E 测试饼干', ingredientsText: INGREDIENTS })
  })
}

async function main() {
  console.log(`目标: ${BASE}`)

  console.log('\n=== 1. 注册 ===')
  const signup = await json('/api/auth/signup', { method: 'POST', body: { email, password } })
  if (signup.status !== 200) return fail('signup', `${signup.status} ${JSON.stringify(signup.data)}`)
  accessToken = signup.data.accessToken
  ok('注册成功', signup.data.user.id)

  console.log('\n=== 2. 重复注册应 409 ===')
  const dup = await json('/api/auth/signup', { method: 'POST', body: { email, password } })
  assertEqual('409 email_already_registered', dup.status, 409)

  console.log('\n=== 3. 错误密码应 401 ===')
  const badLogin = await json('/api/auth/login', { method: 'POST', body: { email, password: 'wrong-password' } })
  assertEqual('401 invalid_credentials', badLogin.status, 401)

  console.log('\n=== 4. 正确登录 ===')
  const login = await json('/api/auth/login', { method: 'POST', body: { email, password } })
  if (login.status !== 200) return fail('login', login.status)
  accessToken = login.data.accessToken
  const loginRefresh = login.data.refreshToken
  ok('登录成功')

  console.log('\n=== 5. /api/auth/me ===')
  const me = await json('/api/auth/me')
  assertEqual('me 返回注册邮箱', me.data?.email, email)

  console.log('\n=== 6. 无 token 应 401 ===')
  const saved = accessToken
  accessToken = ''
  const anon = await json('/api/usage')
  assertEqual('401 未登录', anon.status, 401)
  accessToken = saved

  console.log('\n=== 7. 分析前配额 ===')
  const usageBefore = await json('/api/usage')
  if (usageBefore.status !== 200) return fail('usage', usageBefore.status)
  const usedBefore = usageBefore.data.used
  ok('usage', JSON.stringify(usageBefore.data))

  console.log('\n=== 8. 流式分析（真实模型调用）===')
  const started = Date.now()
  const stream = await analyze()
  if (!stream.ok) return fail('stream http', stream.status)

  const { counts, last } = await readSse(stream)
  console.log('  事件:', JSON.stringify(counts), `${Date.now() - started}ms`)
  if (last.error) return fail('stream error event', JSON.stringify(last.error))
  if (!last.result?.result) return fail('没有 result 事件')

  const record = last.result
  const first = record.result
  ok('记录 ID', record.id)
  ok('食品名', first.foodName)
  ok('评分', `${first.healthScore} (${first.scoreVersion})`)
  ok('配料数', first.ingredients.length)
  ok('评分依据', JSON.stringify(first.scoreBreakdown))
  ok('合规状态', first.compliance.status)
  ok('加工度', first.processing.level)
  ok(
    '规则表命中',
    first.ingredients.filter(i => i.verified).map(i => `${i.ingredientName}→${i.riskLevel}`).join(', ') || '无'
  )
  assertEqual('事件以 done 结束', counts.done >= 1, true)

  const firstScore = first.healthScore
  const firstBreakdown = JSON.stringify(first.scoreBreakdown)
  const firstCached = last.meta?.cached === true
  ok('首次是否命中缓存', firstCached)
  if (firstCached) {
    console.log('  ⚠ 本次命中缓存，未验证真实模型调用；换一组配料（E2E_INGREDIENTS=...）可验证完整链路')
  }

  console.log('\n=== 9. 相同输入第二次（应命中缓存）===')
  const secondStart = Date.now()
  const second = await readSse(await analyze())
  console.log(`  耗时 ${Date.now() - secondStart}ms`)
  assertEqual('meta.cached = true', second.last.meta?.cached, true)
  assertEqual('缓存命中评分一致', second.last.result?.result?.healthScore, firstScore)
  assertEqual(
    '缓存命中评分依据一致',
    JSON.stringify(second.last.result?.result?.scoreBreakdown),
    firstBreakdown
  )

  console.log('\n=== 10. 配额只按真实分析计数 ===')
  const usageAfter = await json('/api/usage')
  const usedAfter = usageAfter.data.used
  ok('usage', JSON.stringify(usageAfter.data))
  // 首次分析可能命中上一轮遗留的缓存，所以断言增量而不是绝对值。
  const expectedDelta = firstCached ? 0 : 1
  assertEqual(`realDelta = ${expectedDelta}（缓存不计费）`, usedAfter - usedBefore, expectedDelta)

  console.log('\n=== 11. 历史记录 ===')
  const history = await json('/api/history?limit=10')
  if (history.status !== 200) return fail('history', history.status)
  ok('历史条数', history.data.items.length)
  const historyItem = history.data.items[0]
  ok('首条食品名', historyItem.foodName)
  ok('首条配料数', historyItem.result.ingredients.length)

  console.log('\n=== 12. 详情接口 ===')
  const detail = await json(`/api/analysis/${record.id}`)
  assertEqual('详情读取成功', detail.status, 200)

  console.log('\n=== 13. refresh 轮换 ===')
  const refresh = await json('/api/auth/refresh', { method: 'POST', body: { refreshToken: loginRefresh } })
  if (refresh.status !== 200) return fail('refresh', `${refresh.status} ${JSON.stringify(refresh.data)}`)
  ok('refresh 成功')
  const reuse = await json('/api/auth/refresh', { method: 'POST', body: { refreshToken: loginRefresh } })
  assertEqual('旧 refresh token 已失效', reuse.status, 401)
  accessToken = refresh.data.accessToken

  console.log('\n=== 14. 删除记录 ===')
  const del = await json(`/api/history/${historyItem.id}`, { method: 'DELETE' })
  assertEqual('删除成功', del.status, 200)
  const historyAfter = await json('/api/history?limit=10')
  assertEqual('记录数减少 1', historyAfter.data.items.length, history.data.items.length - 1)

  console.log('\n=== 15. 注销账号 ===')
  const delUser = await json('/api/user', { method: 'DELETE' })
  assertEqual('账号已删除', delUser.status, 200)
  const meAfter = await json('/api/auth/me')
  assertEqual('token 对应账号已不存在', meAfter.status, 401)

  console.log('\n=== 16. 注销后无法再登录 ===')
  const loginAfter = await json('/api/auth/login', { method: 'POST', body: { email, password } })
  assertEqual('401 invalid_credentials', loginAfter.status, 401)

  console.log(failures === 0 ? '\n全部通过 ✅' : `\n${failures} 项失败 ❌`)
}

main().catch((error) => {
  console.error('E2E 失败:', error)
  process.exitCode = 1
})
