---
title: 'Tooling'
description:
  'Design spec, UI design skill, Figma and other tools that help us create
  better user experiences.'
sidebar:
  label: '06 Tooling'
  order: 6
---

**Goal of this section (10 min):** a map of the tools that help us create better
user experiences, with emphasis on the two we test in the experiment (design
spec and design skill) and on how the rest fits around them.

> Tool landscapes move fast. Treat names and capabilities as of December 2026
> and verify them against the linked sources.

## The big picture

```
 Research & discovery  →  Design decisions  →  Machine-readable context  →  Build  →  Verify
 (interviews, tests)      (Figma, tokens,       (design spec, skills,        (AI agent, (axe, Lighthouse,
                           component library)    Figma MCP, Storybook)        IDE)       Playwright, users)
```

The theme of this session: **the more design decisions exist in a form that a
machine can read, the better AI output gets**. And the better the verification
loop, the less a human has to catch manually.

---

## 1. Design spec document (`DESIGN.md`)

**What it is:** a plain-text document in the repository that describes the
design system and the design intent: colours, typography, spacing, components,
layout rules, states, content rules, accessibility requirements, and what to
avoid. Written for both humans and AI agents.

**Why it matters**

- It makes design decisions explicit, versioned and reviewable.
- It gives AI the constraints that otherwise live in a designer's head.
- It is useful for **maturity levels 1 and 2** as the cheapest way to introduce
  a design foundation.
- It's tool-independent: any agent that can read a file can use it.

**Existing format:** Google Labs introduced `DESIGN.md` with its Stitch tool and
published an open specification in 2026, combining machine-readable tokens (YAML
front matter) with prose explaining intent. The specification is still young
(labelled alpha at the time of writing), so check the repository before adopting
it as a standard. Community collections (for example _awesome-design-md_) give
examples modelled on well-known products. The project ships a linter
(`npx @google/design.md lint DESIGN.md`) that validates the file, flags broken
token references and checks WCAG contrast of component colour pairs, which makes
the spec checkable in CI. Where the spec lives in a project and how it connects
to docs and skills: [08](../ux-docs-in-a-project/).

**What we put in a spec** (the experiment's spec in
[`experiment/design-spec.md`](../../experiment/design-spec/) is a worked
example):

| Section            | Content                                                                      |
| ------------------ | ---------------------------------------------------------------------------- |
| Product and users  | Who, what job, what context, top tasks                                       |
| Principles         | 3 to 5 short rules that settle arguments                                     |
| Tokens             | Colours (with semantic roles), type scale, spacing, radius, elevation        |
| Layout             | Grid, breakpoints, page templates, density                                   |
| Components         | Which library, and the rules for key components (table, status badge, chart) |
| Data visualisation | Which chart for which question, colour rules, empty and error handling       |
| States             | Loading, empty, error, stale, offline                                        |
| Content            | Vocabulary, tone, formats (dates, numbers, units, language)                  |
| Accessibility      | Target level and specific requirements                                       |
| Do and don't       | Explicit anti-patterns                                                       |

**Practical tips**

- Keep it short. A 2 to 4 page spec that's read beats a 30-page one that isn't.
- Include **why**, not only **what**. The reason lets the AI handle unforeseen
  cases.
- Reference it from `AGENTS.md` so it's loaded automatically.
- Review it like code.

**Generating a first draft:** it's fine to let AI draft the spec from the
customer's existing site, brand guide or Figma file, but a human must review and
decide. The spec records decisions, it doesn't make them.

---

## 2. UI design skill

**What it is:** a _skill_ is a folder with a `SKILL.md` (instructions, with a
short description in the front matter) that an AI agent loads when relevant.
Skills are an open format (see Agent Skills) supported by Claude Code and other
agents.

**The Anthropic `frontend-design` skill**

