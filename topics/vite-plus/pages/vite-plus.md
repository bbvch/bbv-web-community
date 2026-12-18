---
layout: intro
---

# Vite+

The unified toolchain for the web

<div class="mt-8 opacity-70">bbv Web Community · December 2026</div>

---
layout: section
---

# 1 · Mental model

---
layout: two-cols
---

# One tool instead of ten

Runtime, package manager, dev server, tests, linter, formatter, library build,
task runner, git hooks – each with its own config, CLI and upgrade guide.

<v-click>

…and they drift: linter vs formatter, CI vs local, repo A two majors behind repo
B.

</v-click>

::right::

<div class="pl-8 mt-18">

### Vite+ is…

A **single entry point**, built by the Vite, Vitest, Rolldown and Oxc teams
(VoidZero). 1.0 since Sep 2026, MIT.

### …not

<v-clicks>

- a framework
- a package manager
- a replacement for Vite

</v-clicks>

</div>

---

# The mental model

<div class="grid gap-2 mt-6 text-center">

<v-click>

<div class="rounded-lg p-3 bg-blue-500/15 border border-blue-500/60">
  <div class="text-xl font-bold"><code>vp</code> &nbsp;·&nbsp; one CLI</div>
  <div class="text-sm opacity-70">create · dev · check · test · build · pack · run · env – same verbs in every repo</div>
</div>

</v-click>
<v-click>

<div class="rounded-lg p-3 bg-purple-500/15 border border-purple-500/60">
  <div class="text-xl font-bold"><code>vite.config.ts</code> &nbsp;·&nbsp; one config</div>
  <div class="text-sm opacity-70">lint · fmt · test · pack · run · staged · create – all as blocks in one file</div>
</div>

</v-click>
<v-click>

<div class="rounded-lg p-3 bg-orange-500/15 border border-orange-500/60">
  <div class="text-xl font-bold"><code>vite-plus</code> &nbsp;·&nbsp; one dependency, one version</div>
  <div class="grid grid-cols-5 gap-2 mt-2 text-sm">
    <div class="rounded p-1 bg-orange-500/20">Vite + Rolldown</div>
    <div class="rounded p-1 bg-orange-500/20">Vitest</div>
    <div class="rounded p-1 bg-orange-500/20">Oxlint + Oxfmt</div>
    <div class="rounded p-1 bg-orange-500/20">tsdown</div>
    <div class="rounded p-1 bg-orange-500/20">Vite Task</div>
  </div>
</div>

</v-click>
<v-click>

<div class="rounded-lg p-3 bg-green-500/15 border border-green-500/60">
  <div class="text-xl font-bold">Node.js + package manager &nbsp;·&nbsp; managed by <code>vp env</code></div>
  <div class="text-sm opacity-70">npm · pnpm · yarn · bun – the right version for every project</div>
</div>

</v-click>
</div>

---
layout: two-cols
---

# Principles

<v-clicks>

- **One entry point** – for colleagues _and_ coding agents
- **One config** – `vite.config.ts`; `.oxlintrc.json` & co. are ignored
- **One version** – upgrades are tested as a unit
- **Rust speed, JS ergonomics** – config and plugins stay in JS
- **No lock-in** – your Vite plugins and package manager keep working

</v-clicks>

::right::

<div class="pl-8 mt-18">

### Honest trade-offs

<v-clicks>

- Opinionated: config lives in one place
- Not every ESLint plugin has a Rust twin (JS plugins bridge the gap)
- Oxfmt ≈ 99 % Prettier-identical
- Global shims manage Node – `vp env off` / `vp implode` are the exits
- 1.0 is < 3 months old; Husky isn't auto-migrated

</v-clicks>

</div>

---
layout: section
---

# 2 · The tools

---
layout: two-cols
---

# Oxlint

Fast ESLint replacement.

- **50–100×** faster, 750+ ESLint-compatible rules
- **Type-aware** rules via `tsrs`
- **JS plugins** for the long tail
- Config in the `lint` block

::right::

<div class="pl-4 mt-18">

```ts
export default defineConfig({
  lint: {
    options: {
      typeAware: true,
      typeCheck: true,
    },
    rules: {
      'import/no-cycle': 'error',
    },
  },
});
```

</div>

---
layout: two-cols
---

# Oxfmt

Drop-in Prettier replacement.

- **≈ 30×** faster; ≈ 99 % identical output
- Built in: import sorting, Tailwind class sorting, `package.json` sorting
- Same option names, in the `fmt` block

::right::

<div class="pl-4 mt-18">

```ts
export default defineConfig({
  fmt: {
    semi: false,
    singleQuote: true,
    sortImports: { order: 'asc' },
  },
});
```

</div>

---
zoom: 0.9
---

# `vp check` & the rest of the stack

```bash
vp check                 # format + lint + type-check, one pass
vp check --fix           # …and apply safe fixes
```

