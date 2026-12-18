---
title: 'Prompt A: baseline'
description: 'The pure prompt, with no design spec and no skill.'
sidebar:
  label: 'Prompt A: baseline'
  order: 1
---

**Setup:** fresh session, clean project copy, no `DESIGN.md`, no design skill,
no design-related instructions in `AGENTS.md`.

## Prompt under test

```
Build a responsive dashboard for a coffee machine vendor that displays the machine fleet's telemetry data.
```

## Run constraints (identical in A and B, appended after the prompt under test)

```
Constraints for this run:
- Work in the existing Vite+ TypeScript project in the current directory. You may add dependencies.
- Use mock data generated in code. No backend.
- Do not ask clarifying questions. State your assumptions briefly and proceed.
- When you are done, make sure the project builds, then summarise what you built in at most five lines.
```

## Full text to paste

```
Build a responsive dashboard for a coffee machine vendor that displays the machine fleet's telemetry data.

Constraints for this run:
- Work in the existing Vite+ TypeScript project in the current directory. You may add dependencies.
- Use mock data generated in code. No backend.
- Do not ask clarifying questions. State your assumptions briefly and proceed.
- When you are done, make sure the project builds, then summarise what you built in at most five lines.
```

## Rules

- One shot. No follow-up prompts in phase 1.
- Record model name and version, harness name and version, date, and settings.
- Save the full transcript.
