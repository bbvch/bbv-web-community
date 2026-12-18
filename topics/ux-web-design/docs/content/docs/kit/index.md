---
title: 'UX/UI starter kit'
description:
  'Drop-in files for the Nx .NET/JS monorepo template: design spec, UX brief,
  skills, docs pages.'
sidebar:
  label: 'Overview'
  order: 0
---

Drop-in files that give a project made from
[`froko/nx-dotnet-monorepo`](https://github.com/froko/nx-dotnet-monorepo) a
place for UX/UI documentation, a design spec that AI assistants read, and two
skills to review and maintain them. The folder structure mirrors the monorepo,
so most files are copied to the same relative path.

Concept and rationale:
[Where UX/UI documentation lives in a project](../session/ux-docs-in-a-project/)
(session section 08).

> Status: **draft, not yet tried in a generated project.** Placeholders are
> written as `<like this>`. The Nx wiring below is a sketch. Verify it in the
> target repository.

## What is in the kit

| Kit file                                             | Copy to (same path)      | Purpose                                                                            |
| ---------------------------------------------------- | ------------------------ | ---------------------------------------------------------------------------------- |
| `apps/web/DESIGN.md`                                 | yes                      | Design spec in the DESIGN.md format: tokens (YAML) plus rationale                  |
| `apps/web/ux-brief.md`                               | yes                      | Users, top tasks, principles, cost of error, states, targets                       |
| `apps/web/AGENTS.md`                                 | yes                      | Instructions for AI assistants working on the web app                              |
| `AGENTS.snippet.md`                                  | append to `AGENTS.md`    | Short UX/UI section for the root `AGENTS.md`                                       |
| `.claude/skills/ux-review/SKILL.md`                  | yes                      | Evidence-based review of UI changes                                                |
| `.claude/skills/design-spec-sync/SKILL.md`           | yes                      | Drift check between spec, tokens, components and docs (UI sibling of `arc42-sync`) |
| `docs/src/content/docs/concepts/ux/*.md`             | yes                      | Concept pages: design language, accessibility, UI states                           |
| `docs/src/content/docs/guides/ux-review.md`          | yes                      | Human review checklist                                                             |
| `docs/src/content/docs/guides/ai-assisted-ui.md`     | yes                      | Working agreement for AI-assisted UI work                                          |
| `docs/src/content/docs/references/design-sources.md` | yes                      | Register of design artefacts outside git and which one is authoritative            |
| `docs/arc42-ux-additions.md`                         | no (read and paste)      | Text blocks for arc42 chapters 01, 02, 04, 05, 08, 09, 10, 11, 12                  |
| `.github/pull_request_template.md`                   | yes, merge if one exists | UX checklist for pull requests                                                     |

Not in the kit, because they are third-party or project-specific: the
`frontend-design` skill, the frontend app itself (`apps/web` source), `libs/ui`
and `libs/design-tokens`.

## Install

From the root of the target monorepo, with this repository checked out next to
it:

```sh
KIT=../ux-web-design/kit
cp -R $KIT/apps/web/. apps/web/              # or the name of your frontend app
cp -R $KIT/.claude/skills/. .claude/skills/
cp -R $KIT/docs/src/content/docs/. docs/src/content/docs/
cat $KIT/AGENTS.snippet.md >> AGENTS.md
mkdir -p .github && cp -n $KIT/.github/pull_request_template.md .github/   # -n: do not overwrite
```

If the frontend app is not called `web`, rename the folder and search the copied
files for `apps/web`.

Then, in this order:

1. **Pin and install the Anthropic skill** (third-party instructions, read them
   first):
   ```sh
   git clone https://github.com/anthropics/skills /tmp/anthropic-skills
   git -C /tmp/anthropic-skills checkout <commit>      # record this hash
   cp -R /tmp/anthropic-skills/skills/frontend-design .claude/skills/frontend-design
   ```
   Put the commit hash into `docs/src/content/docs/guides/ai-assisted-ui.md`.
2. **Fill in the spec with the customer.** `ux-brief.md` first (users and
   tasks), then `DESIGN.md`. Delete every `<placeholder>` and the template
   comment. Lint: `npx @google/design.md lint apps/web/DESIGN.md`.
3. **Fill in the docs.** Paste the relevant blocks from
   `docs/arc42-ux-additions.md` into the arc42 chapters, then delete that file.
   Complete `references/design-sources.md`.
4. **Fix the links.** Replace `<owner>/<repo>` in the concept pages. Check the
   sidebar: the template's `astro.config.mjs` autogenerates `concepts/`,
   `guides/` and `references/`, so the new pages should appear without changes.
   Run `nx build docs`.
5. **Wire the checks** (below).
6. **Commit** with a conventional commit message, for example
   `docs: add UX/UI documentation and design spec`. The template lints PR titles
   and drives releases from them.

## Wire into Nx and CI (sketch, unverified)

The template registers `apps/*`, `libs/*` and `docs` in `pnpm-workspace.yaml`
and defines target defaults for `format`, `lint`, `build` and `test` in
`nx.json`. Its only Nx plugin is `@nx/dotnet`. The `docs` project has both a
`package.json` and a `project.json`. A frontend project could follow the same
pattern. Note that the template's `.prettierignore` excludes `apps`, `libs` and
`docs`, so the frontend needs its own formatter configuration.

Sketch of `apps/web/project.json` additions:

```json
{
  "name": "web",
  "targets": {
    "design-lint": {
      "executor": "nx:run-commands",
      "options": {
        "command": "npx @google/design.md lint DESIGN.md",
        "cwd": "{projectRoot}"
      },
      "cache": true,
      "inputs": ["{projectRoot}/DESIGN.md"]
    },
    "a11y": {
      "executor": "nx:run-commands",
      "options": {
        "command": "<run your axe/Playwright suite>",
        "cwd": "{projectRoot}"
      }
    }
  }
}
```

To check, in the target repository:

- `nx show project web` lists the targets and whether `lint`, `format`, `build`
  and `test` exist, so that `pnpm all` covers the frontend.
- Add `design-lint` and `a11y` to the `lint,build,test` lists in the root
  `package.json` scripts (`affected`, `all`) or to the CI workflow, whichever
  the team prefers.
- Consider Lighthouse CI against a preview build for the performance budgets in
  `ux-brief.md`.

## Adapt to the customer's situation

| Customer situation            | What to change                                                                                                                                                         |
| ----------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **A. Has UX specialists**     | Keep `DESIGN.md` thin: pointer to their files, implementation notes, tokens exported from their design tool. Declare their files authoritative in `design-sources.md`. |
| **B. Has a design system**    | Import their tokens into `DESIGN.md`. `libs/ui` wraps their components. Do not add own visual rules.                                                                   |
| **C. Component library only** | `DESIGN.md` states the library and our usage rules on top. Tokens map to the library's theme.                                                                          |
| **D. Nothing**                | Use the full kit. Decide the design language with the customer, write it down, and record the strategy as an ADR.                                                      |

## Adapt to the maturity level

| Level             | Minimum from the kit                                                                                                            |
| ----------------- | ------------------------------------------------------------------------------------------------------------------------------- |
| 1 Ad-hoc          | `ux-brief.md`, `DESIGN.md`, PR template, `AGENTS.md`                                                                            |
| 2 Template-driven | Above, plus `frontend-design` (pinned), `ux-review` skill, `design-lint` in CI                                                  |
| 3 Structured      | Above, plus `libs/design-tokens` and `libs/ui` with Storybook, `a11y` in CI, `design-spec-sync`, concept pages, arc42 additions |
| 4 Integrated      | Follow the customer's process and tools. Use the kit only for the parts they do not cover                                       |

## Maintaining it

- `design-spec-sync` before each release, and after changes to tokens or
  components.
- `arc42-sync` (already in the template) also covers building blocks, so run
  both.
- Review the pinned `frontend-design` commit once a quarter.
- Improvements found in projects should come back to this kit, so the next
  project starts better.
