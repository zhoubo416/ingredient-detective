import { describe, expect, it } from 'vitest'
import { assertImageType, sniffImageType } from './request-guard'

const JPEG = new Uint8Array([0xff, 0xd8, 0xff, 0xe0, 0x00, 0x10, 0x4a, 0x46, 0x49, 0x46, 0x00, 0x01])
const PNG = new Uint8Array([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a, 0x00, 0x00, 0x00, 0x0d])

function webp(): Uint8Array {
  const bytes = new Uint8Array(16)
  bytes.set([0x52, 0x49, 0x46, 0x46], 0) // RIFF
  bytes.set([0x57, 0x45, 0x42, 0x50], 8) // WEBP
  return bytes
}

function ftyp(brand: string): Uint8Array {
  const bytes = new Uint8Array(16)
  bytes.set([0x66, 0x74, 0x79, 0x70], 4) // ftyp
  bytes.set([...brand].map(char => char.charCodeAt(0)), 8)
  return bytes
}

describe('sniffImageType', () => {
  it('识别 JPEG', () => {
    expect(sniffImageType(JPEG)).toBe('image/jpeg')
  })

  it('识别 PNG', () => {
    expect(sniffImageType(PNG)).toBe('image/png')
  })

  it('识别 WEBP', () => {
    expect(sniffImageType(webp())).toBe('image/webp')
  })

  it('识别 HEIC 与 HEIF 品牌', () => {
    expect(sniffImageType(ftyp('heic'))).toBe('image/heic')
    expect(sniffImageType(ftyp('mif1'))).toBe('image/heif')
    expect(sniffImageType(ftyp('avif'))).toBe('image/avif')
  })

  it('非图片返回 null', () => {
    expect(sniffImageType(new TextEncoder().encode('{"not":"an image"}'))).toBeNull()
    expect(sniffImageType(new Uint8Array(0))).toBeNull()
  })
})

describe('assertImageType', () => {
  it('允许常见图片类型', () => {
    expect(() => assertImageType('image/jpeg')).not.toThrow()
    expect(() => assertImageType('image/png')).not.toThrow()
    expect(() => assertImageType('image/heic')).not.toThrow()
    expect(() => assertImageType('image/jpeg; charset=binary')).not.toThrow()
  })

  it('拒绝非图片类型', () => {
    expect(() => assertImageType('application/pdf')).toThrowError(/unsupported_image_type/)
    expect(() => assertImageType('text/plain')).toThrowError(/unsupported_image_type/)
  })

  it('拒绝白名单外的图片类型', () => {
    expect(() => assertImageType('image/tiff')).toThrowError(/unsupported_image_type/)
  })

  it('允许未声明类型（交给 buffer 校验）', () => {
    expect(() => assertImageType(null)).not.toThrow()
    expect(() => assertImageType(undefined)).not.toThrow()
    expect(() => assertImageType('')).not.toThrow()
  })

  // Flutter 的 package:http 在未指定 contentType 时固定发 application/octet-stream。
  it('声明 application/octet-stream 但内容是图片时放行', () => {
    expect(() => assertImageType('application/octet-stream', JPEG)).not.toThrow()
    expect(() => assertImageType('application/octet-stream', PNG)).not.toThrow()
  })

  it('声明 application/octet-stream 且内容不是图片时拒绝', () => {
    const text = new TextEncoder().encode('hello world, definitely not an image')
    expect(() => assertImageType('application/octet-stream', text)).toThrowError(
      /unsupported_image_type/
    )
  })
})
