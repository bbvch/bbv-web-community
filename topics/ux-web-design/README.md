# UX & Web Design with AI

Topic of the [bbv-web-community](../../README.md) monorepo (package
`ux-web-design`). Material, experiment and starter kit for our web community
session on **UX and web design in the age of AI**. The content is a
[Starlight](https://starlight.astro.build) site (Astro). Formatting, linting and
the pre-commit hook come from [Vite+](https://viteplus.dev) at the monorepo
root.

## Serve the docs

Run `vp install` once at the monorepo root. Then, in this folder:

```sh
pnpm dev          # docs with hot reload: http://localhost:4321
pnpm build        # static site in dist/ (without the slide deck)
pnpm preview      # serve the built site
```

From the monorepo root, use `vp run dev` or
`pnpm --filter ux-web-design <script>` instead. `vp check --fix` always runs at
the root and covers the whole repository. The deck, `kit/` and
`experiment/starter/` are excluded from it.

## Serve the slides

A 60-minute overview deck with a deep-dive link on every slide lives in
`slides/` ([Slidev](https://sli.dev), company template). It has its own lockfile
and is not part of the workspace install.

```sh
pnpm slides:install   # once
pnpm slides:dev       # present with hot reload: http://localhost:3030
pnpm slides:export    # PDF (ux-web-design-slides.pdf, git-ignored)
```

## Serve docs and slides together

The site serves the built deck at `/slides/`, and the deep-dive links in the
deck point back to the docs. To try both as they are linked:

```sh
pnpm build:all    # builds the deck into public/slides/, then the site into dist/
pnpm preview      # docs: http://localhost:4321/, deck: http://localhost:4321/slides/
```

`pnpm slides:build` builds only the deck. `pnpm dev` also serves a previously
built deck at `/slides/`, because it lands in `public/`.

## Where things are

| Path                 | What                                                                                         |
| -------------------- | -------------------------------------------------------------------------------------------- |
| `docs/content/docs/` | The site: `session/` (agenda and sections 01 to 08), `experiment/`, `kit/`, `references.md`  |
| `slides/`            | Slidev deck: `slides.md` plus `pages/` per section, `components/` (logo, deep-dive link)     |
| `experiment/`        | `new-run.sh`, blank `starter/` app, canonical `design-spec.md`, `runs/` (screenshots, notes) |
| `kit/`               | Installable UX/UI starter kit files for the Nx .NET/JS monorepo template                     |

## Status

- [x] Material drafted
- [x] Experiment executed (see `docs/content/docs/session/the-experiment.md`)
- [ ] Results recorded (copy the results template to
      `docs/content/docs/experiment/results.md`)
- [x] Session held

## Conventions

- Facts about third-party tools change quickly. Check every claim against the
  linked source before presenting it.
- Statements marked **(opinion)** are our own recommendations.
- Links between pages are relative and end with a slash, so the site works under
  any base path. Set `DOCS_SITE` and `DOCS_BASE_PATH` when serving under a
  subpath.
