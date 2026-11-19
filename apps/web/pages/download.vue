<script setup lang="ts">
const { t } = useI18n()

useSeoMeta({
  title: t('download.seoTitle'),
  description: t('download.seoDescription'),
  ogTitle: t('download.seoTitle'),
  ogDescription: t('download.seoDescription')
})

// 下载地址改动后，记得用 scripts/generate-download-qr.mjs 重新生成二维码。
const downloadTargets = computed(() => [
  {
    platform: 'iOS',
    description: t('download.iOSDesc'),
    qrSrc: '/qr-ios.svg',
    href: 'https://apps.apple.com/cn/app/%E9%85%8D%E6%96%99%E4%BE%A6%E6%8E%A2/id6766438783',
    displayHref: 'apps.apple.com/cn/app/id6766438783',
    buttonLabel: t('download.iOSButton')
  },
  {
    platform: 'Android',
    description: t('download.androidDesc'),
    qrSrc: '/qr-android.svg',
    href: 'https://www.pgyer.com/peiliaozhentan',
    displayHref: 'www.pgyer.com/peiliaozhentan',
    buttonLabel: t('download.androidButton')
  }
])
</script>

<template>
  <UContainer class="space-y-8 py-12">
    <div class="glass-panel reveal-up rounded-[2rem] p-8">
      <span class="eyebrow">
        <UIcon name="i-lucide-smartphone" />
        {{ $t('download.badge') }}
      </span>
      <h1 class="mt-4 text-4xl font-semibold text-slate-900">{{ $t('download.heading') }}</h1>
      <p class="mt-3 max-w-3xl text-sm leading-7 text-slate-600">
        {{ $t('download.description') }}
      </p>
    </div>

    <div class="grid gap-6 md:grid-cols-2">
      <article
        v-for="target in downloadTargets"
        :key="target.platform"
        class="glass-panel reveal-up rounded-[2rem] p-6 sm:p-8"
      >
        <div class="flex items-center justify-between gap-3">
          <div>
            <h2 class="text-2xl font-semibold text-slate-900">{{ target.platform }}</h2>
            <p class="mt-1 text-sm text-slate-500">{{ target.description }}</p>
          </div>
        </div>

        <div class="mt-6 overflow-hidden rounded-[1.5rem] border border-slate-200 bg-white p-5">
          <img :src="target.qrSrc" :alt="$t('download.qrAlt', { platform: target.platform })" class="mx-auto h-56 w-56 rounded-2xl object-cover" />
        </div>

        <div class="mt-5 space-y-3">
          <p class="rounded-2xl bg-white px-4 py-3 text-xs leading-5 text-slate-600 ring-1 ring-slate-200 break-all">
            {{ target.displayHref }}
          </p>
          <UButton
            :to="target.href"
            target="_blank"
            rel="noreferrer"
            color="neutral"
            variant="soft"
            class="w-full"
          >
            {{ target.buttonLabel }}
          </UButton>
        </div>
      </article>
    </div>
  </UContainer>
</template>
