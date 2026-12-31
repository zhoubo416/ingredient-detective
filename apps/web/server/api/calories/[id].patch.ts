import { createError, getRouterParam, readBody } from 'h3'
import { z } from 'zod'
import { requireApiUser } from '~/server/utils/auth'
import { mealTimestamp, mealType } from '~/server/utils/calories'
import { queryOne } from '~/server/utils/db'

const input = z.object({
  mealType: mealType.optional(),
  capturedAt: mealTimestamp.optional(),
  included: z.boolean().optional(),
  portions: z.array(z.number().finite().positive().max(10000).nullable())
    .min(1).max(24).refine(values => values.some(value => value !== null))
})

export default defineEventHandler(async event => {
  const user = await requireApiUser(event)
  const id = z.string().uuid().safeParse(getRouterParam(event, 'id'))
  const body = input.safeParse(await readBody(event))
  if (!id.success || !body.success) throw createError({ statusCode: 400, statusMessage: 'invalid_portions' })

  const { portions } = body.data
  const saved = await queryOne(
    `update calorie_results set portions = $3::jsonb, included = coalesce($5::boolean, included),
         meal_type = coalesce($6::text, meal_type),
         captured_at = coalesce($7::timestamptz, captured_at)
     where id = $1 and user_id = $2 and deleted_at is null
       and jsonb_array_length(result->'items') = $4 returning id`,
    [id.data, user.id, JSON.stringify(portions), portions.length, body.data.included ?? null, body.data.mealType ?? null, body.data.capturedAt ?? null]
  )
  if (!saved) throw createError({ statusCode: 404, statusMessage: 'meal_not_found' })
  return { success: true }
})
