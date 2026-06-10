<script setup lang="ts">
const route = useRoute()
const { t } = useI18n()
const { signIn, signUp } = useAuthActions()
const {
  getSignUpSuccessMessage,
  mapAuthError
} = useAuthFeedback()

const isSignUp = ref(false)
const email = ref('')
const password = ref('')
const pending = ref(false)
const errorMessage = ref('')
const successMessage = ref('')

async function handleSubmit() {
  pending.value = true
  errorMessage.value = ''
  successMessage.value = ''

  try {
    if (isSignUp.value) {
      const data = await signUp(email.value, password.value)

      if (data.session) {
        window.location.href = '/dashboard/history'
        return
      }

      successMessage.value = getSignUpSuccessMessage(Boolean(data.session))
    } else {
      await signIn(email.value, password.value)
      const target = (route.query.redirect as string) || '/dashboard/history'
      window.location.href = target
      return
    }
  } catch (error) {
    errorMessage.value = mapAuthError(error)
  } finally {
    pending.value = false
  }
}
</script>

<template>
  <UCard class="glass-panel rounded-[2rem]">
    <template #header>
      <div class="space-y-4">
        <span class="eyebrow">
          <UIcon name="i-lucide-user-round-check" />
          {{ $t('auth.badge') }}
        </span>
        <div>
          <h1 class="text-3xl font-semibold text-slate-900">{{ $t('auth.heading') }}</h1>
          <p class="mt-3 text-sm leading-6 text-slate-600">
            {{ $t('auth.description') }}
          </p>
        </div>
      </div>
    </template>

    <div class="space-y-4">
      <UAlert
        v-if="errorMessage"
        color="error"
        variant="soft"
        :title="$t('auth.errorTitle')"
        :description="errorMessage"
      />

      <UAlert
        v-if="successMessage"
        color="success"
        variant="soft"
        :title="$t('auth.successTitle')"
        :description="successMessage"
      />

      <form class="space-y-4" @submit.prevent="handleSubmit">
        <div class="space-y-2">
          <label class="text-sm font-medium text-slate-700" for="email">{{ $t('auth.emailLabel') }}</label>
          <UInput
            id="email"
            v-model="email"
            class="w-full"
            type="email"
            size="xl"
            :placeholder="$t('auth.emailPlaceholder')"
            required
          />
        </div>

        <div class="space-y-2">
          <label class="text-sm font-medium text-slate-700" for="password">{{ $t('auth.passwordLabel') }}</label>
          <UInput
            id="password"
            v-model="password"
            class="w-full"
            type="password"
            size="xl"
            :placeholder="$t('auth.passwordPlaceholder')"
            required
          />
        </div>

        <UButton
          type="submit"
          size="xl"
          block
          :loading="pending"
          :color="isSignUp ? 'success' : 'primary'"
        >
          {{ isSignUp ? $t('auth.signUpButton') : $t('auth.signInButton') }}
        </UButton>

        <div class="flex items-center justify-between">
          <UButton
            type="button"
            color="neutral"
            variant="ghost"
            size="sm"
            @click="isSignUp = !isSignUp"
          >
            {{ isSignUp ? $t('auth.toggleSignIn') : $t('auth.toggleSignUp') }}
          </UButton>
        </div>

        <p class="text-xs leading-6 text-slate-500">
          {{ isSignUp ? $t('auth.agreementSignUp') : $t('auth.agreementSignIn') }}
          <NuxtLink class="apple-link" to="/terms">{{ $t('auth.termsLink') }}</NuxtLink>
          {{ $t('auth.agreementAnd') }}
          <NuxtLink class="apple-link" to="/privacy-policy">{{ $t('auth.privacyLink') }}</NuxtLink>
        </p>
      </form>
    </div>
  </UCard>
</template>
