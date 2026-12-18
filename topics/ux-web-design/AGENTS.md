# Topic purpose

This folder (`topics/ux-web-design/` in the bbv-web-community monorepo, package
`ux-web-design`) is a Starlight site (Astro) holding the material for a web
community session on UX and web design with AI. Repository-wide rules, Vite+
usage and the root commands are in the root `AGENTS.md`.

- Content: `docs/content/docs/` (Markdown and MDX). Sections: `session/` (the
  talk, numbered 00 to 08), `experiment/` (prompts, rubric, results), `kit/`
  (starter kit overview), `references.md`. Sidebar labels and order come from
  each page's `sidebar` frontmatter.
- `experiment/` (topic root) holds the non-prose parts of the experiment:
  `new-run.sh`, the blank `starter/` app, the canonical `design-spec.md` (a
  DESIGN.md that is also rendered on the site) and `runs/`. The starter is
  excluded from formatting, linting and type checks. It must stay free of demo
  content.
- `kit/` holds the installable starter-kit files, which mirror a target
  monorepo. They are shown unchanged on the site (`kit/files`) and excluded from
  checks.
- `slides/` is a separate Slidev project (company slide template, own
  `package.json` and lockfile, not part of the site's toolchain). Sections live
  in `slides/pages/*.md`; every content slide carries a
  `<DeepDive to="session/..." label="..." />` link to the matching docs page.
  `pnpm slides:build` writes the deck to `public/slides/` (generated,
  git-ignored), which the site serves at `/slides/`. In Slidev pages, do not
  indent `<div>` or `</div>` lines that follow markdown lists, because the
  indentation makes them part of the list item. It is excluded from `vp check`;
  format it with `pnpm --dir slides format`.
- Experiment runs are created outside this repository (`experiment/new-run.sh`),
  so an agent in a run cannot read the session material.
- Keep each fact in one place and link to it. Mark opinions as "(opinion)".
  Check claims about third-party tools against the linked source.
- Links between pages are relative and end with a slash (`../tooling/`), so the
  site works under any base path.
- After editing, run `vp check --fix` from the repository root and `pnpm build`
  (or `pnpm build:all` when slides changed) in this folder.

## Development

When starting the dev server, use background mode:

```
astro dev --background
```

Manage the background server with `astro dev stop`, `astro dev status`, and
`astro dev logs`.

## Documentation

Full documentation: https://docs.astro.build

Consult these guides before working on related tasks:

- [Adding pages, dynamic routes, or middleware](https://docs.astro.build/en/guides/routing/)
- [Working with Astro components](https://docs.astro.build/en/basics/astro-components/)
- [Using React, Vue, Svelte, or other framework components](https://docs.astro.build/en/guides/framework-components/)
- [Adding or managing content](https://docs.astro.build/en/guides/content-collections/)
- [Adding styles or using Tailwind](https://docs.astro.build/en/guides/styling/)
- [Supporting multiple languages](https://docs.astro.build/en/guides/internationalization/)
