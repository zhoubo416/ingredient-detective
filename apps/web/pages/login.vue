<script setup lang="ts">
definePageMeta({
  middleware: 'guest'
})

const { t } = useI18n()

useSeoMeta({
  title: t('login.seoTitle'),
  description: t('login.seoDescription'),
  ogTitle: t('login.ogTitle'),
  ogDescription: t('login.seoDescription')
})
</script>

<template>
  <UContainer class="py-16 sm:py-24">
    <div class="grid gap-10 lg:grid-cols-[0.9fr_1.1fr] lg:items-center">
      <div class="space-y-5">
        <span class="eyebrow">
          <UIcon name="i-lucide-badge-check" />
          {{ $t('login.badge') }}
        </span>
        <h1 class="section-title">{{ $t('login.heading') }}</h1>
        <p class="section-copy max-w-xl">
          {{ $t('login.description') }}
        </p>
      </div>

      <AuthCard />
    </div>
  </UContainer>
</template>
