#!/usr/bin/env node
/**
 * 生成下载页（/download）用的二维码 SVG。
 *
 * 下载地址变了就改下面的 DOWNLOAD_TARGETS 再跑一次：
 *   node scripts/generate-download-qr.mjs
 *
 * 用 uqr 在本地生成，不依赖任何在线二维码服务，避免把用户跳转地址
 * 送给第三方，也避免外链挂了二维码跟着坏掉。
 */
import fs from 'node:fs'
import path from 'node:path'
import { fileURLToPath } from 'node:url'
import { renderSVG } from 'uqr'

const webRoot = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..')

/** 与 pages/download.vue 里的 href 保持一致 */
const DOWNLOAD_TARGETS = {
  'qr-ios.svg':
    'https://apps.apple.com/cn/app/%E9%85%8D%E6%96%99%E4%BE%A6%E6%8E%A2/id6766438783',
  'qr-android.svg': 'https://www.pgyer.com/peiliaozhentan'
}

for (const [fileName, url] of Object.entries(DOWNLOAD_TARGETS)) {
  const svg = renderSVG(url, {
    // M 级纠错在屏幕扫描下足够，码点更少、图案更干净
    ecc: 'M',
    border: 2,
    pixelSize: 8,
    blackColor: '#0f172a',
    whiteColor: '#ffffff'
  })
  const outPath = path.join(webRoot, 'public', fileName)
  fs.writeFileSync(outPath, svg)
  console.log(`已生成 public/${fileName}（${svg.length} 字节）→ ${url}`)
}
