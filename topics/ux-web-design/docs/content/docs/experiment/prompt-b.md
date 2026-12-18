---
title: 'Prompt B: guided'
description: 'The same prompt with a design spec and the frontend-design skill.'
sidebar:
  label: 'Prompt B: guided'
  order: 2
---

**Setup:** fresh session, clean project copy containing:

- [`design-spec.md`](../design-spec/) copied to the project root as `DESIGN.md`
- the Anthropic `frontend-design` skill from
  [`anthropics/skills`](https://github.com/anthropics/skills/tree/main/skills/frontend-design),
  **pinned to a recorded commit**, installed where the harness loads skills (for
  Claude Code: `.claude/skills/frontend-design/`)

No other skills, rules or design instructions.

## Prompt under test

```
Build a responsive dashboard for a coffee machine vendor that displays the machine fleet's telemetry data.
Follow the design spec in DESIGN.md and use the frontend-design skill.
```

The first sentence is character-for-character identical to prompt A. The second
sentence is the treatment.

## Run constraints (identical to A)

## Full text to paste

```
Build a responsive dashboard for a coffee machine vendor that displays the machine fleet's telemetry data.
Follow the design spec in DESIGN.md and use the frontend-design skill.

Constraints for this run:
- Work in the existing Vite+ TypeScript project in the current directory. You may add dependencies.
- Use mock data generated in code. No backend.
- Do not ask clarifying questions. State your assumptions briefly and proceed.
- When you are done, make sure the project builds, then summarise what you built in at most five lines.
```

## Rules

- One shot. No follow-up prompts in phase 1.
- Invoke the skill explicitly rather than relying on automatic triggering, so
  the treatment is the same in every run.
- Verify in the transcript that the skill and spec were actually read. If not,
  mark the run as **invalid** and redo it.
- Record the skill commit hash and the spec's git commit.
