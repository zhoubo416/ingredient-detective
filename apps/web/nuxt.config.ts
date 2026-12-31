export default defineNuxtConfig({
  compatibilityDate: '2026-03-29',
  devtools: { enabled: true },
  css: ['~/assets/css/main.css'],
  modules: ['@nuxt/ui', '@nuxtjs/i18n'],
  ui: {
    fonts: false
  },
  app: {
    head: {
      title: '配料侦探 - AI智能分析食品成分安全与营养价值',
      titleTemplate: '%s | 配料侦探',
      htmlAttrs: {
        lang: 'zh-CN'
      },
      meta: [
        { charset: 'utf-8' },
        { name: 'viewport', content: 'width=device-width, initial-scale=1' },
        { name: 'description', content: '配料侦探 - AI智能分析食品成分安全与营养价值。通过拍照识别配料表，快速获得专业的健康评分和个性化建议。关注食品安全，守护全家健康。' },
        { name: 'keywords', content: '食品成分分析,配料表,营养成分,食品安全,AI识别,健康评分,添加剂,食品分析工具,配料识别,健康饮食,食品添加剂查询' },
        { name: 'author', content: '配料侦探' },
        { name: 'theme-color', content: '#10b981' },
        { name: 'robots', content: 'index, follow' },
        { property: 'og:type', content: 'website' },
        { property: 'og:site_name', content: '配料侦探' },
        { property: 'og:title', content: '配料侦探 - AI智能分析食品成分安全与营养价值' },
        { property: 'og:description', content: '拍照识别食品包装成分，AI智能分析营养价值和食品安全，获取个性化健康建议。' },
        { property: 'og:locale', content: 'zh_CN' },
        { name: 'twitter:card', content: 'summary_large_image' },
        { name: 'twitter:title', content: '配料侦探 - AI智能分析食品成分安全与营养价值' },
        { name: 'twitter:description', content: '拍照识别食品包装成分，AI智能分析营养价值和食品安全，获取个性化健康建议。' }
      ],
      link: [
        { rel: 'icon', type: 'image/png', sizes: '32x32', href: '/favicon-32x32.png' },
        { rel: 'icon', type: 'image/png', sizes: '16x16', href: '/favicon-16x16.png' },
        { rel: 'apple-touch-icon', sizes: '180x180', href: '/apple-touch-icon.png' },
        { rel: 'manifest', href: '/site.webmanifest' },
        { rel: 'canonical', href: 'https://ingredient-detective.com' }
      ]
    }
  },
  // 服务端密钥一律不在这里读 process.env：构建时读到的值会被内嵌进 .output。
  // 运行时由 .env.runtime 以 NUXT_* 前缀注入，Nitro 自动覆盖这里的默认值。
  runtimeConfig: {
    llmProvider: '',
    llmModel: '',
    calorieModel: 'qwen3-vl-plus',
    dashscopeApiKey: '',
    deepseekApiKey: '',
    aliyunAccessKeyId: '',
    aliyunAccessKeySecret: '',
    aliyunOcrEndpoint: 'https://ocr-api.cn-hangzhou.aliyuncs.com',
    aliyunRegionId: 'cn-hangzhou',
    databaseUrl: '',
    databaseSchema: 'ingredient_detective',
    databasePoolSize: '10',
    authJwtSecret: '',
    dailyAnalysisQuota: '3',
    globalDailyAnalysisCap: '3000',
    analysisRateLimitPerMinute: '6',
    quotaTimezoneOffsetMinutes: '480',
    // 客户端版本检查：配了蒲公英就能实时读取最新版本；没配则用下面的静态版本兜底。
    pgyerApiKey: '',
    pgyerAppKey: '',
    androidLatestVersion: '3.0.3',
    androidLatestBuild: '8',
    androidDownloadUrl: 'https://www.pgyer.com/peiliaozhentan',
    androidReleaseNotes: '侦探对决玩法上线：分析结果可铸成卡牌，挂到市场接受挑战。',
    // public 会被打进前端，只能放公开值；需要构建时注入才能出现在客户端。
    public: {
      appName: '配料侦探',
      marketingSiteUrl: process.env.NUXT_PUBLIC_MARKETING_SITE_URL ?? 'http://localhost:3000',
      googleAnalyticsId: process.env.NUXT_PUBLIC_GOOGLE_ANALYTICS_ID ?? '',
      baiduTrackingId: process.env.NUXT_PUBLIC_BAIDU_TRACKING_ID ?? ''
    }
  },
  i18n: {
    strategy: 'no_prefix',
    defaultLocale: 'zh-CN',
    locales: [
      { code: 'zh-CN', name: '中文', iso: 'zh-CN', file: 'zh-CN.json' },
      { code: 'en',    name: 'English', iso: 'en', file: 'en.json' },
      { code: 'ja',    name: '日本語', iso: 'ja', file: 'ja.json' },
      { code: 'ko',    name: '한국어', iso: 'ko', file: 'ko.json' },
    ],
    detectBrowserLanguage: false,
    vueI18n: './i18n/i18n.config.ts',
  }
})