```text
$ vp check
error: Lint or type issues found
  x eslint(no-debugger): `debugger` statement is not allowed
  ! typescript(no-explicit-any): Unexpected `any`. Specify a different type.
Found 2 errors and 2 warnings in 3 files (160ms, 12 threads)
```

| Command               | Tool              | Note                                                 |
| --------------------- | ----------------- | ---------------------------------------------------- |
| `vp dev` / `vp build` | Vite 8 + Rolldown | your Vite config and plugins keep working            |
| `vp test`             | Vitest 5          | one-shot by default, `vp test watch`                 |
| `vp pack`             | tsdown            | libraries: `.d.ts`, ESM/CJS, executables             |
| `vp run`              | Vite Task         | cached scripts: `0/2 hits` → `2/2 hits, 707ms saved` |

---
layout: section
---

# 3 · Setup guide

---
zoom: 0.9
---

# Install & start

```bash
curl -fsSL https://vite.plus | bash       # Windows: irm https://vite.plus/ps1 | iex
vp help                                   # in a new shell
```

<div class="grid grid-cols-2 gap-8">
<div>

### New project

```bash
vp create                    # interactive
vp create vite:application
vp create vite:library
vp create vite -- --template react-ts
```

</div>
<div>

### Existing project

```bash
vp migrate
vp install && vp check && vp test && vp build
```

Needs Vite 7+ / Vitest 4+, run from the workspace root.

</div>
</div>

<div class="text-sm opacity-70 mt-2">

No global install: `pnpm create vite-plus`. Not for you: `vp env off`,
`vp implode`.

</div>

---
zoom: 0.9
---

# The one config

```ts
import { defineConfig } from 'vite-plus';

export default defineConfig({
  // vp dev / vp build
  plugins: [],
  // vp lint / vp check
  lint: { options: { typeAware: true, typeCheck: true } },
  // vp fmt / vp check
  fmt: { singleQuote: true },
  // vp test
  test: { include: ['src/**/*.test.ts'] },
  // vp pack
  pack: { dts: true, format: ['esm', 'cjs'] },
  // vp run
  run: { tasks: {} },
  // vp staged
  staged: { '*': 'vp check --fix' },
  // vp create
  create: { defaultTemplate: '@your-org' },
});
```

<v-click>

**Built-ins win:** `vp dev` always starts Vite – use `vp run dev` for _your_
script.

</v-click>

---
zoom: 0.9
---

# Pin, hook, ship

```bash
vp env pin lts pnpm@10     # commit the runtime + package manager pin
vp config                  # git hooks → .vite-hooks/pre-commit runs `vp staged`
```

```yaml
# .github/workflows/ci.yml
- uses: voidzero-dev/setup-vp@<exact-version>
  with: { node-version: '24', cache: true }
- run: vp check
- run: vp test
- run: vp build
```

<v-clicks>

- Editors: VS Code _Vite Plus Extension Pack_ (Oxc + Vitest), `oxc-zed`, Oxc for
  JetBrains
- `vp create` / `vp migrate --agent <name>` write agent instructions
  (`AGENTS.md`)
- CI also for GitLab, Azure Pipelines, CircleCI – pin an exact `setup-vp`
  version

</v-clicks>

---
layout: section
---

# 4 · CLI reference

---
zoom: 0.8
---

# Everyday commands

| Command                                               | What it does                                                     |
| ----------------------------------------------------- | ---------------------------------------------------------------- |
| `vp create` / `vp migrate`                            | New project / move an existing one onto Vite+                    |
| `vp install` `add` `remove` `update` `why` `outdated` | Package management via the project's package manager             |
| `vp dev` · `vp build` · `vp preview`                  | Dev server · production app build · preview                      |
| `vp check` · `lint` · `fmt`                           | Format + lint + type-check · Oxlint · Oxfmt (`--fix`, `--check`) |
| `vp test [watch]`                                     | Vitest – one-shot by default                                     |
| `vp pack`                                             | Library build with tsdown                                        |
| `vp run <task>` (`vpr`)                               | Scripts & tasks with caching                                     |
| `vp exec` · `vp dlx` (`vpx`)                          | Local binary · one-off package binary                            |
| `vp config` · `hooks` · `staged`                      | Git hooks and staged-file checks                                 |
| `vp toolchain` · `upgrade` · `implode`                | Tool versions · update `vp` · remove everything                  |

---
layout: two-cols
---

# `vp run`

```bash
vp run build                 # current package
vp run @my/app#build         # specific package
vp run -r build              # all, dependency order
vp run -t @my/app#build      # app + its deps
vp run --filter "@my/*" test
vp run --cache build         # cache a script
vp run --dry-run -r build    # preview
vp run -vv build             # why a miss?
```

Options go **before** the task name.

::right::

<div class="pl-4">

# `vp env`

