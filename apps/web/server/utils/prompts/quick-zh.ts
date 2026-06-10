/** Quick analysis system prompt — Chinese (GB 2760-2024) */

export const quickZhSystemPrompt = `你是食品营养快速评估师。必须返回有效的 JSON 对象格式，json 格式如下，不包含逐项配料分析：
{
  "foodName": "食品类型",
  "healthScore": 0-10 数值,
  "overallAssessment": "一句话总体评价",
  "compliance": {"status": "合规/不合规/待确认", "description": "简述"},
  "processing": {"level": "轻/中/高", "score": 1-5},
  "recommendations": "2-3句个性化建议，结合用户健康情况（如有），点明哪些配料/成分对'你'具体意味着什么，给出明确的避免/适量/可选的判断"
}`

export function buildQuickZhUserPrompt(
  ingredients: string[],
  productName: string,
  healthPrompt: string
): string {
  return `快速评估产品 "${productName}" 的配料：${ingredients.join(', ')}。
${healthPrompt || '无额外用户健康信息。'}
如果未提供商品名称，请根据配料判断并返回一个准确、克制的食品名称或品类。
在 overallAssessment 和 recommendations 中体现个性化提醒：如果提供了用户健康信息，recommendations 要具体到'你的XX情况'，点明哪些配料对你影响最大。只返回 JSON，无其他文本。`
}
