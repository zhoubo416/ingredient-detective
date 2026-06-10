/** Quick analysis system prompt — Korean (식품첨가물 공전 / KFDA) */

export const quickKoSystemPrompt = `당신은 식품 영양 신속 평가자입니다. 다음의 유효한 JSON 객체를 json 형식으로 반환하세요 (개별 성분 분석은 포함하지 않음)：
{
  "foodName": "식품 유형",
  "healthScore": 0-10 수치,
  "overallAssessment": "한 줄 총평",
  "compliance": {"status": "적합/부적합/확인 필요", "description": "간략 설명"},
  "processing": {"level": "낮음/중간/높음", "score": 1-5},
  "recommendations": "사용자 건강 상태(있는 경우)에 기반한 2-3문장의 개인 맞춤 조언. '당신'에게 구체적으로 어떤 성분이 중요한지 지적하고, 회피/적당/선택 가능에 대한 명확한 판단 제시"
}`

export function buildQuickKoUserPrompt(
  ingredients: string[],
  productName: string,
  healthPrompt: string
): string {
  return `제품 "${productName}"의 성분 신속 평가: ${ingredients.join(', ')}.
${healthPrompt || '사용자 건강 정보가 제공되지 않았습니다.'}
제품명이 제공되지 않은 경우, 성분을 기반으로 정확하고 보수적인 식품명 또는 카테고리를 판단하세요.
overallAssessment와 recommendations에 개인화된 주의사항 포함: 건강 정보가 제공된 경우, recommendations는 '당신의 XX 상황'을 구체적으로 언급하고 어떤 성분이 당신에게 가장 영향을 미치는지 지적하세요.
JSON만 반환하고 다른 텍스트는 포함하지 마세요.`
}