- Published by Anthropic in the
  [`anthropics/skills`](https://github.com/anthropics/skills) repository at
  `skills/frontend-design`. It is a single `SKILL.md` (about 70 lines) plus a
  licence file, with no scripts.
- **What it does:** it frames the agent as a design lead who must produce a
  _distinctive_, subject-specific design rather than a generic one. It asks the
  agent to:
  1. ground the design in the subject matter and audience,
  2. write a short **design plan** first (palette of 4 to 6 named colours,
     typefaces and roles, layout concept with ASCII wireframes, principles),
  3. **review that plan** against the brief for generic defaults, then build,
  4. keep a quality floor: responsive, visible keyboard focus, reduced-motion
     respected, accessible colour,
  5. critique its own output, ideally with screenshots,
  6. write interface copy with care (active voice, specific button labels,
     useful error and empty states).
- It also lists common "AI-generated" design tells to avoid (for example cream
  background with serif and terracotta accent, near-black with a single acid
  accent, uniform rounded cards with grey shadows, tracked-out all-caps eyebrow
  labels), and says the brief's own words always win.
- **What it doesn't do:** it has no domain knowledge, no component library, no
  accessibility depth beyond the quality floor, no performance budget, and no
  knowledge of your customer's brand. It's a method and a taste filter, not a
  design system.

**How to install** (verify in the repository README, it changes): copy
`skills/frontend-design` into `.claude/skills/` (project) or `~/.claude/skills/`
(personal) for Claude Code, or use the `npx skills add` command or the plugin
marketplace described in the repo. **Pin the version** (commit hash) used in the
experiment.

**Using it well**

- It excels where distinctiveness is the goal (landing pages, campaigns, brand
  sites).
- For operational UIs (dashboards, LOB, HMI) and existing design languages,
  combine it with a **spec that pins the visual direction**, so the skill's
  method applies but its taste doesn't override yours. This is exactly what the
  experiment's condition B does.
- Other skills and rule files exist (community UI/UX skills, accessibility
  skills, framework-specific rules). Treat them like dependencies: read them,
  pin them, and review changes.

**Writing our own skill:** worth it once we have repeatable method for a
customer type, for example "review a generated screen against our checklist" or
"create a dashboard following our dashboard rules".

---

## 3. Figma

**What it is:** the de facto standard design tool for interface design and
design systems, with real-time collaboration.

**Relevant capabilities**

- **Components, variants and variables** (variables are Figma's form of design
  tokens), forming the design system.
- **Auto layout and constraints**, which mirror flexbox and responsive
  behaviour.
- **Dev Mode**: inspect specs, get code snippets and tokens.
- **Prototyping** for testing flows before building.
- **Figma MCP server:** gives AI agents structured design context from Figma
  (variables, components, layout, screenshots) so generated code follows the
  design instead of guessing from an image. It also supports mapping Figma
  components to code components (**Code Connect**) and generating rule files for
  agents. Availability depends on plan and seat type. Check the current docs.
- **Figma Make and AI features:** prompt-to-prototype. Useful for exploration
  and stakeholder conversations.

**When to use it**

| Customer situation        | Role of Figma                                                                                                                              |
| ------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ |
| A. Has UX                 | Their source of truth. We consume it, ideally through Dev Mode or MCP.                                                                     |
| B. Has design language    | Read-only reference for tokens and components.                                                                                             |
| C. Component library only | Optional. Useful to sketch before building.                                                                                                |
| D. Has nothing            | A light use: tokens plus a few key screens, to align with the customer before we build. Sometimes a spec and a coded prototype are faster. |

**Caveat:** a polished Figma file is not UX. It records design, it doesn't prove
it works.

---

## 4. Other design and prototyping tools

| Tool                                  | Use                                       | Note                                             |
| ------------------------------------- | ----------------------------------------- | ------------------------------------------------ |
| **Google Stitch**                     | Prompt to UI, generates a `DESIGN.md`     | Exploration, start of the `DESIGN.md` convention |
| **v0, Lovable, Bolt** (prompt-to-app) | Fast prototypes and first versions        | Good for exploration, review output carefully    |
| **FigJam / Miro**                     | Workshops, journey maps, affinity sorting | Discovery and alignment                          |
| **Whiteboard and paper**              | Sketching layouts                         | Still the fastest way to compare three layouts   |

(opinion) Prompt-to-app tools are best used to **explore** quickly and then
discarded or reimplemented within the project's own standards.

## 5. Component libraries and design systems

Using an existing system is the single biggest quality lever for teams without a
designer.

| Library / system                    | Typical fit                                             |
| ----------------------------------- | ------------------------------------------------------- |
| **shadcn/ui** (Radix + Tailwind)    | Custom look, code you own, good AI familiarity          |
| **Radix UI / React Aria**           | Accessible unstyled primitives                          |
| **Material Design 3**               | Familiar, broad, strong guidelines                      |
| **IBM Carbon**                      | Data-dense enterprise, dashboards                       |
| **Microsoft Fluent**                | Enterprise, Microsoft ecosystem                         |
| **GOV.UK and US Web Design System** | Forms and public services, accessibility-first patterns |

Document them in the spec: which one, which version, and which components are
_not_ allowed to be customised.

## 6. Documentation of components

- **Storybook:** a living catalogue of components and their states. Doubles as
  context for agents and as a place for accessibility checks.
- **Design tokens** in a shared format (W3C Design Tokens Community Group
  specification) synchronised between Figma and code.

## 7. Verification tools

| Tool                                            | What it catches                                                                      |
| ----------------------------------------------- | ------------------------------------------------------------------------------------ |
| **axe-core / axe DevTools**                     | A subset of WCAG issues, automated                                                   |
| **Lighthouse**                                  | Performance, accessibility (axe rules), SEO, best practices                          |
| **Playwright** (and the Playwright MCP)         | Screenshots at viewports, interaction tests, keyboard flows, giving an AI agent eyes |
| **Browser DevTools**                            | Contrast, layout, emulate devices and throttling                                     |
| **Screen readers** (VoiceOver, NVDA)            | What automated tools can't                                                           |
| **WebAIM contrast checker**                     | Quick contrast verification                                                          |
| **Usability tests** (5 users, moderated or not) | The things only people find                                                          |

## 8. Research tooling, with AI

- Transcription and summarisation of interviews (review against the source).
- Clustering feedback and support tickets.
- Draft interview guides and test scripts.
- Synthetic personas as **hypothesis generators only**.

## Suggested minimal toolchain by maturity

| Level             | Toolchain                                                                              |
| ----------------- | -------------------------------------------------------------------------------------- |
| 1 Ad-hoc          | Component library, `DESIGN.md`, Lighthouse, axe                                        |
| 2 Template-driven | Above, plus design skill, Playwright screenshots in the agent loop, critique checklist |
| 3 Structured      | Above, plus Figma with variables, Figma MCP, Storybook, CI accessibility checks        |
| 4 Integrated      | The customer's stack                                                                   |

## Discussion prompts

1. Which of these do we already use? Which could we adopt in the next project
   without much cost?
2. Should we maintain a shared company-wide skill and spec template? Who owns
   it?
3. What would our own `frontend-design`-style skill for dashboards contain?
