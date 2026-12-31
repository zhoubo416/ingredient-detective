import { z } from 'zod'
import { createError, readMultipartFormData } from 'h3'
import { useRuntimeConfig } from '#imports'
import { getAnalysisAccess, runGuestTrial } from '~/server/utils/guest-trial'
import { requireProAccess } from '~/server/utils/subscription'
import { checkRateLimit } from '~/server/utils/rate-limit'
import { assertImageBuffer, assertUploadSize, sniffImageType } from '~/server/utils/request-guard'
import { healthProfileSchema, resolveRequestLang } from '~/server/utils/analysis-input'
import { buildUserHealthContextPrompt } from '~/server/utils/analysis'
import { assertWithinQuota } from '~/server/utils/quota'
import { query } from '~/server/utils/db'
import { buildMealPrompts, mealTimestamp, mealType, parseMeal } from '~/server/utils/calories'

export default defineEventHandler(async event => {
  const { userId, guestKey } = await getAnalysisAccess(event)
  if (userId !== null) await requireProAccess(userId)
  const config = useRuntimeConfig()
  if (!checkRateLimit(`analysis:${userId ?? guestKey}`, Number(config.analysisRateLimitPerMinute) || 6).allowed)
    throw createError({ statusCode: 429, statusMessage: 'rate_limited' })
  assertUploadSize(event)
  const parts = await readMultipartFormData(event)
  const image = parts?.find(p => p.name === 'image')?.data
  if (!image) throw createError({ statusCode: 400, statusMessage: 'empty_image' })
  assertImageBuffer(image)
  const mime = sniffImageType(image)
  if (!mime) throw createError({ statusCode: 415, statusMessage: 'unsupported_image_type' })
  const metadata = z.object({
    mealType: mealType.optional(),
    capturedAt: mealTimestamp.optional()
  }).safeParse({
    mealType: parts?.find(p => p.name === 'mealType')?.data.toString(),
    capturedAt: parts?.find(p => p.name === 'capturedAt')?.data.toString()
  })
  if (!metadata.success) throw createError({ statusCode: 400, statusMessage: 'invalid_meal_metadata' })
  const raw = parts?.find(p => p.name === 'userHealthProfile')?.data.toString()
  let profile = ''
  if (userId !== null && raw) {
    try {
      profile = buildUserHealthContextPrompt(healthProfileSchema.parse(JSON.parse(raw)))
    } catch {
      throw createError({ statusCode: 400, statusMessage: 'invalid_profile' })
    }
  }
  if (!config.dashscopeApiKey) throw createError({ statusCode: 503, statusMessage: 'vision_unavailable' })
  const prompts = buildMealPrompts(resolveRequestLang(event), profile)
  const estimate = () => estimateMeal(image, mime, prompts, Boolean(profile))
  if (userId === null) {
    const result = await runGuestTrial(guestKey, async () => {
      const meal = await estimate()
      if (event.node.res.destroyed) throw createError({ statusCode: 499, statusMessage: 'client_aborted' })
      return meal
    })
    return { id: null, result, quota: null }
  }

  await assertWithinQuota(userId)
  const result = await estimate()
  const quota = await assertWithinQuota(userId)
  const [row] = await query(
    'insert into calorie_results (user_id, result, meal_type, captured_at) values ($1, $2::jsonb, $3, $4) returning id',
    [userId, JSON.stringify(result), metadata.data.mealType ?? null, metadata.data.capturedAt ?? null]
  )
  return { id: row!.id, result, quota: { ...quota, used: quota.used + 1, remaining: quota.remaining - 1 } }
})

async function estimateMeal(
  image: Buffer, mime: string, prompts: ReturnType<typeof buildMealPrompts>, personalized: boolean
) {
  const config = useRuntimeConfig()
  let content: string
  try {
    const response = await fetch('https://dashscope.aliyuncs.com/compatible-mode/v1/chat/completions', {
      method: 'POST', signal: AbortSignal.timeout(60000),
      headers: { Authorization: `Bearer ${config.dashscopeApiKey}`, 'Content-Type': 'application/json' },
      body: JSON.stringify({
        model: config.calorieModel, temperature: 0.1, enable_thinking: false,
        max_tokens: 2500, response_format: { type: 'json_object' },
        messages: [
          { role: 'system', content: prompts.system },
          { role: 'user', content: [
            { type: 'image_url', image_url: { url: `data:${mime};base64,${image.toString('base64')}` } },
            { type: 'text', text: prompts.user }
          ] }
        ]
      })
    })
    if (!response.ok) {
      console.warn('[calories] vision HTTP', response.status)
      throw new Error()
    }
    content = (await response.json()).choices[0].message.content
  } catch {
    throw createError({ statusCode: 502, statusMessage: 'vision_unavailable' })
  }
  return parseMeal(content, personalized)
}
