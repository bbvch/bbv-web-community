---
title: Working with AI on the UI
description: How we use AI coding assistants for UI work in this repository so that the
  output follows the design language.
---

## Setup that is already in the repository

- `apps/web/DESIGN.md` and `apps/web/ux-brief.md`: the design context.
- `apps/web/AGENTS.md`: tells assistants to read them, to reuse `libs/ui` and
  tokens, to plan before building, and to verify.
- Skills in `.claude/skills/`: `frontend-design` (Anthropic, pinned),
  `ux-review`, `design-spec-sync`.

## Working agreement

1. **Plan first.** For a new screen, ask for a short plan (user, task, layout
   sketch, components, states) and review it before code is written.
2. **Constrain, do not describe.** Point at `DESIGN.md` instead of writing
   "make it modern". If a rule is missing, add it to `DESIGN.md`.
3. **Close the loop with evidence.** Screenshots at three widths, the accessibility
   check, keyboard test. "It builds" is not done.
4. **Review like a designer.** Use the [UX review](../ux-review/) checklist.
5. **Humans own the design.** Assistants propose changes to `DESIGN.md`. They do
   not make them. Significant choices get an ADR.

## Prompts that work

- "Add a screen for <task> for <role>. Read `apps/web/DESIGN.md` and
  `apps/web/ux-brief.md` first. Give me a plan before you write code."
- "Review the changes on this branch with the `ux-review` skill."
- "Run `design-spec-sync` and tell me what has drifted."

## Updating the pinned skill

The `frontend-design` skill is third-party instruction text. Treat it like a
dependency: it is pinned to commit `<hash>`, and changes are read before they
are adopted. Note the date and the reason in the pull request.

## Known limitations

- The `frontend-design` skill pushes for distinctive aesthetics. For operational
  interfaces `DESIGN.md` takes precedence, and it says so.
- AI-generated UI looks finished before it is usable. The aesthetic-usability
  effect makes weak UX easy to miss. Test the main task with a real person.
