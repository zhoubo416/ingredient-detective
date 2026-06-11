/**
 * Initial language detection on first visit.
 * Only sets the locale if no saved cookie exists.
 * After that, language only changes on explicit user action via the dropdown.
 */
export default defineNuxtPlugin((nuxtApp) => {
  if (process.server) return

  const i18n = nuxtApp.$i18n as {
    locale: Ref<string>
    setLocale: (l: string) => Promise<void>
  }
  const COOKIE_KEY = 'i18n_redirected'

  if (document.cookie.includes(COOKIE_KEY)) return

  // First visit — detect from browser
  const raw = navigator.language?.split('-') ?? ['zh']
  const browserLang = raw[0] ?? 'zh'
  const supported: Record<string, string> = {
    zh: 'zh-CN', en: 'en', ja: 'ja', ko: 'ko',
  }
  const target = supported[browserLang]
  if (target && i18n.locale.value !== target) {
    i18n.setLocale(target)
  }
})
