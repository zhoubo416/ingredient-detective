<script setup lang=”ts”>
const { t } = useI18n()

const personas = computed(() => [
  {
    title: t('voices.persona1Title'),
    summary: t('voices.persona1Summary'),
    badge: t('voices.persona1Badge')
  },
  {
    title: t('voices.persona2Title'),
    summary: t('voices.persona2Summary'),
    badge: t('voices.persona2Badge')
  },
  {
    title: t('voices.persona3Title'),
    summary: t('voices.persona3Summary'),
    badge: t('voices.persona3Badge')
  }
])

const quotes = computed(() => [
  {
    quote: t('voices.quote1Text'),
    author: t('voices.quote1Author')
  },
  {
    quote: t('voices.quote2Text'),
    author: t('voices.quote2Author')
  },
  {
    quote: t('voices.quote3Text'),
    author: t('voices.quote3Author')
  }
])
</script>

<template>
  <section class=”pb-24”>
    <UContainer class=”space-y-10”>
      <div class=”mx-auto max-w-3xl space-y-4 text-center reveal-up”>
        <span class=”eyebrow”>
          <UIcon name=”i-lucide-message-circle-heart” />
          {{ $t('voices.badge') }}
        </span>
        <h2 class=”section-title text-4xl”>{{ $t('voices.heading') }}</h2>
        <p class=”section-copy”>
          {{ $t('voices.description') }}
        </p>
      </div>

      <div class=”grid gap-5 lg:grid-cols-3”>
        <div
          v-for=”persona in personas”
          :key=”persona.title”
          class=”scenario-card reveal-up p-6”
        >
          <span class=”promo-chip”>{{ persona.badge }}</span>
          <h3 class=”mt-4 text-2xl font-semibold text-slate-900”>{{ persona.title }}</h3>
          <p class=”mt-3 text-sm leading-7 text-slate-600”>{{ persona.summary }}</p>
        </div>
      </div>

      <div class=”grid gap-5 lg:grid-cols-3”>
        <div
          v-for=”item in quotes”
          :key=”item.author”
          class=”highlight-panel reveal-up p-6”
        >
          <p class=”text-lg leading-8 text-slate-900”>”{{ item.quote }}”</p>
          <p class=”mt-5 text-sm font-medium text-slate-500”>{{ item.author }}</p>
        </div>
      </div>
    </UContainer>
  </section>
</template>
