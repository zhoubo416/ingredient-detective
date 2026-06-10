<script setup lang="ts">
const { t } = useI18n()

useSeoMeta({
  title: t('home.seoTitle'),
  description: t('home.seoDescription'),
  ogTitle: t('home.ogTitle'),
  ogDescription: t('home.ogDescription')
})

useHead({
  script: [{
    type: 'application/ld+json',
    innerHTML: JSON.stringify({
      '@context': 'https://schema.org',
      '@type': 'WebApplication',
      name: t('home.title'),
      description: t('home.schemaDescription'),
      url: 'https://ingredient-detective.com',
      applicationCategory: 'HealthApplication',
      operatingSystem: 'Web',
      offers: {
        '@type': 'Offer',
        price: '0',
        priceCurrency: 'CNY'
      },
      aggregateRating: {
        '@type': 'AggregateRating',
        ratingValue: '4.8',
        ratingCount: '1024'
      }
    })
  }]
})
</script>

<template>
  <div>
    <MarketingHeroSection />
    <MarketingFeatureGrid />
    <MarketingShowcaseSection />
    <MarketingVoicesSection />

    <section class="pb-24">
      <UContainer>
        <div class="grid gap-6 lg:grid-cols-[1.1fr_0.9fr]">
          <div class="glass-panel reveal-up rounded-[1.8rem] p-8 lg:p-10">
            <span class="eyebrow">
              <UIcon name="i-lucide-sparkles" />
              {{ $t('home.highlightsBadge') }}
            </span>
            <h2 class="section-title mt-4 text-4xl">{{ $t('home.highlightsHeading') }}</h2>
            <div class="mt-6 grid gap-4 sm:grid-cols-2">
              <div class="scenario-card p-5">
                <p class="text-sm font-medium text-slate-500">{{ $t('home.highlightSpeedLabel') }}</p>
                <p class="mt-3 text-lg font-semibold text-slate-900">{{ $t('home.highlightSpeedValue') }}</p>
              </div>
              <div class="scenario-card p-5">
                <p class="text-sm font-medium text-slate-500">{{ $t('home.highlightDepthLabel') }}</p>
                <p class="mt-3 text-lg font-semibold text-slate-900">{{ $t('home.highlightDepthValue') }}</p>
              </div>
              <div class="scenario-card p-5">
                <p class="text-sm font-medium text-slate-500">{{ $t('home.highlightPersonalLabel') }}</p>
                <p class="mt-3 text-lg font-semibold text-slate-900">{{ $t('home.highlightPersonalValue') }}</p>
              </div>
              <div class="scenario-card p-5">
                <p class="text-sm font-medium text-slate-500">{{ $t('home.highlightLongtermLabel') }}</p>
                <p class="mt-3 text-lg font-semibold text-slate-900">{{ $t('home.highlightLongtermValue') }}</p>
              </div>
            </div>
          </div>

          <div class="story-panel reveal-up delay-1 p-8 lg:p-10">
            <span class="eyebrow bg-white/10 text-white">
              <UIcon name="i-lucide-badge-check" />
              {{ $t('home.conversionBadge') }}
            </span>
            <h2 class="section-title mt-4 text-4xl text-white">{{ $t('home.conversionHeading') }}</h2>
            <p class="section-copy mt-3">
              {{ $t('home.conversionCopy') }}
            </p>
            <div class="mt-6 grid gap-3">
              <div class="trust-badge text-sm text-slate-100">
                {{ $t('home.step1') }}
              </div>
              <div class="trust-badge text-sm text-slate-100">
                {{ $t('home.step2') }}
              </div>
              <div class="trust-badge text-sm text-slate-100">
                {{ $t('home.step3') }}
              </div>
            </div>
            <div class="mt-6 flex flex-wrap gap-3 justify-end">
              <UButton to="/login" color="primary" size="lg" trailing-icon="i-lucide-arrow-right">
                {{ $t('home.startCta') }}
              </UButton>
            </div>
          </div>
        </div>
      </UContainer>
    </section>
  </div>
</template>
