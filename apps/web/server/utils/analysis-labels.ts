import { type analysisLanguages, parseAcceptLanguage } from './analysis-locale'

function labels(
  ingredients: string, purpose: string, risk: string, advice: string,
  summary: string, warnings: string, unknownFood: string,
  high: string, caution: string, safe: string, normal: string
) {
  return {
    ingredients, function: purpose, risk, advice, summary, warnings, unknownFood,
    riskLabels: { high: `🔴${high}`, caution: `🟡${caution}`, safe: `🟢${safe}`, normal: `🟢${normal}` }
  }
}

const es = labels('Análisis de ingredientes', 'Función', 'Riesgo', 'Consejo', 'Recomendaciones', 'Advertencias', 'Comida desconocida', 'Alto riesgo', 'Atención', 'Seguro', 'Normal')
const fr = labels('Analyse des ingrédients', 'Rôle', 'Risque', 'Conseil', 'Recommandations', 'Avertissements', 'Aliments inconnus', 'Risque élevé', 'Prudence', 'Sans danger', 'Normal')
const pt = labels('Análise dos ingredientes', 'Função', 'Risco', 'Orientação', 'Recomendações', 'Avisos', 'Alimentos desconhecidos', 'Alto risco', 'Atenção', 'Seguro', 'Normal')

const translations: Record<keyof typeof analysisLanguages, ReturnType<typeof labels>> = {
  'es-ES': es,
  'es-MX': es,
  'fr-FR': fr,
  'fr-CA': fr,
  'pt-BR': pt,
  'pt-PT': pt,
  'de': labels('Zutatenanalyse', 'Funktion', 'Risiko', 'Hinweis', 'Empfehlungen', 'Warnhinweise', 'Unbekanntes Lebensmittel', 'Hohes Risiko', 'Vorsicht', 'Unbedenklich', 'Normal'),
  'it': labels('Analisi degli ingredienti', 'Funzione', 'Rischio', 'Consiglio', 'Raccomandazioni', 'Avvertenze', 'Cibo sconosciuto', 'Alto rischio', 'Attenzione', 'Sicuro', 'Normale'),
  'ru': labels('Анализ состава', 'Назначение', 'Риск', 'Совет', 'Рекомендации', 'Предупреждения', 'Неизвестная еда', 'Высокий риск', 'Осторожно', 'Безопасно', 'Обычно'),
  'ar': labels('تحليل المكونات', 'الوظيفة', 'المخاطر', 'نصيحة', 'التوصيات', 'التحذيرات', 'غذاء غير معروف', 'خطر مرتفع', 'تنبيه', 'آمن', 'عادي'),
  'hi': labels('सामग्री विश्लेषण', 'कार्य', 'जोखिम', 'सलाह', 'सुझाव', 'चेतावनियाँ', 'अज्ञात भोजन', 'उच्च जोखिम', 'सावधानी', 'सुरक्षित', 'सामान्य'),
  'vi': labels('Phân tích thành phần', 'Công dụng', 'Rủi ro', 'Lời khuyên', 'Khuyến nghị', 'Cảnh báo', 'Thức ăn không xác định', 'Rủi ro cao', 'Lưu ý', 'An toàn', 'Bình thường'),
  'th': labels('การวิเคราะห์ส่วนผสม', 'หน้าที่', 'ความเสี่ยง', 'คำแนะนำ', 'ข้อเสนอแนะ', 'คำเตือน', 'ไม่รู้จักอาหาร', 'ความเสี่ยงสูง', 'ควรระวัง', 'ปลอดภัย', 'ปกติ'),
  'id': labels('Analisis bahan', 'Fungsi', 'Risiko', 'Saran', 'Rekomendasi', 'Peringatan', 'Makanan tidak diketahui', 'Risiko tinggi', 'Perhatian', 'Aman', 'Normal'),
  'ms': labels('Analisis ramuan', 'Fungsi', 'Risiko', 'Nasihat', 'Cadangan', 'Amaran', 'Makanan tidak diketahui', 'Risiko tinggi', 'Perhatian', 'Selamat', 'Biasa'),
  'tr': labels('İçerik analizi', 'İşlev', 'Risk', 'Öneri', 'Tavsiyeler', 'Uyarılar', 'Bilinmeyen yiyecekler', 'Yüksek risk', 'Dikkat', 'Güvenli', 'Normal'),
  'nl': labels('Ingrediëntenanalyse', 'Functie', 'Risico', 'Advies', 'Aanbevelingen', 'Waarschuwingen', 'Onbekend voedsel', 'Hoog risico', 'Let op', 'Veilig', 'Normaal'),
  'pl': labels('Analiza składników', 'Funkcja', 'Ryzyko', 'Porada', 'Zalecenia', 'Ostrzeżenia', 'Nieznana żywność', 'Wysokie ryzyko', 'Uwaga', 'Bezpieczne', 'Zwykłe'),
  'ko': labels('원재료 분석', '역할', '위험', '제안', '종합 제안', '주의사항', '알 수 없는 식품', '고위험', '주의', '안전', '일반'),
  'zh-CN': labels('配料分析', '作用', '风险', '建议', '综合建议', '注意事项', '未知食品', '高风险', '需注意', '安全', '常规'),
  'zh-Hant': labels('配料分析', '作用', '風險', '建議', '綜合建議', '注意事項', '未知食品', '高風險', '需注意', '安全', '常規'),
  'en': labels('Ingredient Analysis', 'Purpose', 'Risk', 'Advice', 'Recommendations', 'Warnings', 'Unknown food', 'High risk', 'Caution', 'Safe', 'Normal'),
  'ja': labels('原材料分析', '役割', 'リスク', '提案', '総合的な提案', '注意事項', '不明な食品', '高リスク', '注意', '安全', '通常')
}

export function analysisLabels(lang: string) {
  return translations[parseAcceptLanguage(lang)]
}
