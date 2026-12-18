# bbv web community

All artifacts of the web community at bbv in one place: one folder per topic,
set up as a [Vite+](https://viteplus.dev) monorepo (pnpm workspace).

## Topics

| Topic                                    | What                                                                               |
| ---------------------------------------- | ---------------------------------------------------------------------------------- |
| [`ux-web-design`](topics/ux-web-design/) | UX and web design with AI: Starlight site, Slidev deck, experiment and starter kit |
| [`vite-plus`](topics/vite-plus/)         | Vite+, the unified toolchain for the web: Slidev deck                              |

## Layout

| Path                  | What                                                                    |
| --------------------- | ----------------------------------------------------------------------- |
| `topics/<name>/`      | One topic, each a workspace package with its own README and AGENTS.md   |
| `vite.config.ts`      | Format, lint, type-check, staged hook and task cache for the whole repo |
| `pnpm-workspace.yaml` | Workspace packages (`topics/*`) and the shared dependency catalog       |
| `AGENTS.md`           | Rules for coding agents working in this repository                      |

## Getting started

Requirements: Node.js (version in `.nvmrc`) and the
[Vite+](https://viteplus.dev) CLI (`vp`). pnpm is downloaded automatically at
the version pinned in `package.json`.

```bash
vp install          # install dependencies
vp run dev          # dev server of the UX & web design site
vp check --fix      # format, lint, type-check (also runs as pre-commit hook)
vp run build        # build every package
vp run ready        # check and build
```

`vp build` is Vite's built-in command and does not work at the root. Use
`vp run build`.

Run a script of a single topic with `pnpm --filter <package> <script>`, for
example `pnpm --filter ux-web-design build:all`. Each topic's README lists its
own commands.

## Tooling

- Formatting and linting: `@froko/oxfmt-config` and `@froko/oxlint-config`,
  configured in `vite.config.ts`. Generated or vendored paths are listed in
  `IGNORED` there.
- One lockfile (`pnpm-lock.yaml`) for the workspace. Sub-projects with their own
  lockfile, such as the slide deck of `ux-web-design`, are installed separately.

## Adding a topic

Ask your coding agent to use the `new-topic` skill, or do it by hand:

1. Create `topics/<name>/` with a `package.json` (`"private": true`) that has
   `dev` and `build` scripts. The workspace picks it up automatically.
2. Add paths that must not be formatted or linted to `IGNORED` in
   `vite.config.ts`.
3. Add a `README.md` and an `AGENTS.md` to the topic and list it above.
