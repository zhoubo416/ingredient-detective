<script setup lang="ts">
const { t } = useI18n()
const route = useRoute()
const client = useSupabaseClient()

const loading = ref(true)
const errorMessage = ref('')
const successMessage = ref('')

function normalizeVerifyType(type: string) {
  if (type === 'recovery') {
    return 'recovery'
  }

  if (type === 'invite' || type === 'email_change') {
    return type
  }

  return 'email'
}

onMounted(async () => {
  const tokenHash = typeof route.query.token_hash === 'string' ? route.query.token_hash : ''
  const rawType = typeof route.query.type === 'string' ? route.query.type : ''
  const oauthCode = typeof route.query.code === 'string' ? route.query.code : ''
  const oauthError = typeof route.query.error_description === 'string' ? route.query.error_description : ''
  const hasHashSession = typeof window !== 'undefined' && window.location.hash.includes('access_token')

  if (oauthError) {
    errorMessage.value = oauthError
    loading.value = false
    return
  }

  // OAuth (Apple/Google) callback: client auto-detects ?code=... or #access_token=... during init,
  // exchanges the code, saves the session. Just wait for it to finish, then redirect.
  if (oauthCode || hasHashSession) {
    const { data: { session }, error } = await client.auth.getSession()
    if (error) {
      errorMessage.value = error.message
      loading.value = false
      return
    }

    if (!session) {
      errorMessage.value = t('auth_confirm.loginFailed')
      loading.value = false
      return
    }

    const redirect = typeof route.query.redirect === 'string' ? route.query.redirect : '/dashboard/history'
    await navigateTo(redirect, { replace: true })
    return
  }

  // Email verification link
  if (!tokenHash) {
    errorMessage.value = t('auth_confirm.missingToken')
    loading.value = false
    return
  }

  const { error } = await client.auth.verifyOtp({
    token_hash: tokenHash,
    type: normalizeVerifyType(rawType)
  })

  if (error) {
    errorMessage.value = error.message
    loading.value = false
    return
  }

  successMessage.value = t('auth_confirm.emailConfirmed')
  loading.value = false
})
</script>

<template>
  <UCard class="glass-panel rounded-[2rem]">
    <template #header>
      <div class="space-y-3">
        <span class="eyebrow">
          <UIcon name="i-lucide-mail-check" />
          {{ $t('auth_confirm.badge') }}
        </span>
        <h1 class="text-3xl font-semibold text-slate-900">{{ $t('auth_confirm.heading') }}</h1>
      </div>
    </template>

    <div class="space-y-4">
      <p v-if="loading" class="text-sm leading-6 text-slate-600">
        {{ $t('auth_confirm.verifying') }}
      </p>

      <UAlert
        v-if="errorMessage"
        color="error"
        variant="soft"
        :title="$t('auth_confirm.errorTitle')"
        :description="errorMessage"
      />

      <UAlert
        v-if="successMessage"
        color="success"
        variant="soft"
        :title="$t('auth_confirm.successTitle')"
        :description="successMessage"
      />

      <UButton to="/login" size="xl" block>
        {{ $t('auth_confirm.backToLogin') }}
      </UButton>
    </div>
  </UCard>
</template>
