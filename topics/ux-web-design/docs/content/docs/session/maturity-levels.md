---
title: 'UX and design maturity levels'
description:
  'Four maturity levels from ad-hoc to integrated, and how they change the
  design process.'
sidebar:
  label: '03 Maturity levels'
  order: 3
---

**Goal of this section (10 min):** give us a shared way to describe where a
customer or project stands, so we can pick the right level of support. Maturity
applies to the **customer**, the **project team** and **us**.

> The labels _Noob_ and _Basic AI Hipster_ are playful and useful for internal
> discussion. For anything customer-facing, use neutral names, such as the
> suggestions below.

## The four levels

| Level | Internal label   | Neutral label   | Roughly corresponds to NN/g stage |
| ----- | ---------------- | --------------- | --------------------------------- |
| 1     | Noob             | Ad-hoc          | Absent, Limited                   |
| 2     | Basic AI Hipster | Template-driven | Limited, Emergent                 |
| 3     | Intermediate     | Structured      | Structured, Integrated            |
| 4     | Advanced         | Integrated      | Integrated, User-driven           |

The Nielsen Norman Group describes six UX maturity stages: _absent, limited,
emergent, structured, integrated, user-driven_. We compress them into four
levels because our decisions are practical, not diagnostic. The mapping is
approximate.

---

## Level 1: Noob (Ad-hoc)

**Typical signs**

- No formal UX process. Design decisions are made while coding.
- User feedback is rare and arrives as complaints.
- Ambitious with CSS/Tailwind, but no system: spacing, colours and font sizes
  vary from screen to screen.
- "Looks fine on my machine" is the main test.

**Typical risks:** inconsistent UI, accessibility gaps, high rework after
launch, features nobody uses.

**Design process impact:** the design process _is_ the development process.
There is nothing to hand over to, and nobody to ask.

**What helps most**

- A **small design foundation**: one palette, one type scale, one spacing scale,
  defined once (design tokens).
- An **existing component library** instead of custom CSS.
- A **one-page design spec** (see [tooling](../tooling/)).
- A **basic checklist**: contrast, keyboard use, mobile, states (loading, empty,
  error).
- One **five-user test**, even with a clickable prototype.

**Role of AI:** high leverage, but only with constraints. Unconstrained AI
generation amplifies the lack of system by producing different styles per
screen.

---

## Level 2: Basic AI Hipster (Template-driven)

**Typical signs**

- Awareness of UX principles, but applied superficially.
- Relies on templates, UI kits and pre-built components.
- Uses AI to generate screens or ask for "a nicer design", but can't judge the
  answer.
- User needs are assumed, not researched.

**Typical risks:** the product looks polished but generic. The UI fits the
template, not the workflow. AI "design suggestions" are accepted without
validation. Looks like every other AI-generated product.

**Design process impact:** fast first versions, but deeper usability problems
surface late. Review is based on taste, not evidence.

**What helps most**

- **Start from the user task**, not the template: a short brief with users,
  goals and the top three tasks.
- A **design spec and a design skill** so the AI works within decisions made by
  humans.
- **Critique habits**: review AI output against a checklist (hierarchy, states,
  accessibility, content), not just "does it look good".
- Lightweight **usability tests** on the main flow.

**Role of AI:** good at generating options. The human job moves from creating to
**selecting and rejecting**, which needs criteria.

---

## Level 3: Intermediate (Structured)

**Typical signs**

- A defined UX process: discovery, design, build, test, iterate.
- User research is conducted, even if lightweight (interviews, usability tests).
- A design system or component library exists, perhaps maintained part-time.
- Designers and developers work together, with design handoff in Figma.
- AI used to speed up work (variants, copy, code, tests) under human review.

**Typical risks:** design system drifts from the code, research findings get
ignored under deadline pressure, AI use is individual and inconsistent.

**Design process impact:** decisions are traceable. The main effort is **keeping
design and code in sync** and keeping research continuous.

**What helps most**

- **Design tokens as shared source of truth** between Figma and code.
- Machine-readable design context for AI (spec, skills, Figma MCP, Storybook).
- **Automated checks** (accessibility, visual regression) in CI.
- Shared team standards for AI use in design work.

**Role of AI:** accelerator within a system. AI-generated output is expected to
use the design system, and deviations are reviewed.

---

## Level 4: Advanced (Integrated)

**Typical signs**

- Dedicated UX specialists integrated in delivery teams, plus design operations.
- Continuous research and testing (analytics, A/B tests, regular usability
  studies).
- A maintained design system with governance, documentation and contribution
  model.
- UX metrics (task success, time on task, SUS, HEART) tied to business goals.
- AI used for synthesis of research, personalisation, predictive insights and
  design automation.

**Typical risks:** over-process, slow decision-making, personalisation that
becomes opaque or intrusive, over-reliance on automated analytics rather than
talking to people.

**Design process impact:** our role is usually to **fit into their process**,
not to define one. We follow their guidelines, tools and review cycles.

**What helps most**

- Learn their design system thoroughly and **follow it exactly**.
- Contribute engineering excellence: performance, accessibility, component
  quality.
- Use AI inside their guardrails (their Figma MCP, their tokens, their lint
  rules).

**Role of AI:** a force multiplier for specialists. Governance and review matter
more than generation.

---

## Impact on the design process (summary)

| Aspect              | Level 1 Ad-hoc     | Level 2 Template-driven         | Level 3 Structured                 | Level 4 Integrated      |
| ------------------- | ------------------ | ------------------------------- | ---------------------------------- | ----------------------- |
| Who decides design? | The developer      | Developer plus templates and AI | Designer plus developer            | UX team plus product    |
| Source of truth     | Code, if any       | Template or UI kit              | Figma plus component library       | Governed design system  |
| User input          | Complaints         | Assumptions                     | Regular tests                      | Continuous research     |
| Quality check       | "Looks fine"       | Taste                           | Heuristics and tests               | Metrics and experiments |
| Main risk           | Inconsistency      | Generic and unvalidated         | Drift between design and code      | Process overhead        |
| Our role            | Provide foundation | Provide criteria                | Provide engineering and accelerate | Fit in and execute      |
| AI use              | Generate (risky)   | Generate and suggest            | Accelerate within a system         | Scale and personalise   |

## A note on AI and maturity

AI tends to make people **look** one level more mature than they are. Level 1
teams can produce Level 3-looking screens. The visible polish says nothing about
whether the research, structure, accessibility and consistency are in place.
This is one of the most important points for the session.

## Quick self-assessment

Answer with yes or no. Count the yeses.

1. We have a written palette, type scale and spacing scale.
2. We use a component library or design system and mostly stick to it.
3. We have talked to real users of the product in the last three months.
4. We test with keyboard and check contrast before release.
5. Design decisions are written down somewhere other than in code.
6. Designers and developers share a source of truth for tokens.
7. We have measured task success or time-on-task at least once.
8. We have a process to review AI-generated UI.

| Yes count | Likely level      |
| --------- | ----------------- |
| 0-1       | 1 Ad-hoc          |
| 2-3       | 2 Template-driven |
| 4-6       | 3 Structured      |
| 7-8       | 4 Integrated      |

(opinion: a rough conversation starter, not a validated instrument)

## Discussion prompts

1. Where would you place your current project? Where would you place our own
   internal tools?
2. Which level are most of our customers at? Which level is the hardest for us
   to work with?
3. How can a team look like Level 3 while still being at Level 1?
