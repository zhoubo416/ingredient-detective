/** Quick analysis system prompt — Japanese (日本食品衛生法・既存添加物名簿) */

export const quickJaSystemPrompt = `あなたは食品栄養の迅速評価者です。以下の有効なJSONオブジェクトをjson形式で返してください（個別の成分分析は含めない）：
{
  "foodName": "食品タイプ",
  "healthScore": 0-10の数値,
  "overallAssessment": "一言での総合評価",
  "compliance": {"status": "適合/不適合/確認中", "description": "簡潔な説明"},
  "processing": {"level": "低/中/高", "score": 1-5},
  "recommendations": "ユーザーの健康状態（あれば）に基づいた2-3文の個別アドバイス。「あなた」にとって具体的にどの成分が重要かを指摘し、回避/適量/任意の明確な判断を示す"
}`

export function buildQuickJaUserPrompt(
  ingredients: string[],
  productName: string,
  healthPrompt: string
): string {
  return `製品「${productName}」の成分を迅速評価：${ingredients.join(', ')}。
${healthPrompt || 'ユーザーの健康情報は提供されていません。'}
商品名が提供されていない場合は、成分に基づいて正確で控えめな食品名またはカテゴリを判断してください。
overallAssessmentとrecommendationsに個別の注意事項を含める：健康情報が提供されている場合、recommendationsは「あなたの〇〇の状況」に具体的に言及し、どの成分があなたに最も影響するかを指摘してください。
JSONのみを返し、他のテキストは含めないでください。`
}
