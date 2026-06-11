<script setup lang="ts">
import type { AnalysisHistoryItem, AnalysisResponse } from '~/shared/analysis'

const { t } = useI18n()

const props = withDefaults(defineProps<{
  isPro: boolean
  subscriptionLoading?: boolean
  upgradeMessage?: string
}>(), {
  subscriptionLoading: false,
  upgradeMessage: ''
})

const emit = defineEmits<{
  completed: [item: AnalysisHistoryItem]
  startAnalyzing: []
}>()

const mode = ref<'image' | 'manual'>('image')
const file = ref<File | null>(null)
const fileInput = useTemplateRef<HTMLInputElement>('fileInput')
const selectedImage = ref<File | null>(null)
const previewUrl = ref('')
const productName = ref('')
const ingredientsText = ref('')
const errorMessage = ref('')
const loading = ref(false)
const showDownloadPrompt = ref(false)
const isAnalysisLocked = computed(() => props.subscriptionLoading || !props.isPro)
const downloadTargets = computed(() => [
  {
    platform: 'iOS',
    description: t('analysis_composer.downloadIosDesc'),
    qrSrc: '/placeholder-ios-qr.svg',
    href: 'https://example.com/ingredient-detective-ios',
    buttonLabel: t('analysis_composer.downloadIosButton')
  },
  {
    platform: 'Android',
    description: t('analysis_composer.downloadAndroidDesc'),
    qrSrc: '/placeholder-android-qr.svg',
    href: 'https://example.com/ingredient-detective-android',
    buttonLabel: t('analysis_composer.downloadAndroidButton')
  }
])
const lockedDescription = computed(() => {
  if (props.subscriptionLoading) {
    return t('analysis_composer.lockedCheckingPro')
  }

  return props.upgradeMessage || t('analysis_composer.lockedNoPro')
})
const submitLabel = computed(() => {
  if (props.subscriptionLoading) {
    return t('analysis_composer.submitLoading')
  }

  return props.isPro ? t('analysis_composer.submitPro') : t('analysis_composer.submitNoPro')
})

function resetPreview() {
  if (previewUrl.value) {
    URL.revokeObjectURL(previewUrl.value)
  }
  previewUrl.value = ''
}

function handleFileChange(event: Event) {
  if (isAnalysisLocked.value) {
    openDownloadPrompt()
    return
  }

  const target = event.target as HTMLInputElement
  const selectedFile = target.files?.[0] ?? null

  file.value = selectedFile
  selectedImage.value = selectedFile
  resetPreview()

  if (selectedFile) {
    previewUrl.value = URL.createObjectURL(selectedFile)
  }
}

function openDownloadPrompt() {
  errorMessage.value = ''
  showDownloadPrompt.value = true
}

function handleModeChange(nextMode: 'image' | 'manual') {
  if (isAnalysisLocked.value) {
    openDownloadPrompt()
    return
  }

  mode.value = nextMode
}

function handleImagePickerClick() {
  if (isAnalysisLocked.value) {
    openDownloadPrompt()
    return
  }

  fileInput.value?.click()
}

async function handleSubmit() {
  if (isAnalysisLocked.value) {
    openDownloadPrompt()
    return
  }

  loading.value = true
  errorMessage.value = ''

  const tempId = `temp-${Date.now()}`
  const tempItem: AnalysisHistoryItem = {
    id: tempId,
    sourceType: 'image',
    imageFilename: null,
    ingredientLines: [],
    rawOcrText: null,
    foodName: productName.value || t('analysis_composer.analyzing'),
    healthScore: 0,
    createdAt: new Date().toISOString(),
    result: {
      foodName: productName.value || t('analysis_composer.analyzing'),
      ingredients: [],
      healthScore: 0,
      compliance: { status: 'pending', description: '', issues: [] },
      processing: { level: t('analysis_composer.pending'), description: '', score: 0 },
      claims: { detectedClaims: [], supportedClaims: [], questionableClaims: [], assessment: '' },
      overallAssessment: '',
      recommendations: '',
      warnings: [],
      detailedStatus: 'pending',
      analysisTime: new Date().toISOString()
    }
  }

  emit('completed', tempItem)
  emit('startAnalyzing')

  try {
    const formData = new FormData()
    if (selectedImage.value) {
      formData.append('image', selectedImage.value)
    }
    if (ingredientsText.value) {
      formData.append('ingredientsText', ingredientsText.value)
    }
    if (productName.value) {
      formData.append('productName', productName.value)
    }

    const response = await $fetch<AnalysisResponse>('/api/analysis', {
      method: 'POST',
      body: formData
    })

    const historyItem: AnalysisHistoryItem = {
      id: response.id,
      sourceType: 'image',
      imageFilename: null,
      ingredientLines: [],
      rawOcrText: null,
      foodName: response.detailed?.foodName || response.quick.foodName,
      healthScore: response.detailed?.healthScore || response.quick.healthScore,
      createdAt: new Date().toISOString(),
      result: response.detailed || {
        foodName: response.quick.foodName,
        ingredients: [],
        healthScore: response.quick.healthScore,
        compliance: {
          ...response.quick.compliance,
          description: '',
          issues: []
        },
        processing: {
          ...response.quick.processing,
          description: ''
        },
        claims: {
          detectedClaims: [],
          supportedClaims: [],
          questionableClaims: [],
          assessment: ''
        },
        overallAssessment: response.quick.overallAssessment,
        recommendations: response.quick.recommendations,
        warnings: [],
        detailedStatus: response.isComplete ? 'complete' : 'pending',
        analysisTime: new Date().toISOString()
      }
    }

    emit('completed', historyItem)
  } catch (error) {
    errorMessage.value = error instanceof Error ? error.message : t('analysis_composer.analysisFailed')
  } finally {
    loading.value = false
  }
}

