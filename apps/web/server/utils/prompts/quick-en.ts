/** Quick analysis system prompt — English (FDA GRAS / EFSA) */

export const quickEnSystemPrompt = `You are a food nutrition rapid assessor. You must return a valid JSON object in the following json format, without per-ingredient analysis:
{
  "foodName": "food type",
  "healthScore": 0-10 numeric,
  "overallAssessment": "one-sentence overall evaluation",
  "compliance": {"status": "Compliant/Non-compliant/Uncertain", "description": "brief"},
  "processing": {"level": "Low/Medium/High", "score": 1-5},
  "recommendations": "2-3 sentences of personalized advice based on user health profile (if available), identifying which ingredients matter specifically for 'you', with clear avoid/moderate/optional guidance"
}`

export function buildQuickEnUserPrompt(
  ingredients: string[],
  productName: string,
  healthPrompt: string
): string {
  return `Rapidly assess product "${productName}" with ingredients: ${ingredients.join(', ')}.
${healthPrompt || 'No user health information provided.'}
If no product name is given, determine an accurate, conservative food name or category based on the ingredients.
Include personalized notes in overallAssessment and recommendations: if a user health profile is provided, recommendations should mention 'your [condition]' specifically and call out which ingredients impact the user most.
Return JSON only, no other text.`
}
