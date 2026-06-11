<script setup lang="ts">
const { t } = useI18n()
const route = useRoute()
const client = useSupabaseClient()
const { updatePassword } = useAuthActions()
const { getPasswordUpdatedSuccessMessage, mapAuthError } = useAuthFeedback()

const loading = ref(true)
const ready = ref(false)
const pending = ref(false)
const errorMessage = ref('')
const successMessage = ref('')
const password = ref('')
const confirmPassword = ref('')

async function prepareRecoverySession() {
  const tokenHash = typeof route.query.token_hash === 'string' ? route.query.token_hash : ''

  if (!tokenHash) {
    errorMessage.value = t('auth_reset.missingToken')
    loading.value = false
    return
  }

  const { error } = await client.auth.verifyOtp({
    token_hash: tokenHash,
    type: 'recovery'
  })

  if (error) {
    errorMessage.value = mapAuthError(error)
    loading.value = false
    return
  }

  ready.value = true
  loading.value = false
}

async function handleSubmit() {
  errorMessage.value = ''
  successMessage.value = ''

  if (password.value.length < 6) {
    errorMessage.value = t('auth_reset.passwordTooShort')
    return
  }

  if (password.value !== confirmPassword.value) {
    errorMessage.value = t('auth_reset.passwordsMismatch')
    return
  }

  pending.value = true

  try {
    await updatePassword(password.value)
    successMessage.value = getPasswordUpdatedSuccessMessage()
    ready.value = false
  } catch (error) {
    errorMessage.value = mapAuthError(error)
  } finally {
    pending.value = false
  }
}

onMounted(async () => {
  await prepareRecoverySession()
})
</script>

<template>
  <UCard class="glass-panel rounded-[2rem]">
    <template #header>
      <div class="space-y-3">
        <span class="eyebrow">
          <UIcon name="i-lucide-key-round" />
          {{ $t('auth_reset.badge') }}
        </span>
        <h1 class="text-3xl font-semibold text-slate-900">{{ $t('auth_reset.heading') }}</h1>
      </div>
    </template>

    <div class="space-y-5">
      <p v-if="loading" class="text-sm leading-6 text-slate-600">
        {{ $t('auth_reset.verifying') }}
      </p>

      <UAlert
        v-if="errorMessage"
        color="error"
        variant="soft"
        :title="$t('auth_reset.errorTitle')"
        :description="errorMessage"
      />

      <UAlert
        v-if="successMessage"
        color="success"
        variant="soft"
        :title="$t('auth_reset.successTitle')"
        :description="successMessage"
      />

      <form v-if="ready" class="space-y-4" @submit.prevent="handleSubmit">
        <div class="space-y-2">
          <label class="text-sm font-medium text-slate-700" for="new-password">{{ $t('auth_reset.newPasswordLabel') }}</label>
          <UInput id="new-password" v-model="password" type="password" size="xl" :placeholder="$t('auth_reset.newPasswordPlaceholder')" required />
        </div>

        <div class="space-y-2">
          <label class="text-sm font-medium text-slate-700" for="confirm-password">{{ $t('auth_reset.confirmPasswordLabel') }}</label>
          <UInput id="confirm-password" v-model="confirmPassword" type="password" size="xl" :placeholder="$t('auth_reset.confirmPasswordPlaceholder')" required />
        </div>

        <UButton type="submit" size="xl" block :loading="pending">
          {{ $t('auth_reset.updateButton') }}
        </UButton>
      </form>

      <UButton to="/login" size="xl" block variant="soft">
        {{ $t('auth_reset.backToLogin') }}
      </UButton>
    </div>
  </UCard>
</template>
