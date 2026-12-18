# Topic purpose

This folder (`topics/vite-plus/` in the bbv-web-community monorepo, package
`vite-plus`) holds the Slidev deck for the web community session on Vite+.
Repository-wide rules, Vite+ usage and the root commands are in the root
`AGENTS.md`.

- Unlike the UX & web design deck, this topic is a normal workspace package: the
  Slidev dependencies are installed by `vp install` at the root and live in the
  root lockfile.
- `slides.md` is the entry point and includes `pages/vite-plus.md` through
  `src:`. Add further decks as `pages/<name>.md` and register them in
  `slides.md`. Images go to `pages/assets/` and are referenced relative to the
  deck (`./assets/...`).
- `slides.md` and `pages/**` are formatted with Prettier and
  `prettier-plugin-slidev` (`proseWrap: always`, single quotes), not with oxfmt.
  They are in `IGNORED` in the root `vite.config.ts`. Run `pnpm format` in this
  folder after editing them.
- In Slidev pages, do not indent `<div>` or `</div>` lines that follow markdown
  lists, because the indentation makes them part of the list item.
- Facts about Vite+ change quickly. Check claims against the linked source
  (https://viteplus.dev/guide/). Mark opinions as "(opinion)".
- After editing, run `vp check --fix` from the repository root, then
  `pnpm build` and `pnpm format` in this folder.
- `playwright-chromium` is installed without its browser download (build scripts
  are denied in `pnpm-workspace.yaml`). `pnpm export` needs
  `pnpm exec playwright install chromium` first.
