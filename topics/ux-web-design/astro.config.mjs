import starlight from '@astrojs/starlight'
// @ts-check
import { defineConfig } from 'astro/config'

// https://astro.build/config
export default defineConfig({
  srcDir: './docs',
  site: process.env.DOCS_SITE || undefined,
  base: process.env.DOCS_BASE_PATH || undefined,
  integrations: [
    starlight({
      title: 'UX & Web Design with AI',
      description: 'Web community session: UX and web design in the age of AI.',
      sidebar: [
        {
          label: 'Session',
          items: [{ autogenerate: { directory: 'session' } }],
        },
        {
          label: 'Experiment',
          items: [{ autogenerate: { directory: 'experiment' } }],
        },
        {
          label: 'Starter kit',
          items: [{ autogenerate: { directory: 'kit' } }],
        },
        { label: 'References', link: 'references/' },
      ],
    }),
  ],
})
