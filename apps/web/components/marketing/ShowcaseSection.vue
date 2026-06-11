<script setup lang="ts">
const { t } = useI18n()

const timeline = computed(() => [
  {
    title: t('showcase.timelineUploadTitle'),
    copy: t('showcase.timelineUploadCopy'),
  },
  {
    title: t('showcase.timelineResultTitle'),
    copy: t('showcase.timelineResultCopy'),
  },
  {
    title: t('showcase.timelineHistoryTitle'),
    copy: t('showcase.timelineHistoryCopy'),
  },
])

const historyExpanded = ref(false)
</script>

<template>
  <section class="pb-20">
    <UContainer class="space-y-10">
      <div class="mx-auto max-w-3xl space-y-4 text-center reveal-up">
        <span class="eyebrow">
          <UIcon name="i-lucide-smartphone" />
          {{ $t('showcase.badge') }}
        </span>
        <h2 class="section-title text-4xl">{{ $t('showcase.heading') }}</h2>
        <p class="section-copy">
          {{ $t('showcase.description') }}
        </p>
      </div>

      <div class="grid gap-6 xl:grid-cols-[1.1fr_0.9fr]">
        <div class="highlight-panel reveal-up p-6 sm:p-8">
          <div class="flex items-center justify-between">
            <div>
              <p class="text-xs font-semibold uppercase tracking-[0.14em] text-emerald-700">Screen 01</p>
              <h3 class="mt-2 text-2xl font-semibold text-slate-900">{{ $t('showcase.analysisTitle') }}</h3>
            </div>
            <span class="promo-chip">{{ $t('showcase.analysisBadge') }}</span>
          </div>

          <div class="mt-6 grid gap-5 lg:grid-cols-[0.52fr_0.48fr]">
            <div class="device-frame p-4">
              <div class="device-screen space-y-4 p-4">
                <div class="flex items-center justify-between">
                  <div>
                    <p class="text-xs uppercase tracking-[0.14em] text-slate-400">Analysis</p>
                    <p class="mt-1 text-lg font-semibold text-slate-900">{{ $t('showcase.demoFood1') }}</p>
                  </div>
                  <div class="rounded-full bg-emerald-100 px-3 py-1 text-sm font-semibold text-emerald-700">
                    {{ $t('showcase.demoScore5') }}
                  </div>
                </div>

                <div class="rounded-2xl bg-emerald-950 px-4 py-5 text-white">
                  <p class="text-xs uppercase tracking-[0.16em] text-emerald-200">{{ $t('showcase.demoVerdict') }}</p>
                  <p class="mt-3 text-sm leading-6 text-emerald-50/90">
                    {{ $t('showcase.demoVerdictText') }}
                  </p>
                </div>

                <div class="space-y-2">
                  <div class="rounded-lg border border-slate-200 bg-gradient-to-br from-slate-50 to-white p-2.5">
                    <div class="flex items-start justify-between gap-2 mb-1.5">
                      <p class="text-xs font-semibold text-slate-900 flex-1">{{ $t('showcase.ingredientSugar') }}</p>
                      <span class="inline-flex items-center gap-0.5 px-1.5 py-0.5 rounded-full bg-amber-50 text-amber-700 font-medium text-[10px]">
                        <UIcon name="i-lucide-alert-circle" class="size-2.5" />
                        {{ $t('showcase.labelCaution') }}
                      </span>
                    </div>
                    <div class="space-y-0.5 text-[11px] text-slate-600">
                      <div class="flex gap-1.5">
                        <span class="shrink-0 font-semibold text-slate-700 w-9">{{ $t('showcase.labelFunction') }}</span>
                        <span class="flex-1 leading-snug">{{ $t('showcase.funcSugar') }}</span>
                      </div>
                      <div class="flex gap-1.5">
                        <span class="shrink-0 font-semibold text-slate-700 w-9">{{ $t('showcase.labelSafety') }}</span>
                        <span class="flex-1 leading-snug line-clamp-1">{{ $t('showcase.safetySugar') }}</span>
                      </div>
                      <div class="flex gap-1.5 pt-0.5">
                        <span class="shrink-0 font-semibold text-amber-700 w-9">⚠️：</span>
                        <span class="flex-1 leading-snug text-amber-700">{{ $t('showcase.warningSugar') }}</span>
                      </div>
                    </div>
                  </div>

                  <div class="rounded-lg border border-slate-200 bg-gradient-to-br from-slate-50 to-white p-2.5">
                    <div class="flex items-start justify-between gap-2 mb-1.5">
                      <p class="text-xs font-semibold text-slate-900 flex-1">{{ $t('showcase.ingredientPectin') }}</p>
                      <span class="inline-flex items-center gap-0.5 px-1.5 py-0.5 rounded-full bg-emerald-50 text-emerald-700 font-medium text-[10px]">
                        <UIcon name="i-lucide-check-circle" class="size-2.5" />
                        {{ $t('showcase.labelCompliant') }}
                      </span>
                    </div>
                    <div class="space-y-0.5 text-[11px] text-slate-600">
                      <div class="flex gap-1.5">
                        <span class="shrink-0 font-semibold text-slate-700 w-9">{{ $t('showcase.labelFunction') }}</span>
                        <span class="flex-1 leading-snug">{{ $t('showcase.funcPectin') }}</span>
                      </div>
                      <div class="flex gap-1.5">
                        <span class="shrink-0 font-semibold text-slate-700 w-9">{{ $t('showcase.labelSafety') }}</span>
                        <span class="flex-1 leading-snug line-clamp-1">{{ $t('showcase.safetyPectin') }}</span>
                      </div>
                    </div>
                  </div>

                  <div class="rounded-lg border border-slate-200 bg-gradient-to-br from-slate-50 to-white p-2.5">
                    <div class="flex items-start justify-between gap-2 mb-1.5">
                      <p class="text-xs font-semibold text-slate-900 flex-1">{{ $t('showcase.ingredientFlavor') }}</p>
                      <span class="inline-flex items-center gap-0.5 px-1.5 py-0.5 rounded-full bg-emerald-50 text-emerald-700 font-medium text-[10px]">
                        <UIcon name="i-lucide-check-circle" class="size-2.5" />
                        {{ $t('showcase.labelCompliant') }}
                      </span>
                    </div>
                    <div class="space-y-0.5 text-[11px] text-slate-600">
                      <div class="flex gap-1.5">
                        <span class="shrink-0 font-semibold text-slate-700 w-9">{{ $t('showcase.labelFunction') }}</span>
                        <span class="flex-1 leading-snug">{{ $t('showcase.funcFlavor') }}</span>
                      </div>
                      <div class="flex gap-1.5">
                        <span class="shrink-0 font-semibold text-slate-700 w-9">{{ $t('showcase.labelSafety') }}</span>
                        <span class="flex-1 leading-snug line-clamp-1">{{ $t('showcase.safetyFlavor') }}</span>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <div class="space-y-4">
              <div
                v-for="item in timeline"
                :key="item.title"
                class="scenario-card p-5"
              >
                <p class="text-lg font-semibold text-slate-900">{{ item.title }}</p>
                <p class="mt-2 text-sm leading-6 text-slate-600">{{ item.copy }}</p>
              </div>
            </div>
          </div>
        </div>

        <div class="demo-card reveal-up delay-1 p-6 sm:p-8">
          <div class="flex items-center justify-between">
            <div>
              <p class="text-xs font-semibold uppercase tracking-[0.14em] text-emerald-700">Screen 02</p>
              <h3 class="mt-2 text-2xl font-semibold text-slate-900">{{ $t('showcase.historyTitle') }}</h3>
            </div>
            <span class="promo-chip">{{ $t('showcase.historyBadge') }}</span>
          </div>

          <div class="mt-6 space-y-3">
            <div class="rounded-2xl border border-slate-200 bg-[#f7faf7] p-4">
              <div class="flex items-center justify-between gap-3">
                <div>
                  <p class="text-sm font-semibold text-slate-900">{{ $t('showcase.demoFood2') }}</p>
                  <p class="mt-1 text-xs text-slate-500">{{ $t('showcase.demoFood2Desc') }}</p>
                </div>
                <span class="rounded-full bg-emerald-100 px-3 py-1 text-xs font-semibold text-emerald-700">7.4</span>
              </div>
            </div>
            <div class="rounded-2xl border border-slate-200 bg-white p-4">
              <div class="flex items-center justify-between gap-3 mb-3">
                <div>
                  <p class="text-sm font-semibold text-slate-900">{{ $t('showcase.demoFood1') }}</p>
                  <p class="mt-1 text-xs text-slate-500">{{ $t('showcase.demoFood3Desc') }}</p>
                </div>
                <span class="rounded-full bg-amber-100 px-3 py-1 text-xs font-semibold text-amber-700">5.0</span>
              </div>
              <button
                @click="historyExpanded = !historyExpanded"
                class="text-xs font-medium text-slate-600 hover:text-slate-900 transition-colors"
              >
                {{ historyExpanded ? $t('showcase.collapseIngredients') : $t('showcase.expandIngredients') }}
              </button>

              <div v-if="historyExpanded" class="mt-3 space-y-2 pt-3 border-t border-slate-100">
                <div class="rounded-lg border border-slate-200 bg-gradient-to-br from-slate-50 to-white p-2.5">
                  <div class="flex items-start justify-between gap-2 mb-1.5">
                    <p class="text-xs font-semibold text-slate-900 flex-1">{{ $t('showcase.ingredientSugar') }}</p>
                    <span class="inline-flex items-center gap-0.5 px-1.5 py-0.5 rounded-full bg-amber-50 text-amber-700 font-medium text-[10px]">
                      <UIcon name="i-lucide-alert-circle" class="size-2.5" />
                      {{ $t('showcase.labelCaution') }}
                    </span>
                  </div>
                  <div class="space-y-0.5 text-[11px] text-slate-600">
                    <div class="flex gap-1.5">
                      <span class="shrink-0 font-semibold text-slate-700 w-9">{{ $t('showcase.labelFunction') }}</span>
                      <span class="flex-1 leading-snug">{{ $t('showcase.funcSugar') }}</span>
                    </div>
                    <div class="flex gap-1.5">
                      <span class="shrink-0 font-semibold text-slate-700 w-9">{{ $t('showcase.labelSafety') }}</span>
                      <span class="flex-1 leading-snug line-clamp-1">{{ $t('showcase.safetySugar') }}</span>
                    </div>
                    <div class="flex gap-1.5 pt-0.5">
                      <span class="shrink-0 font-semibold text-amber-700 w-9">⚠️：</span>
                      <span class="flex-1 leading-snug text-amber-700">{{ $t('showcase.warningSugar') }}</span>
                    </div>
                  </div>
                </div>

                <div class="rounded-lg border border-slate-200 bg-gradient-to-br from-slate-50 to-white p-2.5">
                  <div class="flex items-start justify-between gap-2 mb-1.5">
                    <p class="text-xs font-semibold text-slate-900 flex-1">{{ $t('showcase.ingredientPectin') }}</p>
                    <span class="inline-flex items-center gap-0.5 px-1.5 py-0.5 rounded-full bg-emerald-50 text-emerald-700 font-medium text-[10px]">
                      <UIcon name="i-lucide-check-circle" class="size-2.5" />
                      {{ $t('showcase.labelCompliant') }}
                    </span>
                  </div>
                  <div class="space-y-0.5 text-[11px] text-slate-600">
                    <div class="flex gap-1.5">
                      <span class="shrink-0 font-semibold text-slate-700 w-9">{{ $t('showcase.labelFunction') }}</span>
                      <span class="flex-1 leading-snug">{{ $t('showcase.funcPectin') }}</span>
                    </div>
                    <div class="flex gap-1.5">
                      <span class="shrink-0 font-semibold text-slate-700 w-9">{{ $t('showcase.labelSafety') }}</span>
                      <span class="flex-1 leading-snug line-clamp-1">{{ $t('showcase.safetyPectin') }}</span>
                    </div>
                  </div>
                </div>

                <div class="rounded-lg border border-slate-200 bg-gradient-to-br from-slate-50 to-white p-2.5">
                  <div class="flex items-start justify-between gap-2 mb-1.5">
                    <p class="text-xs font-semibold text-slate-900 flex-1">{{ $t('showcase.ingredientFlavor') }}</p>
                    <span class="inline-flex items-center gap-0.5 px-1.5 py-0.5 rounded-full bg-emerald-50 text-emerald-700 font-medium text-[10px]">
                      <UIcon name="i-lucide-check-circle" class="size-2.5" />
                      {{ $t('showcase.labelCompliant') }}
                    </span>
                  </div>
                  <div class="space-y-0.5 text-[11px] text-slate-600">
                    <div class="flex gap-1.5">
                      <span class="shrink-0 font-semibold text-slate-700 w-9">{{ $t('showcase.labelFunction') }}</span>
                      <span class="flex-1 leading-snug">{{ $t('showcase.funcFlavor') }}</span>
                    </div>
                    <div class="flex gap-1.5">
                      <span class="shrink-0 font-semibold text-slate-700 w-9">{{ $t('showcase.labelSafety') }}</span>
                      <span class="flex-1 leading-snug line-clamp-1">{{ $t('showcase.safetyFlavor') }}</span>
                    </div>
                  </div>
                </div>
              </div>
            </div>
            <div class="rounded-2xl border border-slate-200 bg-white p-4">
              <div class="flex items-center justify-between gap-3">
                <div>
                  <p class="text-sm font-semibold text-slate-900">{{ $t('showcase.demoFood3') }}</p>
                  <p class="mt-1 text-xs text-slate-500">{{ $t('showcase.demoFood3Desc') }}</p>
                </div>
                <span class="rounded-full bg-rose-100 px-3 py-1 text-xs font-semibold text-rose-700">3.8</span>
              </div>
            </div>
          </div>

          <div class="mt-6 rounded-2xl bg-slate-900 px-5 py-5 text-white">
            <p class="text-sm font-semibold">{{ $t('showcase.longTermTitle') }}</p>
            <p class="mt-2 text-sm leading-6 text-slate-300">
              {{ $t('showcase.longTermDesc') }}
            </p>
          </div>
        </div>
      </div>
    </UContainer>
  </section>
</template>
