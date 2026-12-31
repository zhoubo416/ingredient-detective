// The same canonical tag is used for prompt selection and the analysis cache.
// Never interpolate a caller-supplied header into an AI instruction.
export const analysisLanguages = {
  'zh-CN': 'Simplified Chinese',
  'zh-Hant': 'Traditional Chinese',
  en: 'English',
  ja: 'Japanese',
  ko: 'Korean',
  ar: 'Arabic',
  de: 'German',
  'es-ES': 'European Spanish',
  'es-MX': 'Mexican Spanish',
  'fr-FR': 'French (France)',
  'fr-CA': 'Canadian French',
  hi: 'Hindi',
  id: 'Indonesian',
  it: 'Italian',
  ms: 'Malay',
  nl: 'Dutch',
  pl: 'Polish',
  'pt-BR': 'Brazilian Portuguese',
  'pt-PT': 'European Portuguese',
  ru: 'Russian',
  th: 'Thai',
  tr: 'Turkish',
  vi: 'Vietnamese'
} as const

type AnalysisLanguage = keyof typeof analysisLanguages

export function parseAcceptLanguage(header: string): AnalysisLanguage {
  const preferences = header.split(',').map(entry => {
    const [tag, ...options] = entry.trim().replaceAll('_', '-').split(';')
    const q = options.map(v => v.trim()).find(v => v.startsWith('q='))
    return { tag: tag!.trim().toLowerCase(), weight: q ? Number(q.slice(2)) : 1 }
  }).filter(p => p.weight > 0 && p.weight <= 1).sort((a, b) => b.weight - a.weight)

  for (const { tag } of preferences) {
    if (!/^[a-z]{2}(?:-[a-z0-9]{2,8})*$/.test(tag)) continue
    const [base, ...parts] = tag.split('-')
    switch (base) {
      case 'zh':
        return parts.includes('hant') || (!parts.includes('hans') &&
          parts.some(p => ['tw', 'hk', 'mo'].includes(p))) ? 'zh-Hant' : 'zh-CN'
      case 'es': return parts.includes('mx') ? 'es-MX' : 'es-ES'
      case 'fr': return parts.includes('ca') ? 'fr-CA' : 'fr-FR'
      case 'pt': return parts.includes('pt') ? 'pt-PT' : 'pt-BR'
      default:
        if (base && Object.hasOwn(analysisLanguages, base)) return base as AnalysisLanguage
    }
  }
  return 'zh-CN'
}
