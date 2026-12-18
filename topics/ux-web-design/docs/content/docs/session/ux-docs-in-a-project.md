---
title: 'Where UX/UI documentation lives in a project'
description:
  'How UX and UI documentation fits into an Nx .NET/JS monorepo with arc42 docs.'
sidebar:
  label: '08 UX docs in a project'
  order: 8
---

**Goal of this section (5 to 10 min, or as a hand-out):** answer "OK, but where
do we put all this in a real project?" Our reference setup is a monorepo made
from [`froko/nx-dotnet-monorepo`](https://github.com/froko/nx-dotnet-monorepo):
Nx, pnpm workspace, .NET and JavaScript projects, an arc42 documentation site
built with Astro Starlight, and AI assistant skills.

Drop-in files: [`kit/`](../../kit/)

> Status: draft. The kit builds in a copy of the template (docs site builds,
> `DESIGN.md` lints clean). It has not been used in a real customer project yet.
> The Nx wiring for the frontend is a sketch.

## The principle: split by audience and rate of change

| Kind of content                              | Audience                 | Changes       | Lives in                                               |
| -------------------------------------------- | ------------------------ | ------------- | ------------------------------------------------------ |
| Design rules and tokens                      | Developers and AI agents | Often         | `apps/web/DESIGN.md` (next to the app)                 |
| Users, tasks, states, targets                | Whole team and customer  | Per iteration | `apps/web/ux-brief.md`                                 |
| Tokens and components as code                | The app                  | Often         | `libs/design-tokens`, `libs/ui`                        |
| Rationale, mental models, quality scenarios  | Team, new joiners        | Rarely        | Docs site: arc42 chapters and `concepts/ux/`           |
| Why we chose X                               | Team, future maintainers | Once          | Docs site: `decisions/` (ADRs)                         |
| How to review, how to work with AI           | Team                     | Rarely        | Docs site: `guides/`                                   |
| Figma files, customer brand guides, research | Design and customer      | Varies        | Outside git, registered in `references/design-sources` |
| How to behave in this repo                   | AI assistants            | Rarely        | `AGENTS.md` files and `.claude/skills/`                |

**One fact lives in one place.** Values and rules are in `DESIGN.md` and the
tokens. Documentation explains and links, it does not copy numbers. Duplicated
hex codes are how documentation drifts.

## Layout

```
apps/web/
  DESIGN.md               design spec: YAML tokens + rationale (DESIGN.md format)
  ux-brief.md             users, top tasks, principles, cost of error, states, targets
  AGENTS.md               "read DESIGN.md, reuse libs/ui, plan, verify"
libs/
  design-tokens/          tokens generated from DESIGN.md, consumed as CSS variables
  ui/                     components (+ Storybook)
docs/src/content/docs/
  arc42/                  UX content in chapters 01, 02, 04, 05, 08, 10, 11, 12
  concepts/ux/            design-language, accessibility, ui-states
  decisions/              ADRs for UI decisions
  guides/                 ux-review, ai-assisted-ui
  references/             design-sources (register of external artefacts)
.claude/skills/
  adr-write, arc42-sync, grill-me-with-docs, starlight-concept-writer   (template)
  frontend-design/        Anthropic, pinned to a commit
  ux-review/              review UI changes with evidence
  design-spec-sync/       check spec, tokens, components and docs for drift
.github/pull_request_template.md   UX checklist
```

## Why `DESIGN.md` sits next to the app, not in `docs/`

- Agents find it through the nested `AGENTS.md` without searching.
- A monorepo can hold several frontends with different design languages,
  typically one per customer or product. Each gets its own spec.
- The format has a linter (`npx @google/design.md lint`), which also checks WCAG
  contrast of component colour pairs. It is natural to run it where the file
  lives.
- The docs site still tells the story: `concepts/ux/design-language` explains
  the idea and links to the file.

## UX in the arc42 chapters

arc42 already has room for this. The template's chapter 8 lists _User Experience
concepts (UX)_ as a standard group of cross-cutting concepts.

| Chapter                   | UX/UI content                                                                                    |
| ------------------------- | ------------------------------------------------------------------------------------------------ |
| 01 Introduction and goals | User roles. Usability and accessibility as quality goals with scenarios                          |
| 02 Constraints            | Customer brand or design system, WCAG level, legal requirements (BehiG, EAA), devices, languages |
| 04 Solution strategy      | Design system approach: reuse the customer's, build on a library, or own minimal system          |
| 05 Building block view    | `apps/web`, `libs/ui`, `libs/design-tokens`                                                      |
| 08 Cross-cutting concepts | Links to the three UX concept pages                                                              |
| 09 Architecture decisions | Component library, chart library, token pipeline, source of truth between design tool and code   |
| 10 Quality requirements   | Testable scenarios: task success, accessibility checks, Core Web Vitals                          |
| 11 Risks and debt         | UX debt: accessibility gaps, screens bypassing `libs/ui`, undecided design questions             |
| 12 Glossary               | The UI vocabulary. It should match the domain vocabulary exactly                                 |

Ready-to-paste text:
[`kit/docs/arc42-ux-additions.md`](../../kit/files/#docsarc42-ux-additionsmd).

## How the pieces work together

```
 customer + UX specialist (if any)
        │ decisions
        ▼
  ux-brief.md ──► DESIGN.md ──► libs/design-tokens ──► libs/ui ──► apps/web
        │             │                                              │
        │             ├─ lint (contrast, broken refs) in CI          ├─ a11y check in CI
        │             └─ rationale ──► docs: concepts/ux, ADRs       └─ screenshots, keyboard test
        ▼
  AGENTS.md tells AI assistants to read both, plan first and verify
        │
        ▼
  ux-review (per change)     design-spec-sync (per release): spec ⇄ code ⇄ docs
```

Roles of the two skills we add:

- **`ux-review`** looks at a change and reports findings with evidence
  (screenshots, axe, token search), ranked by severity. It does not fix and does
  not change the spec.
- **`design-spec-sync`** is the UI sibling of the template's `arc42-sync`. It
  finds drift between `DESIGN.md`, tokens, components and docs, and hands off to
  `adr-write` and `starlight-concept-writer` for documentation changes. It never
  edits design rules on its own.

The template's existing `grill-me-with-docs` skill also helps here: use it to
challenge a new UI feature against `DESIGN.md`, the ADRs and the code before
building.

## What changes with the customer situation and maturity

Detail in [`kit/README.md`](../../kit/#adapt-to-the-customers-situation).

| Customer situation        | `DESIGN.md` is...                                                                       |
| ------------------------- | --------------------------------------------------------------------------------------- |
| A. Has UX specialists     | A thin pointer to their files, plus implementation notes. Their files are authoritative |
| B. Has a design system    | Their tokens imported, rules for using their system                                     |
| C. Component library only | Our usage rules on top of the library                                                   |
| D. Nothing                | The full spec, decided with the customer. The strategy is recorded as an ADR            |

| Maturity          | Minimum                                                                                                          |
| ----------------- | ---------------------------------------------------------------------------------------------------------------- |
| 1 Ad-hoc          | `ux-brief.md`, `DESIGN.md`, `AGENTS.md`, PR template                                                             |
| 2 Template-driven | Plus pinned `frontend-design`, `ux-review`, `design-lint` in CI                                                  |
| 3 Structured      | Plus tokens and component libraries, Storybook, `a11y` in CI, `design-spec-sync`, concept pages, arc42 additions |
| 4 Integrated      | Their process and tools. The kit only fills gaps                                                                 |

## Things to decide per project

1. **Source of truth for tokens:** `DESIGN.md` (code-first, typical for
   situation D) or the design tool (typical for A and B)? Write it in
   `design-sources`.
2. **Token pipeline:** how `DESIGN.md` becomes CSS variables or a Tailwind
   theme. The DESIGN.md format is designed to convert to and from token JSON,
   Figma variables and Tailwind config, but we have not chosen a tool. This is
   likely the first ADR.
3. **Where research findings go:** anonymised summaries in `docs/`. Recordings
   and transcripts stay out of git because they contain personal data (Swiss
   nDSG applies).
4. **Who owns `DESIGN.md`:** one named person per project. Without an owner it
   rots.

## Known friction with this template

- It is .NET-first: the only Nx plugin is `@nx/dotnet`, and `.prettierignore`
  excludes `apps`, `libs` and `docs`. A frontend app needs its own `format`,
  `lint`, `build` and `test` targets to take part in `pnpm all`.
- `DESIGN.md` is an alpha format and may change. Pin the linter version once we
  depend on it in CI.
- Nested `AGENTS.md` files are part of the AGENTS.md convention, but how each
  assistant picks them up differs. Verify with the tool the team uses.
- The kit's skills are written in the style of the template's skills but have
  not been exercised on a real UI codebase.

## Discussion prompts

1. Who in a typical project would own `DESIGN.md` and `ux-brief.md`?
2. Which chapters of our arc42 documentation would a customer actually read?
3. Would we offer this kit to customers at maturity level 1 and 2 as a standard
   deliverable?