// Poll for full analysis result
async function pollForDetailedAnalysis(analysisId: string, maxAttempts = 60) {
  for (let i = 0; i < maxAttempts; i++) {
    await new Promise(resolve => setTimeout(resolve, 2000))

    try {
      const response = await $fetch<AnalysisHistoryItem>(`/api/analysis/${analysisId}`)

      if (
        response &&
        (
          response.result.detailedStatus === 'failed' ||
          response.result.detailedStatus === 'complete' ||
          (response.result.rawMarkdown && response.result.rawMarkdown.length > 0) ||
          (response.result.ingredients && response.result.ingredients.length > 0)
        )
      ) {
        // Emit update event for parent component to refresh result display
        emit('completed', response)
        return
      }
    } catch (err) {
      console.warn('[poll-error]', err)
    }
  }
}

onBeforeUnmount(() => {
  resetPreview()
})
</script>

<template>
  <UCard class="glass-panel rounded-[2rem]">
    <template #header>
      <div class="flex flex-col gap-4 sm:flex-row sm:items-start sm:justify-between">
        <div>
          <h2 class="text-2xl font-semibold text-slate-900">{{ $t('analysis_composer.title') }}</h2>
          <p class="mt-2 text-sm leading-6 text-slate-600">
            {{ $t('analysis_composer.description') }}
          </p>
        </div>
        <div class="grid grid-cols-2 gap-2 rounded-2xl bg-slate-900/5 p-1">
          <button
            class="rounded-2xl px-4 py-2 text-sm font-semibold transition"
            :class="mode === 'image' ? 'bg-white text-slate-900 shadow-sm' : 'text-slate-500'"
            @click="handleModeChange('image')"
          >
            {{ $t('analysis_composer.modeImage') }}
          </button>
          <button
            class="rounded-2xl px-4 py-2 text-sm font-semibold transition"
            :class="mode === 'manual' ? 'bg-white text-slate-900 shadow-sm' : 'text-slate-500'"
            @click="handleModeChange('manual')"
          >
            {{ $t('analysis_composer.modeManual') }}
          </button>
        </div>
      </div>
    </template>

    <div class="flex flex-col" style="height: 42vh">
      <div class="flex-1 flex flex-col space-y-3 overflow-hidden">
        <UAlert
          v-if="isAnalysisLocked"
          color="warning"
          variant="soft"
          :title="subscriptionLoading ? $t('analysis_composer.alertCheckingPro') : $t('analysis_composer.alertDownloadPro')"
          :description="lockedDescription"
          class="shrink-0"
        />

        <UAlert
          v-if="errorMessage"
          color="error"
          variant="soft"
          :title="$t('analysis_composer.alertErrorTitle')"
          :description="errorMessage"
          class="shrink-0"
        />

        <div class="space-y-1.5 shrink-0">
          <label class="text-sm font-medium text-slate-700" for="product-name">{{ $t('analysis_composer.productNameLabel') }}</label>
          <UInput
            id="product-name"
            v-model="productName"
            :disabled="isAnalysisLocked"
            size="lg"
            class="w-full"
            :placeholder="$t('analysis_composer.productNamePlaceholder')"
          />
        </div>

        <div v-if="mode === 'image'" class="space-y-3 flex-1 min-h-0">
          <button
            type="button"
            class="flex w-full flex-col items-center justify-center rounded-[1.75rem] border border-dashed border-slate-300 bg-white/70 px-6 text-center transition h-full"
            :class="isAnalysisLocked ? 'cursor-not-allowed opacity-60' : 'cursor-pointer hover:border-emerald-500 hover:bg-emerald-50/50'"
            @click="handleImagePickerClick"
          >
            <div v-if="previewUrl" class="overflow-hidden rounded-[1.75rem] border border-slate-900/5 bg-white/80 p-1 w-full h-full">
              <img :src="previewUrl" alt="Preview" class="w-full h-full rounded-[1.25rem] object-contain" />
            </div>
            <template v-show="!previewUrl">
              <UIcon name="i-lucide-image-plus" class="text-2xl text-emerald-700" />
              <p class="mt-2 text-sm font-semibold text-slate-900">{{ $t('analysis_composer.selectImage') }}</p>
              <p class="mt-1 text-xs text-slate-500">{{ $t('analysis_composer.selectImageHint') }}</p>
              <input ref="fileInput" class="hidden" type="file" accept="image/*" :disabled="isAnalysisLocked" @change="handleFileChange" />
            </template>
          </button>
        </div>

        <div v-else class="space-y-1.5 flex-1 min-h-0">
          <label class="text-sm font-medium text-slate-700" for="ingredients-text">{{ $t('analysis_composer.ingredientsLabel') }}</label>
          <div class="relative h-full">
            <UTextarea
              id="ingredients-text"
              v-model="ingredientsText"
              :disabled="isAnalysisLocked"
              class="w-full h-full resize-none"
              :placeholder="$t('analysis_composer.ingredientsPlaceholder')"
            />
            <button
              v-if="isAnalysisLocked"
              type="button"
              class="absolute inset-0 rounded-2xl"
              :aria-label="$t('analysis_composer.fileInputAriaLabel')"
              @click="openDownloadPrompt"
            />
          </div>
        </div>
      </div>

      <div class="space-y-2 pt-3 mt-3 border-t border-slate-200 shrink-0">
        <UButton size="lg" :loading="loading" :disabled="subscriptionLoading" @click="handleSubmit" class="w-full">
          {{ submitLabel }}
        </UButton>
      </div>
    </div>
  </UCard>

  <div
    v-if="showDownloadPrompt"
    class="fixed inset-0 z-50 flex items-center justify-center bg-slate-950/55 px-4 py-8"
    @click.self="showDownloadPrompt = false"
  >
    <div class="w-full max-w-4xl rounded-[2rem] bg-white p-6 shadow-2xl sm:p-8">
      <div class="flex items-start justify-between gap-4">
        <div>
          <p class="text-sm font-semibold uppercase tracking-[0.24em] text-emerald-700">{{ $t('analysis_composer.downloadBadge') }}</p>
          <h3 class="mt-3 text-2xl font-semibold text-slate-900">{{ $t('analysis_composer.downloadTitle') }}</h3>
          <p class="mt-3 max-w-2xl text-sm leading-6 text-slate-600">
            {{ $t('analysis_composer.downloadDescription') }}
          </p>
        </div>
        <button
          type="button"
          class="rounded-full p-2 text-slate-500 transition hover:bg-slate-100 hover:text-slate-900"
          :aria-label="$t('analysis_composer.downloadCloseAriaLabel')"
          @click="showDownloadPrompt = false"
        >
          <UIcon name="i-lucide-x" class="text-xl" />
        </button>
      </div>

      <div class="mt-8 grid gap-5 md:grid-cols-2">
        <article
          v-for="target in downloadTargets"
          :key="target.platform"
          class="rounded-[1.5rem] border border-slate-200 bg-slate-50/70 p-5"
        >
          <div class="flex items-center justify-between gap-3">
            <div>
              <h4 class="text-lg font-semibold text-slate-900">{{ target.platform }}</h4>
              <p class="mt-1 text-sm text-slate-500">{{ target.description }}</p>
            </div>
            <span class="rounded-full bg-white px-3 py-1 text-xs font-semibold text-slate-600 ring-1 ring-slate-200">
              Placeholder
            </span>
          </div>

          <div class="mt-5 overflow-hidden rounded-[1.25rem] border border-slate-200 bg-white p-4">
            <img :src="target.qrSrc" :alt="`${target.platform} QR placeholder`" class="mx-auto h-48 w-48 rounded-2xl object-cover" />
          </div>

          <div class="mt-4 space-y-3">
            <p class="rounded-2xl bg-white px-4 py-3 text-xs leading-5 text-slate-600 ring-1 ring-slate-200">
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
    </div>
  </div>
</template>
