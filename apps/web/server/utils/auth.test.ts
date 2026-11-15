import { describe, expect, it } from 'vitest'
import { hashPassword, verifyPassword } from './password'
import { buildAnalysisCacheKey } from './cache-key'

describe('password hashing', () => {
  it('verifies the correct password', async () => {
    const hash = await hashPassword('correct horse battery staple')
    expect(hash.startsWith('scrypt$')).toBe(true)
    expect(await verifyPassword('correct horse battery staple', hash)).toBe(true)
  })

  it('rejects a wrong password', async () => {
    const hash = await hashPassword('secret-123')
    expect(await verifyPassword('secret-124', hash)).toBe(false)
  })

  it('produces a different hash each time (random salt)', async () => {
    const a = await hashPassword('same-password')
    const b = await hashPassword('same-password')
    expect(a).not.toBe(b)
    expect(await verifyPassword('same-password', a)).toBe(true)
    expect(await verifyPassword('same-password', b)).toBe(true)
  })

  it('rejects malformed stored hashes', async () => {
    expect(await verifyPassword('x', '')).toBe(false)
    expect(await verifyPassword('x', 'bcrypt$abc')).toBe(false)
    expect(await verifyPassword('x', 'scrypt$1$2$3')).toBe(false)
  })
})

describe('analysis cache key', () => {
  it('is stable for the same input', () => {
    const a = buildAnalysisCacheKey(['小麦粉', '白砂糖'], 'zh-CN')
    const b = buildAnalysisCacheKey([' 小麦粉 ', '白砂糖'], 'zh-CN')
    expect(a).toBe(b)
    expect(a).toHaveLength(64)
  })

  it('differs by language', () => {
    expect(buildAnalysisCacheKey(['sugar'], 'en')).not.toBe(
      buildAnalysisCacheKey(['sugar'], 'ja')
    )
  })

  it('differs when ingredient order changes', () => {
    expect(buildAnalysisCacheKey(['a', 'b'], 'zh-CN')).not.toBe(
      buildAnalysisCacheKey(['b', 'a'], 'zh-CN')
    )
  })
})
