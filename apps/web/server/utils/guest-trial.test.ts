import { beforeEach, describe, expect, it, vi } from 'vitest'
import type { H3Event } from 'h3'
import { getAnalysisAccess, checkGuestTrial, runGuestTrial } from './guest-trial'
import { resetRateLimitStore } from './rate-limit'

const { requireApiUser, queryOne, assertGlobalCapacity } = vi.hoisted(() => ({
  requireApiUser: vi.fn(), queryOne: vi.fn(), assertGlobalCapacity: vi.fn()
}))
vi.mock('~/server/utils/auth', () => ({ requireApiUser }))
vi.mock('~/server/utils/db', () => ({ queryOne }))
vi.mock('~/server/utils/quota', () => ({ assertGlobalCapacity }))

function event(authorization?: string) {
  return {
    context: { clientAddress: '127.0.0.1' },
    node: { req: { headers: { authorization } } }
  } as unknown as H3Event
}

beforeEach(() => {
  vi.resetAllMocks()
  resetRateLimitStore()
})

describe('guest credentials', () => {
  it('requires normal authentication without an explicit valid guest token', async () => {
    requireApiUser.mockRejectedValue({ statusCode: 401 })
    for (const header of [undefined, 'Guest fake', 'Bearer expired']) {
      await expect(getAnalysisAccess(event(header))).rejects.toMatchObject({ statusCode: 401 })
    }
    requireApiUser.mockResolvedValue({ id: 'account' })
    expect(await getAnalysisAccess(event('Bearer valid'))).toEqual({ userId: 'account', guestKey: null })
  })

  it('uses a stable digest and limits changing installation IDs from one IP', async () => {
    const token = 'a'.repeat(64)
    const access = await getAnalysisAccess(event(`Guest ${token}`))
    expect(access.userId).toBeNull()
    expect(access.guestKey).toMatch(/^[0-9a-f]{64}$/)
    expect(access.guestKey).not.toBe(token)
    expect(await getAnalysisAccess(event(`Guest ${token}`))).toEqual(access)
    for (let i = 0; i < 10; i++) await getAnalysisAccess(event(`Guest ${String(i).repeat(64)}`))
    await expect(getAnalysisAccess(event(`Guest ${token}`))).rejects.toMatchObject({ statusCode: 429 })
    expect(requireApiUser).not.toHaveBeenCalled()
  })
})

describe('one guest analysis per installation', () => {
  it('checks OCR eligibility without spending a trial', async () => {
    queryOne.mockResolvedValueOnce(null).mockResolvedValueOnce({ completed_at: new Date() })
    await checkGuestTrial('key')
    await expect(checkGuestTrial('key')).rejects.toMatchObject({ statusMessage: 'guest_trial_used' })
    expect(queryOne.mock.calls.every(([sql]) => sql.startsWith('select'))).toBe(true)
  })

  it('returns the result only after completing the matching reservation', async () => {
    queryOne.mockResolvedValue({ request_id: 'request' })
    const result = await runGuestTrial('key', async () => 'meal')
    expect(result).toBe('meal')
    expect(assertGlobalCapacity).toHaveBeenCalledOnce()
    expect(queryOne).toHaveBeenCalledTimes(2)
    const params = queryOne.mock.calls[0]![1]
    expect(params).toEqual(['key', expect.any(String)])
    expect(queryOne).toHaveBeenLastCalledWith(expect.stringContaining('update guest_trials'), params)
  })

  it('releases failed work and does not expose a result after a lost reservation', async () => {
    queryOne.mockResolvedValueOnce({}).mockResolvedValueOnce(null)
    await expect(runGuestTrial('key', async () => { throw new Error('no_food') })).rejects.toThrow('no_food')
    expect(queryOne).toHaveBeenLastCalledWith(expect.stringContaining('delete from guest_trials'), queryOne.mock.calls[0]![1])
    queryOne.mockResolvedValueOnce({}).mockResolvedValueOnce(null).mockResolvedValueOnce(null)
    await expect(runGuestTrial('key', async () => 'late')).rejects.toMatchObject({ statusMessage: 'guest_trial_expired' })
  })

  it('blocks concurrent or completed requests before model invocation', async () => {
    const model = vi.fn()
    for (const completed of [null, new Date()]) {
      queryOne.mockResolvedValueOnce(null).mockResolvedValueOnce({ completed_at: completed })
      await expect(runGuestTrial('key', model)).rejects.toMatchObject({
        statusMessage: completed ? 'guest_trial_used' : 'rate_limited'
      })
    }
    expect(model).not.toHaveBeenCalled()
  })
})
