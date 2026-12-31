<script setup lang="ts">
const { user } = useAuth()
const { signOut } = useAuthActions()
const isSigningOut = ref(false)
const { locale, setLocale } = useI18n()
const { locales } = useI18n()

const languageLabel = computed(() => {
  const current = locales.value.find(l => l.code === locale.value)
  return current?.name ?? '中文'
})

const languageItems = computed(() =>
  locales.value.map(l => ({
    label: l.name,
    onSelect: () => setLocale(l.code),
  }))
)

async function handleSignOut() {
  isSigningOut.value = true
  try {
    await signOut()
    await navigateTo('/')
  } finally {
    isSigningOut.value = false
  }
}
</script>

<template>
  <div class="shell min-h-screen">
    <header class="site-header">
      <UContainer class="flex items-center justify-between gap-4 py-3">
        <NuxtLink class="flex items-center gap-3" to="/">
          <img class="brand-badge" src="/apple-touch-icon.png" width="36" height="36" alt="">
          <div class="space-y-0.5">
            <p class="text-[11px] font-medium tracking-[0.08em] text-slate-500">Ingredient Detective</p>
            <p class="text-sm font-semibold text-slate-900">{{ $t('home.title') }}</p>
          </div>
        </NuxtLink>

        <nav class="flex items-center gap-1 rounded-full border border-black/10 bg-white/85 p-1">
          <UButton to="/" variant="ghost" color="neutral" class="nav-pill">{{ $t('nav.home') }}</UButton>
          <UButton to="/download" variant="ghost" color="neutral" class="nav-pill">{{ $t('nav.download') }}</UButton>
          <UButton v-if="user" to="/dashboard/history" variant="ghost" color="neutral" class="nav-pill">{{ $t('nav.history') }}</UButton>

          <UDropdownMenu :items="languageItems">
            <UButton variant="ghost" color="neutral" class="nav-pill" icon="i-heroicons-language">
              {{ languageLabel }}
            </UButton>
          </UDropdownMenu>

          <UButton v-if="!user" to="/login" color="primary" class="rounded-full px-4">{{ $t('nav.login') }}</UButton>
          <UButton
            v-else
            :loading="isSigningOut"
            color="neutral"
            variant="soft"
            class="rounded-full px-4"
            @click="handleSignOut"
          >
            {{ $t('nav.signOut') }}
          </UButton>
        </nav>
      </UContainer>
    </header>

    <main>
      <slot />
    </main>

    <footer class="mt-16 border-t border-slate-200 bg-[#f7faf7]">
      <UContainer class="flex flex-col gap-4 py-7 text-sm text-slate-500">
        <div class="flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
          <p>{{ $t('footer.tagline') }}</p>
          <div class="flex items-center gap-2 text-xs">
            <span class="promo-chip">Nuxt</span>
            <span class="promo-chip">Postgres</span>
            <span class="promo-chip">OCR + AI</span>
          </div>
        </div>

        <div class="flex flex-wrap items-center gap-x-4 gap-y-2 text-sm">
          <NuxtLink class="apple-link" to="/privacy-policy">{{ $t('footer.privacy') }}</NuxtLink>
          <NuxtLink class="apple-link" to="/terms">{{ $t('footer.terms') }}</NuxtLink>
          <NuxtLink class="apple-link" to="/compliance">{{ $t('footer.compliance') }}</NuxtLink>
          <a class="apple-link" href="https://beian.miit.gov.cn/" target="_blank" rel="noopener">鲁ICP备2026019011号-1</a>
        </div>
      </UContainer>
    </footer>
  </div>
</template>
