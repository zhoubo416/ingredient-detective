<script setup lang="ts">
const { t } = useI18n()

const painPoints = computed(() => [
  { label: t('hero.painPoint1') },
  { label: t('hero.painPoint2') },
  { label: t('hero.painPoint3') }
])
</script>

<template>
  <section class="brand-hero py-16">
    <UContainer>
      <div class="hero-shell grid gap-10 p-8 lg:grid-cols-[1.05fr_0.95fr] lg:p-10">
        <div class="space-y-6 reveal-up">
          <span class="eyebrow">
            <UIcon name="i-lucide-leaf" />
            {{ $t('hero.badge') }}
          </span>

          <div class="space-y-4">
            <h1 class="section-title max-w-4xl">
              {{ $t('hero.heading') }}
              <span class="gradient-title">{{ $t('hero.headingAccent') }}</span>
            </h1>
            <p class="section-copy max-w-2xl">
              {{ $t('hero.description') }}
            </p>
          </div>

          <div class="flex flex-wrap gap-3">
            <UButton to="/login" size="xl" color="primary" trailing-icon="i-lucide-arrow-right">
              {{ $t('hero.uploadCta') }}
            </UButton>
            <UButton to="/dashboard/history" size="xl" variant="soft" color="neutral">
              {{ $t('hero.historyCta') }}
            </UButton>
          </div>

          <div class="flex flex-wrap gap-2 pt-1">
            <span
              v-for="item in painPoints"
              :key="item.label"
              class="promo-chip"
            >
              {{ item.label }}
            </span>
          </div>

          <div class="grid gap-3 sm:grid-cols-3">
            <div class="hero-stat">
              <strong>{{ $t('hero.stat1Label') }}</strong>
              <p class="text-xs text-slate-500">{{ $t('hero.stat1Desc') }}</p>
            </div>
            <div class="hero-stat">
              <strong>{{ $t('hero.stat2Label') }}</strong>
              <p class="text-xs text-slate-500">{{ $t('hero.stat2Desc') }}</p>
            </div>
            <div class="hero-stat">
              <strong>{{ $t('hero.stat3Label') }}</strong>
              <p class="text-xs text-slate-500">{{ $t('hero.stat3Desc') }}</p>
            </div>
          </div>
        </div>

        <div class="demo-card reveal-up delay-1 p-5 sm:p-6">
          <div class="flex items-center justify-between">
            <p class="text-xs font-semibold uppercase tracking-[0.14em] text-emerald-700">Analysis Preview</p>
            <UBadge color="success" variant="soft">{{ $t('hero.demoBadge') }}</UBadge>
          </div>

          <div class="demo-score mt-5 p-5">
            <p class="text-xs uppercase tracking-[0.16em] text-emerald-50/80">{{ $t('hero.demoScoreLabel') }}</p>
            <p class="mt-3 text-5xl font-semibold">5.0</p>
            <p class="mt-3 text-lg font-semibold">{{ $t('hero.demoFoodName') }}</p>
            <p class="mt-2 text-sm leading-6 text-emerald-50/85">
              {{ $t('hero.demoDescription') }}
            </p>
          </div>

          <div class="mt-4 grid gap-3">
            <div class="rounded-2xl bg-emerald-50/70 p-4">
              <p class="text-sm font-semibold text-slate-900">{{ $t('hero.demoIngredient1Name') }}</p>
              <p class="mt-1 text-sm leading-6 text-slate-600">{{ $t('hero.demoIngredient1Desc') }}</p>
            </div>
            <div class="rounded-2xl bg-white p-4 ring-1 ring-slate-900/5">
              <p class="text-sm font-semibold text-slate-900">{{ $t('hero.demoIngredient2Name') }}</p>
              <p class="mt-1 text-sm leading-6 text-slate-600">{{ $t('hero.demoIngredient2Desc') }}</p>
            </div>
            <div class="rounded-2xl bg-amber-50/70 p-4">
              <p class="text-sm font-semibold text-slate-900">{{ $t('hero.demoAlertLabel') }}</p>
              <p class="mt-1 text-sm leading-6 text-slate-600">{{ $t('hero.demoAlertDesc') }}</p>
            </div>
          </div>
        </div>
      </div>
    </UContainer>
  </section>
</template>
