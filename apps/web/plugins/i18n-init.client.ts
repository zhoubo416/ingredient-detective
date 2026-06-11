/**
 * Initial language detection on first visit.
 * Only sets the locale if no saved cookie exists.
 * After that, language only changes on explicit user action via the dropdown.
 */
export default defineNuxtPlugin(async () => {
  const { locale, setLocale } = useI18n()
  const COOKIE_KEY = 'i18n_redirected'

  const hasCookie = document.cookie.includes(COOKIE_KEY)
  if (hasCookie) return

  // First visit — detect from browser
  const raw = navigator.language?.split('-') ?? ['zh']
  const browserLang = raw[0] ?? 'zh'
  const supported: Record<string, string> = {
    zh: 'zh-CN', en: 'en', ja: 'ja', ko: 'ko',
  }
  const target = supported[browserLang]
  if (target && locale.value !== target) {
    await setLocale(target as 'zh-CN' | 'en' | 'ja' | 'ko')
  }
})
