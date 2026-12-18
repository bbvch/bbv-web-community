# AI assistant instructions: web application

Applies to everything under `apps/web/`. The root [`AGENTS.md`](../../AGENTS.md) applies too.

## Before any UI work

1. Read [`DESIGN.md`](DESIGN.md) (tokens and rules) and [`ux-brief.md`](ux-brief.md) (users, tasks, states, targets).
2. Reuse components from `libs/ui` first. Do not add a second component library or restyle components outside the tokens.
3. Use tokens (CSS variables generated from `libs/design-tokens`). Do not hard-code colours, font sizes or spacing values.
4. Design every state: loading, empty, error, stale or offline, no permission.
5. Where `DESIGN.md` is silent, choose the simplest option that is consistent with it and say so. Do not invent a new visual direction.

## Plan before building a new screen

For a new screen or a significant redesign, write a short plan first and wait for review:

- the user and the task this screen serves,
- a layout sketch (ASCII is fine),
- which existing components and tokens it uses,
- which states it has.

## Verify before saying "done"

- The app builds and type-checks.
- Look at the result at 360, 768 and 1440 px wide (screenshots, for example with Playwright).
- Run the accessibility check (`nx run web:a11y`, if configured) and fix findings.
- Check keyboard operation of anything you added.
- Run `npx @google/design.md lint apps/web/DESIGN.md` if you changed `DESIGN.md`.

## Rules for changing the design itself

- Do not change tokens or rules in `DESIGN.md` on your own. Propose the change and explain why. A human decides.
- If a design decision is significant and hard to reverse, record it as an ADR (skill `adr-write`).
- After changes to tokens or components, run the `design-spec-sync` skill to check that spec, code and docs still agree.

## Skills

- `frontend-design` (Anthropic, pinned): method for design planning and critique. `DESIGN.md` wins over its stylistic preferences.
- `ux-review`: review a screen or pull request against the UX checklist.
- `design-spec-sync`: audit `DESIGN.md`, tokens, components and docs for drift.
