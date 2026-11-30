import { getQuery } from 'h3'

/**
 * 客户端版本检查。
 *
 * 数据来源：
 * 1. 配置了 NUXT_PGYER_API_KEY / NUXT_PGYER_APP_KEY 时读蒲公英上的最新版本
 * 2. 否则回退到静态配置 NUXT_ANDROID_LATEST_*
 *
 * API Key 只留在服务端：客户端会把它抓包拿走，所以不放进 App。
 * 蒲公英接口有频率限制，这里做 5 分钟内存缓存。
 */

export interface AppLatestRelease {
  platform: 'android'
  version: string
  buildNumber: number | null
  /** 应用内直接下载 APK 的地址；拿不到直链时为 null，客户端退回到浏览器打开 downloadUrl */
  apkUrl: string | null
  fileSize: number | null
  downloadUrl: string
  releaseNotes: string
  publishedAt: string | null
  source: 'pgyer' | 'config'
}

const CACHE_TTL_MS = 5 * 60 * 1000
const PGYER_CHECK_URL = 'https://www.pgyer.com/apiv2/app/check'
const FALLBACK_DOWNLOAD_URL = 'https://www.pgyer.com/peiliaozhentan'

let cache: { value: AppLatestRelease | null; expiresAt: number } | null = null

function asString(value: unknown) {
  return typeof value === 'string' ? value.trim() : ''
}

function asNumber(value: unknown): number | null {
  if (typeof value === 'number' && Number.isFinite(value)) return value
  if (typeof value === 'string' && /^\d+$/.test(value.trim())) return Number(value)
  return null
}

function parseVersion(version: string): number[] {
  const core = version.split(/[-+]/)[0]?.trim() ?? ''
  if (!core) return []

  return core.split('.').map(part => {
    const digits = part.match(/^\d+/)?.[0]
    return digits ? Number(digits) : 0
  })
}

/** `remote` 比 `local` 新时返回 true。 */
export function isNewerVersion(remote: string, local: string) {
  const a = parseVersion(remote)
  const b = parseVersion(local)
  if (a.length === 0) return false

  const length = Math.max(a.length, b.length)
  for (let i = 0; i < length; i++) {
    const left = a[i] ?? 0
    const right = b[i] ?? 0
    if (left !== right) return left > right
  }
  return false
}

function normalizeDownloadUrl(raw: string) {
  if (!raw) return FALLBACK_DOWNLOAD_URL
  // 蒲公英这里返回的是完整地址，个别情况下只给短链，两种都兼容。
  return /^https?:\/\//i.test(raw) ? raw : `https://www.pgyer.com/${raw}`
}

function configRelease(): AppLatestRelease | null {
  const config = useRuntimeConfig()
  const version = asString(config.androidLatestVersion)
  if (!version) return null

  return {
    platform: 'android',
    version,
    buildNumber: asNumber(config.androidLatestBuild),
    apkUrl: null,
    fileSize: null,
    downloadUrl: asString(config.androidDownloadUrl) || FALLBACK_DOWNLOAD_URL,
    releaseNotes: asString(config.androidReleaseNotes),
    publishedAt: null,
    source: 'config'
  }
}

function pgyerConfigured() {
  const config = useRuntimeConfig()
  return Boolean(asString(config.pgyerApiKey) && asString(config.pgyerAppKey))
}

/**
 * 读取蒲公英上最新的构建。
 *
 * 注意：`app/check` 不管传入什么 buildVersion 都会返回最新构建，
 * 版本比较必须自己做，不能依赖它的 code。
 */
async function pgyerLatest(): Promise<AppLatestRelease | null> {
  const config = useRuntimeConfig()
  const apiKey = asString(config.pgyerApiKey)
  const appKey = asString(config.pgyerAppKey)

  const url =
    `${PGYER_CHECK_URL}?_api_key=${encodeURIComponent(apiKey)}` +
    `&appKey=${encodeURIComponent(appKey)}`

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
    // downloadURL 会 302 到签名的 OSS 地址，content-type 就是 APK，
    // 客户端可以直接下载后调起安装器，不用跳浏览器。
    const apkUrl = asString(data.downloadURL)

    return {
      platform: 'android',
      version,
      // buildBuildVersion 是蒲公英站内自增序号，和 APK 的 versionCode 不是一回事，
      // 拿它比较会产生误判，所以不返回构建号，只比较版本号。
      buildNumber: null,
      apkUrl: apkUrl || null,
      fileSize: asNumber(data.buildFileSize),
      downloadUrl: normalizeDownloadUrl(shortcut),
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
  const currentVersion = asString(query.currentVersion)

  if (platform !== 'android') {
    // iOS 走 App Store，不存在侧载更新，客户端不需要检查。
    return { release: null }
  }

  const now = Date.now()
  let latest: AppLatestRelease | null

  if (cache && cache.expiresAt > now) {
    latest = cache.value
  } else {
    latest = pgyerConfigured() ? await pgyerLatest() : configRelease()
    cache = { value: latest, expiresAt: now + CACHE_TTL_MS }
  }

  if (!latest) return { release: null }

  // 没带当前版本（老客户端）时直接返回最新版，由客户端自行比较。
  if (!currentVersion) return { release: latest }

  return { release: isNewerVersion(latest.version, currentVersion) ? latest : null }
})
