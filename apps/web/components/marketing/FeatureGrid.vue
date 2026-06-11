<script setup lang="ts">
const { t } = useI18n()

const scenarios = computed(() => [
  {
    title: t('feature.scenario1Title'),
    description: t('feature.scenario1Desc'),
    icon: 'i-lucide-activity'
  },
  {
    title: t('feature.scenario2Title'),
    description: t('feature.scenario2Desc'),
    icon: 'i-lucide-baby'
  },
  {
    title: t('feature.scenario3Title'),
    description: t('feature.scenario3Desc'),
    icon: 'i-lucide-heart-pulse'
  },
  {
    title: t('feature.scenario4Title'),
    description: t('feature.scenario4Desc'),
    icon: 'i-lucide-history'
  }
])

const trustPoints = computed(() => [
  {
    title: t('feature.trustPoint1Title'),
    description: t('feature.trustPoint1Desc')
  },
  {
    title: t('feature.trustPoint2Title'),
    description: t('feature.trustPoint2Desc')
  },
  {
    title: t('feature.trustPoint3Title'),
    description: t('feature.trustPoint3Desc')
  }
])
</script>

<template>
  <section class="pb-20">
    <UContainer class="space-y-10">
      <div class="mx-auto max-w-3xl space-y-4 text-center reveal-up">
        <span class="eyebrow">
          <UIcon name="i-lucide-users" />
          {{ $t('feature.badge') }}
        </span>
        <h2 class="section-title text-4xl">{{ $t('feature.heading') }}</h2>
        <p class="section-copy">
          {{ $t('feature.description') }}
        </p>
      </div>

      <div class="grid gap-5 md:grid-cols-2">
        <UCard
          v-for="scenario in scenarios"
          :key="scenario.title"
          class="feature-card reveal-up"
        >
          <template #header>
            <div class="flex items-center gap-4">
              <div class="feature-icon text-xl">
                <UIcon :name="scenario.icon" />
              </div>
              <h3 class="text-xl font-semibold text-slate-900">{{ scenario.title }}</h3>
            </div>
          </template>

          <p class="section-copy text-base">
            {{ scenario.description }}
          </p>
        </UCard>
      </div>

      <div class="highlight-panel reveal-up p-6 sm:p-8">
        <div class="max-w-2xl">
          <span class="eyebrow">
            <UIcon name="i-lucide-shield-check" />
            {{ $t('feature.trustBadge') }}
          </span>
          <h3 class="mt-4 text-3xl font-semibold text-slate-900">{{ $t('feature.trustHeading') }}</h3>
        </div>

        <div class="trust-grid mt-6">
          <div
            v-for="point in trustPoints"
            :key="point.title"
            class="scenario-card p-5"
          >
            <p class="text-lg font-semibold text-slate-900">{{ point.title }}</p>
            <p class="mt-2 text-sm leading-6 text-slate-600">{{ point.description }}</p>
          </div>
        </div>
      </div>
    </UContainer>
  </section>
</template>
