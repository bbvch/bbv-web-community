import oxfmtConfig from '@froko/oxfmt-config'
import oxlintConfig from '@froko/oxlint-config'
import { defineConfig, mergeConfig } from 'vite-plus'

const IGNORED = [
  'topics/ux-web-design/experiment/starter/**',
  'topics/ux-web-design/kit/**',
  'topics/ux-web-design/slides/**',
  'topics/ux-web-design/public/slides/**',
  'topics/vite-plus/slides.md',
  'topics/vite-plus/pages/**',
]

export default defineConfig({
  staged: {
    '*': 'vp check --fix',
  },
  fmt: mergeConfig(oxfmtConfig, {
    ignorePatterns: IGNORED,
  }),
  lint: mergeConfig(oxlintConfig, {
    ignorePatterns: IGNORED,
    options: { typeAware: true, typeCheck: true },
    jsPlugins: [{ name: 'vite-plus', specifier: 'vite-plus/oxlint-plugin' }],
    rules: {
      'vite-plus/prefer-vite-plus-imports': 'error',
    },
  }),
  run: {
    cache: true,
  },
})
