<script setup lang="ts">
defineProps<{ to: string; label: string }>();
</script>

<template>
  <div class="absolute bottom-4 right-6 text-xs opacity-60">
    Deep dive:
    <a :href="`../${to}/`" target="_blank">{{ label }}</a>
  </div>
</template>
