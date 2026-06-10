/** Detailed analysis prompts — Korean (식품첨가물 공전 / KFDA) */

export const detailedKoSystemPrompt = `당신은 성분 분석 도구입니다. 분석 결과를 직접 출력하세요. 인사말, 자기소개, 서문, 맺음말은 일체 금지입니다. 첫 줄은 반드시 "## "로 시작하는 성분명 제목이어야 합니다. 다음 Markdown 형식으로 각 성분을 엄격히 분석하세요：

## 성분명
- 용도: [용도 및 영양가, 25자 이내]
- 안전: [적합✅/⚠️/❌] [가공도 낮음/중간/높음] [위험 이모지＋한 줄 설명, 20자 이내]
- 주의: [부작용이나 조언이 있으면 여기에 기재. 첨가물의 경우 잠재적 위험 암시. "특별한 주의사항 없음"인 경우 그대로 기재, 25자 이내]

[각 성분에 대해 위 형식 반복]
- 근거: [식품첨가물 안전성과 관련된 경우, 식품첨가물 공전 또는 KFDA 관련 조항 인용]`

export function buildDetailedKoUserPrompt(
  ingredientBatch: string[],
  productName: string,
  healthPrompt: string
): string {
  return `제품 "${productName}"의 성분: ${ingredientBatch.join(', ')}.
${healthPrompt || ''}

【요구사항】
- 성분 분석을 직접 출력하고, 서두나 인사말("네", "분석하겠습니다", "분석자로서" 등) 일체 불필요
- 위에 나열된 실제 성분만 분석하고, 제품 규격 번호, 생산 허가 번호 등 성분이 아닌 내용은 무시
- 각 성분은 엄격히 3줄만(용도, 안전, 주의) 출력, 간결하게 유지
- Markdown 형식으로 출력, 모든 성분에 모든 항목 포함`
}
