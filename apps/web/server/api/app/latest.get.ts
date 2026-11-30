import { getQuery } from 'h3'

/**
 * 客户端版本检查。
 *
 * 数据来源优先级：
 * 1. 运行时配置里的静态版本（NUXT_ANDROID_LATEST_*），用于不接蒲公英时也能发布版本公告
 * 2. 蒲公英 API（配置了 NUXT_PGYER_API_KEY / NUXT_PGYER_APP_KEY 时）
 *
 * API Key 只留在服务端：客户端会把它抓包拿走，所以不放进 App。
 * 蒲公英免费接口有频率限制，这里做 5 分钟内存缓存。
 */

export interface AppLatestRelease {
  platform: 'android'
  version: string
  buildNumber: number | null
  downloadUrl: string
  releaseNotes: string
  publishedAt: string | null
  source: 'pgyer' | 'config'
}

const CACHE_TTL_MS = 5 * 60 * 1000
const PGYER_VIEW_URL = 'https://www.pgyer.com/apiv2/app/view'

let cache: { value: AppLatestRelease | null; expiresAt: number } | null = null

function asString(value: unknown) {
  return typeof value === 'string' ? value.trim() : ''
}

function asNumber(value: unknown): number | null {
  if (typeof value === 'number' && Number.isFinite(value)) return value
  if (typeof value === 'string' && /^\d+$/.test(value.trim())) return Number(value)
  return null
}

function configRelease(): AppLatestRelease | null {
  const config = useRuntimeConfig()
  const version = asString(config.androidLatestVersion)
  if (!version) return null

  return {
    platform: 'android',
    version,
    buildNumber: asNumber(config.androidLatestBuild),
    downloadUrl: asString(config.androidDownloadUrl) || 'https://www.pgyer.com/peiliaozhentan',
    releaseNotes: asString(config.androidReleaseNotes),
    publishedAt: null,
    source: 'config'
  }
}

async function pgyerRelease(): Promise<AppLatestRelease | null> {
  const config = useRuntimeConfig()
  const apiKey = asString(config.pgyerApiKey)
  const appKey = asString(config.pgyerAppKey)
  if (!apiKey || !appKey) return null

  const url = `${PGYER_VIEW_URL}?_api_key=${encodeURIComponent(apiKey)}&appKey=${encodeURIComponent(appKey)}`

  try {
    const response = await $fetch<{ code: number; message?: string; data?: Record<string, unknown> }>(url, {
      timeout: 6000
    })

    if (response?.code !== 0 || !response.data) {
      console.warn('[app-latest] 蒲公英返回异常:', response?.code, response?.message)
      return null
    }

    const data = response.data
    const version = asString(data.buildVersion)
    if (!version) return null

    const shortcut = asString(data.buildShortcutUrl)

    return {
      platform: 'android',
      version,
      // buildBuildVersion 是蒲公英站内自增序号，和 APK 的 versionCode 不是一回事，
      // 拿它比较会产生误判，所以这里不返回构建号，只比较版本号。
      buildNumber: null,
      downloadUrl: shortcut ? `https://www.pgyer.com/${shortcut}` : 'https://www.pgyer.com/peiliaozhentan',
      releaseNotes: asString(data.buildUpdateDescription),
      publishedAt: asString(data.buildUpdated) || null,
      source: 'pgyer'
    }
  } catch (error) {
    console.warn('[app-latest] 蒲公英请求失败:', error instanceof Error ? error.message : error)
    return null
  }
}

export default defineEventHandler(async (event): Promise<{ release: AppLatestRelease | null }> => {
  const query = getQuery(event)
  const platform = asString(query.platform) || 'android'

  if (platform !== 'android') {
    // iOS 走 App Store，不存在侧载更新，客户端不需要检查。
    return { release: null }
  }

  const now = Date.now()
  if (cache && cache.expiresAt > now) {
    return { release: cache.value }
  }

  const pgyer = await pgyerRelease()
  const release = pgyer ?? configRelease()

  cache = { value: release, expiresAt: now + CACHE_TTL_MS }
  return { release }
})
