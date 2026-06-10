<script setup lang="ts">
const { t } = useI18n()

useSeoMeta({
  title: t('download.seoTitle'),
  description: t('download.seoDescription'),
  ogTitle: t('download.seoTitle'),
  ogDescription: t('download.seoDescription')
})

const downloadTargets = computed(() => [
  {
    platform: 'iOS',
    description: t('download.iOSDesc'),
    qrSrc: '/placeholder-ios-qr.svg',
    href: 'https://example.com/ingredient-detective-ios',
    buttonLabel: t('download.iOSButton')
  },
  {
    platform: 'Android',
    description: t('download.androidDesc'),
    qrSrc: '/placeholder-android-qr.svg',
    href: 'https://example.com/ingredient-detective-android',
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
          <span class="rounded-full bg-white px-3 py-1 text-xs font-semibold text-slate-600 ring-1 ring-slate-200">
            {{ $t('download.placeholder') }}
          </span>
        </div>

        <div class="mt-6 overflow-hidden rounded-[1.5rem] border border-slate-200 bg-white p-5">
          <img :src="target.qrSrc" :alt="$t('download.qrAlt', { platform: target.platform })" class="mx-auto h-56 w-56 rounded-2xl object-cover" />
        </div>

        <div class="mt-5 space-y-3">
          <p class="rounded-2xl bg-white px-4 py-3 text-xs leading-5 text-slate-600 ring-1 ring-slate-200 break-all">
            {{ target.href }}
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
