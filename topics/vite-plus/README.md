# Vite+

Topic of the [bbv-web-community](../../README.md) monorepo (package
`vite-plus`). Slide deck for our web community session on
[Vite+](https://viteplus.dev), the unified toolchain for the web: mental model,
the commands, configuration and migration. The deck is a
[Slidev](https://sli.dev) presentation with the company template.

## Serve the slides

Run `vp install` once at the monorepo root. Then, in this folder:

```sh
pnpm dev          # present with hot reload: http://localhost:3030
pnpm build        # static deck in dist/
pnpm preview      # serve the built deck: http://localhost:4173
pnpm export       # PDF (vite-plus-slides.pdf, git-ignored)
```

From the monorepo root, use `pnpm --filter vite-plus <script>` instead.

`pnpm export` needs a browser. Install it once with
`pnpm exec playwright install chromium`.

## Where things are

| Path          | What                                                                    |
| ------------- | ----------------------------------------------------------------------- |
| `slides.md`   | Entry point: headmatter, includes `pages/vite-plus.md`                  |
| `pages/`      | The deck content (`vite-plus.md`)                                       |
| `components/` | Company logo components, used by `global-top.vue`                       |
| `style.css`   | Global slide styles                                                     |
| `.prettierrc` | Prettier with `prettier-plugin-slidev` formats `slides.md` and `pages/` |

## Conventions

- Facts about Vite+ change quickly. Check every claim against the
  [Vite+ docs](https://viteplus.dev/guide/) before presenting it.
- The deck is formatted with Prettier, not with the monorepo's `vp check`. Run
  `pnpm format` in this folder after editing.
