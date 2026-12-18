---
name: new-topic
description: >-
  Add a new community topic to the bbv-web-community monorepo: scaffold
  topics/<name>/ as a workspace package, wire it into the root tooling and docs,
  and verify it. Use when the user asks to add, create or start a new topic,
  session or workshop folder in this repository.
---

# New topic

Adds `topics/<name>/` and everything around it. The checklist in the root
`AGENTS.md` ("Adding a topic") is the source of truth. Follow it, and use this
skill for the details.

## 1. Gather input

Ask only for what is missing:

- **name**: kebab-case folder and package name, for example `ai-testing`.
- **title** and a **one-sentence description** for the READMEs.
- **kind**: `plain` (documents, slides, scripts, no build) or `site` (Astro /
  Starlight, like `topics/ux-web-design/`).

Stop if `topics/<name>/` already exists.

## 2. Scaffold the package

Create `topics/<name>/package.json`:

```json
{
  "name": "<name>",
  "version": "0.0.1",
  "private": true,
  "type": "module",
  "scripts": {
    "dev": "<command or: echo 'no dev server'>",
    "build": "<command or: echo 'nothing to build'>"
  }
}
```

- `dev` and `build` must exist so `vp run dev` and `vp run -r build` cover the
  topic. For a `plain` topic use `echo` placeholders.
- For a `site` topic, copy `astro.config.mjs` (with `srcDir: "./docs"`),
  `tsconfig.json`, `.gitignore` and the `docs/` skeleton (`content.config.ts`,
  `env.d.ts`, `content/docs/index.mdx`) from `topics/ux-web-design/`, then adapt
  title and sidebar. Add `astro`, `@astrojs/starlight` and `sharp` with the same
  version ranges. Use `pnpm add` inside the topic folder, never a second
  lockfile.
- A sub-project with its own lockfile (like the Slidev deck) is not part of the
  workspace. Only create one if the user asks.

## 3. Topic docs

- `README.md`: title, description, a section on how to serve it locally (docs,
  slides or whatever the topic has: commands in the topic folder and from the
  root with `pnpm --filter <name> <script>`, plus the URL), and a "Where things
  are" table. Link back with `[bbv-web-community](../../README.md)`.
- `AGENTS.md`: start with `# Topic purpose`, say that repository-wide rules and
  Vite+ usage are in the root `AGENTS.md`, then list the topic's own conventions
  and what to run after editing. Do not copy the Vite+ block.

Keep each fact in one place. Link to the root files instead of repeating them.

## 4. Root wiring

1. `vite.config.ts`: add every path that must not be formatted or linted
   (generated output, vendored files, sub-projects) to `IGNORED`, as a full path
   from the repository root. Skip this if there is nothing to ignore.
2. Root `README.md`: add a row to the "Topics" table. Do not add topic commands
   there, they belong in the topic README.
3. Root `AGENTS.md`: add the topic to the "Topics so far" list.
4. Do not touch `pnpm-workspace.yaml`. `topics/*` already covers the new folder.
5. The repository deliberately has no GitHub Pages deployment or publishing
   workflow. Do not add one. The topic README explains how to serve it locally.

## 5. Verify

Run from the repository root and fix what fails:

```bash
vp install
vp check --fix
vp run build
```

Report the created files and anything that needs a decision. Do not commit
unless asked.
