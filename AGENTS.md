# Repository purpose

`bbv-web-community` holds all artifacts of the web community at bbv. It is a
[Vite+](https://viteplus.dev) monorepo (pnpm workspace) with one folder per
community topic.

- `topics/<name>/` is one topic and one workspace package (`pnpm-workspace.yaml`
  picks up `topics/*`). Topic-specific rules live in that folder's `AGENTS.md`.
  Read it before working in a topic.
- Topics so far: `topics/ux-web-design/` (UX and web design with AI: Starlight
  site, Slidev deck, experiment, starter kit), `topics/vite-plus/` (Vite+, the
  unified toolchain for the web: Slidev deck).
- Root tooling: `vite.config.ts` (format, lint, type-check, staged hook, task
  cache), `.nvmrc`, `pnpm-lock.yaml` (single lockfile for the workspace).
- Formatting and linting use the shared `@froko/oxfmt-config` and
  `@froko/oxlint-config`. Paths that must not be formatted or linted (generated
  output, vendored files, separate sub-projects) go into `IGNORED` in
  `vite.config.ts`, with the full path from the repository root.
- A sub-project with its own lockfile (such as the Slidev deck in
  `topics/ux-web-design/slides/`) is not part of the workspace. Install and
  build it explicitly from its topic's scripts.
- Keep each fact in one place and link to it. Do not copy topic details into the
  root files.

## Commands

Run them from the repository root.

- `vp install`: install dependencies. Run it after pulling.
- `vp check --fix`: format, lint and type-check the whole repository. Run it
  after editing and before committing. The pre-commit hook runs `vp staged`.
- `vp run build`: build every package (`vp run -r build`). `vp build` is Vite's
  built-in command and does not work at the root, because no package is a plain
  Vite app. Use `vp run build` instead.
- `vp run dev`: dev server of the UX & web design site.
- `vp run ready`: `vp check` plus a full build.
- `pnpm --filter <package> <script>` runs a script of one topic, for example
  `pnpm --filter ux-web-design build:all`.

## Adding a topic

Use the `new-topic` skill (`.claude/skills/new-topic/`), which does these steps:

1. Create `topics/<name>/` with a `package.json` (`"private": true`) and give it
   `dev` and `build` scripts, so `vp run -r build` covers it.
2. Add its non-source paths to `IGNORED` in `vite.config.ts`.
3. Add an `AGENTS.md` and a `README.md` to the topic folder, and list the topic
   in the root `README.md` and in this file.

<!--VITE PLUS START-->

# Using Vite+, the Unified Toolchain for the Web

This project is using Vite+, a unified toolchain built on top of Vite, Rolldown,
Vitest, tsdown, Oxlint, Oxfmt, and Vite Task. Vite+ wraps runtime management,
package management, and frontend tooling in a single global CLI called `vp`.
Vite+ is distinct from Vite, and it invokes Vite through `vp dev` and
`vp build`. Run `vp help` to print a list of commands and `vp <command> --help`
for information about a specific command.

Docs are local at `node_modules/vite-plus/docs` or online at
https://viteplus.dev/guide/.

## Built-in Commands vs Scripts

`vp <name>` runs a built-in command. `vp run <name>` runs a `package.json`
script or a `vite.config.ts` task. Scripts cannot overwrite built-ins, so
`vp dev` and `vp run dev` may do different things. Check `package.json` and
`vite.config.ts` first, and run `vp run <name>` when the project defines a
script or task with that name.

## Imports

Import `defineConfig` from `vite-plus` in `vite.config.ts`. Import test APIs
from `vite-plus/test`, for example
`import { describe, expect, it } from 'vite-plus/test'`, not from `vitest`. A
single `vite-plus` install provides them.

## Running Scripts

Run TypeScript and JavaScript files with `vpx <file>`, for example
`vpx ./scripts/seed.ts --dry-run`. It handles enums, decorators, JSX, and
tsconfig `paths`, so do not add `tsx` or `ts-node` to run scripts.
`vpx --watch <file>` reruns the file when a file it uses changes, in place of
`tsx watch`. `vp node <file>` runs plain Node.js.

## Tool Versions

Run `vp toolchain` to show versions and relationships in the active Vite+
release. Add a tool name to select part of the graph. For example, run
`vp toolchain vite`. Use `--global` to ignore the local `vite-plus` package. Use
`vp why <package>` to show the package-manager dependency graph.

## Review Checklist

- [ ] Run `vp install` after pulling remote changes and before getting started.
- [ ] Run `vp check` and `vp test` to format, lint, type check and test changes.
- [ ] Check if there are `vite.config.ts` tasks or `package.json` scripts
      necessary for validation, run via `vp run <script>`.
- [ ] If setup, runtime, or package-manager behavior looks wrong, run
      `vp env doctor` and include its output when asking for help.

<!--VITE PLUS END-->
