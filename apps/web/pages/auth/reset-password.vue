<script setup lang="ts">
const { t } = useI18n()
useSeoMeta({
  title: t('auth.resetPasswordSeoTitle')
})
</script>

<template>
  <UContainer class="py-16 sm:py-24">
    <div class="mx-auto max-w-xl">
      <AuthResetPasswordCard />
    </div>
  </UContainer>
</template>