```bash
vp env pin lts               # pin in project
vp env default node@24       # global default
vp env use 20                # this shell
vp env install | clean
vp env current [--json]
vp env doctor                # diagnose
vp env on | off              # managed mode
```

Reads `.nvmrc`, `.node-version`, `engines.node` – replaces nvm / fnm.

</div>

---

# Gotchas

<v-clicks>

- **`vp dev` ≠ `vp run dev`** – built-ins can't be overridden by scripts
- **`vp create` template options after `--`** –
  `vp create vite -- --template react-ts`
- **`vp run` needs no `--`** – it would be passed on to your script
- **`vp check` flags before paths**; it always uses the **workspace-root**
  config
- **`vp test` doesn't watch** – use `vp test watch`
- **Monorepos** – `vp migrate` runs from the workspace root

</v-clicks>

---
layout: section
---

# 5 · Community

---
layout: two-cols
---

# A few examples

`vp create` runs any template and migrates the result to Vite+.

### Templates

- `create-better-t-stack` – type-safe TS scaffolder
- `mugnavo/cove` – TanStack Start, Better Auth, Drizzle
- `laravel/react-starter-kit` – Laravel + React
- `@pauldvlp/create` – org picker via `vp create @pauldvlp`

::right::

<div class="pl-8 mt-18">

### Plugins & tooling

- `voidzero-dev/setup-vp` – CI setup
- `@vitejs/devtools` – task graph & cache misses
- `eslint-plugin-oxlint` – migrate from ESLint gradually
- `oxlint-tailwindcss` – Tailwind lint rules for Oxlint

Your existing **Vite plugins keep working**.

</div>

---
zoom: 0.9
---

# Finding more on GitHub

```text
# Topic page – sort by "Most stars"
github.com/topics/vite-plus

# Repository search
topic:vite-plus
topic:vite-plus template

# Code search: who uses Vite+?
"vite-plus" path:package.json
"vite-plus" path:vite.config.ts
```

<v-clicks>

- **Dependents** of `voidzero-dev/vite-plus` – Insights → Dependency graph →
  Dependents
- **`ubugeeei-prod/awesome-vite-plus`** – curated list of popular projects
- **Org templates** – search npm for `vp-create` (they ship as `@org/create`)
- Check **activity & stars** – Vite+ is young, many templates are small

</v-clicks>

---
layout: section
---

# 6 · Bonus: `@froko/create`

---
layout: two-cols
---

# shared-configs

My configs, published to npm:

- Prettier, ESLint, Renovate
- **`@froko/oxfmt-config`**, **`@froko/oxlint-config`**
- **`@froko/create`** – Vite+ templates

```bash
vp create @froko:app
```

::right::

<div class="pl-4 mt-14">

```ts
// template vite.config.ts
import oxfmtConfig from '@froko/oxfmt-config';
import oxlintConfig from '@froko/oxlint-config';
import { defineConfig } from 'vite-plus';

export default defineConfig({
  fmt: { ...oxfmtConfig },
  lint: {
    ...oxlintConfig,
    options: { typeAware: true, typeCheck: true },
  },
});
```

</div>

---
zoom: 0.9
---

# Existing & framework projects

```bash
vp create vite -- my-app --template react-ts
cd my-app && pnpm dlx @froko/create
vp install && vp check --fix
```

```text
- vite.config: use @froko/oxfmt-config in `fmt`
- vite.config: use @froko/oxlint-config in `lint`   (merged with the framework's rules)
- package.json: add @froko/oxfmt-config, @froko/oxlint-config
- .gitignore: update · .gitattributes / .editorconfig: create
```

Safe to run twice · `--dry-run` · `--install` · `--no-dotfiles` · no
framework-specific templates to maintain.

---
zoom: 0.9
---

# How it's built

```json
{
  "name": "@froko/create",
  "bin": { "create": "bin/index.js" },
  "createConfig": {
    "templates": [
      {
        "name": "app",
        "description": "Vanilla TypeScript app",
        "template": "./templates/app"
      }
    ]
  }
}
```

- `createConfig.templates` → `vp create @froko`
- `bin` → `pnpm dlx @froko/create` for existing projects
- Plain Node.js, `node --test`, released with Nx
- Adding a template = one folder + one manifest entry

<div class="mt-4">

`npm: @froko/create` · `github.com/froko/shared-configs`

</div>

---
layout: center
---

# Takeaways

<v-clicks>

- **One CLI, one config, one dependency**
- **Rust speed, JavaScript ergonomics**
- **Adopt gradually** – `vp migrate`, with `vp env off` / `vp implode` as exits
- **Team-ready** – org templates, `setup-vp`, hooks, agent instructions

</v-clicks>

<div class="mt-8 text-sm opacity-70">

viteplus.dev · github.com/voidzero-dev/vite-plus · oxc.rs ·
github.com/froko/shared-configs

</div>
