import type { H3Event } from 'h3'
import { createError, getHeader } from 'h3'

export const MAX_UPLOAD_BYTES = 8 * 1024 * 1024

const ALLOWED_IMAGE_TYPES = new Set([
  'image/jpeg',
  'image/jpg',
  'image/png',
  'image/webp',
  'image/heic',
  'image/heif',
  'image/avif'
])

/**
 * 客户端可能声明成通用类型（例如 Flutter 的 `package:http` 在不指定
 * contentType 时固定发 `application/octet-stream`）。这种情况下按文件头判断，
 * 而不是直接把用户挡在门外。
 */
const GENERIC_TYPES = new Set(['', 'application/octet-stream', 'binary/octet-stream'])

/** 读取 body 前先按 content-length 拦截超大请求。 */
export function assertUploadSize(event: H3Event) {
  const raw = getHeader(event, 'content-length')
  if (!raw) {
    return
  }

  const size = Number(raw)
  if (Number.isFinite(size) && size > MAX_UPLOAD_BYTES) {
    throw createError({
      statusCode: 413,
      statusMessage: 'payload_too_large'
    })
  }
}

/** 按文件头嗅探图片类型；不是已知图片时返回 null。 */
export function sniffImageType(buffer: Uint8Array): string | null {
  const bytes = buffer

  if (bytes.length >= 3 && bytes[0] === 0xff && bytes[1] === 0xd8 && bytes[2] === 0xff) {
    return 'image/jpeg'
  }

  if (
    bytes.length >= 8 &&
    bytes[0] === 0x89 &&
    bytes[1] === 0x50 &&
    bytes[2] === 0x4e &&
    bytes[3] === 0x47 &&
    bytes[4] === 0x0d &&
    bytes[5] === 0x0a &&
    bytes[6] === 0x1a &&
    bytes[7] === 0x0a
  ) {
    return 'image/png'
  }

  // RIFF....WEBP
  if (
    bytes.length >= 12 &&
    bytes[0] === 0x52 &&
    bytes[1] === 0x49 &&
    bytes[2] === 0x46 &&
    bytes[3] === 0x46 &&
    bytes[8] === 0x57 &&
    bytes[9] === 0x45 &&
    bytes[10] === 0x42 &&
    bytes[11] === 0x50
  ) {
    return 'image/webp'
  }

  // ISO BMFF：第 4~7 字节是 'ftyp'，随后 4 字节是品牌
  if (
    bytes.length >= 12 &&
    bytes[4] === 0x66 &&
    bytes[5] === 0x74 &&
    bytes[6] === 0x79 &&
    bytes[7] === 0x70
  ) {
    const brand = String.fromCharCode(bytes[8]!, bytes[9]!, bytes[10]!, bytes[11]!).toLowerCase()
    if (['heic', 'heix', 'heim', 'heis'].includes(brand)) return 'image/heic'
    if (['heif', 'mif1', 'msf1'].includes(brand)) return 'image/heif'
    if (brand === 'avif' || brand === 'avis') return 'image/avif'
  }

  return null
}

/**
 * 校验图片 MIME。
 *
 * - 没有声明类型：放行，交给调用方按文件头判断
 * - 声明了通用类型：按文件头确认是图片才放行
 * - 声明了明确类型：必须在白名单里
 */
export function assertImageType(type: string | null | undefined, buffer?: Uint8Array) {
  const normalized = (type ?? '').split(';')[0]!.trim().toLowerCase()

  if (normalized === '') {
    return
  }

  if (GENERIC_TYPES.has(normalized)) {
    if (!buffer || buffer.byteLength === 0) {
      return
    }
    if (sniffImageType(buffer)) {
      return
    }
    throw createError({
      statusCode: 415,
      statusMessage: 'unsupported_image_type'
    })
  }

  if (!normalized.startsWith('image/')) {
    throw createError({
      statusCode: 415,
      statusMessage: 'unsupported_image_type'
    })
  }
  if (!ALLOWED_IMAGE_TYPES.has(normalized)) {
    throw createError({
      statusCode: 415,
      statusMessage: 'unsupported_image_type'
    })
  }
}

/** 解析后的 buffer 兜底校验，防止 chunked 请求绕过 content-length。 */
export function assertImageBuffer(buffer: Uint8Array) {
  if (buffer.byteLength === 0) {
    throw createError({
      statusCode: 400,
      statusMessage: 'empty_image'
    })
  }
  if (buffer.byteLength > MAX_UPLOAD_BYTES) {
    throw createError({
      statusCode: 413,
      statusMessage: 'payload_too_large'
    })
  }
}
