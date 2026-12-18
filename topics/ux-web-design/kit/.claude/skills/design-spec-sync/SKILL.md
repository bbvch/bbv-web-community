---
name: design-spec-sync
description: >-
  Audit apps/web/DESIGN.md, the design tokens, the UI component library and the
  UX documentation in docs/ for drift, and report or fix mismatches. Use after
  changing tokens, components or styles, after adding a screen or dependency
  that affects the UI, when onboarding a customer design system, or before a
  release.
---

# Design Spec Sync

Keep the design spec, the code and the documentation telling the same story. This is the UI counterpart of `arc42-sync`. It **reports drift first** and only changes documentation when the code is the intended truth.

## Repository map

- **Design spec:** `apps/web/DESIGN.md` (tokens and rules), `apps/web/ux-brief.md`
- **Tokens (generated or source):** `libs/design-tokens/`
- **Components:** `libs/ui/`
- **App styles and screens:** `apps/web/`
- **Docs:** `docs/src/content/docs/concepts/ux/`, `guides/`, `references/design-sources.md`, arc42 chapters 01, 02, 04, 05, 08, 10, 12, ADRs in `decisions/`

Verify these paths on first run and adapt if the repository differs.

## Authority

| Question                                            | Source of truth                                                                                                                                               |
| --------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| What are the design values (colour, type, spacing)? | The tokens in `DESIGN.md`. Code and Figma should derive from them (or the other way round if Figma is declared the source in `references/design-sources.md`). |
| Why are they that way?                              | The prose in `DESIGN.md` and the ADRs.                                                                                                                        |
| What do users need?                                 | `ux-brief.md`.                                                                                                                                                |
| What exists in the UI?                              | The code.                                                                                                                                                     |

**Never change tokens or rules in `DESIGN.md` to match the code on your own.** A mismatch is either a code bug or an undecided design change. Report it and let a human decide.

## Workflow

### 1. Validate the spec

Run `npx @google/design.md lint apps/web/DESIGN.md`. Report errors, broken references and contrast failures. Orphaned-token warnings are informational.

### 2. Compare tokens with code

- Tokens in `DESIGN.md` vs. the generated or handwritten tokens in `libs/design-tokens` (CSS variables, Tailwind theme, JSON). Missing, extra or different values.
- Hard-coded values in `apps/web` and `libs/ui`: hex or rgb colours, `px` font sizes, spacing and radii that are not on the scale. List them with file and line.
- Fonts actually loaded vs. fonts named in the spec.

### 3. Compare components with rules

- Components named in `DESIGN.md` exist in `libs/ui` and follow the stated rules (for example one status badge component with icon, text and colour).
- Components that duplicate library components, or a second UI library in `package.json`.
- Status colours used outside status.

### 4. Compare docs with spec and code

| Change found                                              | Check                                              |
| --------------------------------------------------------- | -------------------------------------------------- |
| New or removed `libs/ui` or `libs/design-tokens` projects | arc42 05 Building block view, 04 Solution strategy |
| New UI dependency (component, chart, icon library)        | An ADR exists in `decisions/`, arc42 09 lists it   |
| Accessibility target, browsers, brand constraints changed | arc42 02 Constraints, `ux-brief.md`                |
| New usability or performance target                       | arc42 10 Quality requirements                      |
| New UI vocabulary                                         | arc42 12 Glossary                                  |
| Design source moved (Figma file, customer system)         | `references/design-sources.md`                     |
| Concept pages under `concepts/ux/`                        | Still describe how the code actually behaves       |

### 5. Report

```
## Design spec sync: <date>
Lint: <errors / warnings>
### Drift needing a human decision
- <mismatch> | spec says <x> | code does <y> | options
### Code bugs (code deviates from the intended spec)
### Documentation updates (code is the intended truth)
### In sync
```

### 6. Apply only what is safe

With the user's agreement: fix documentation that is clearly out of date, add missing glossary entries and ADR stubs (hand off to `adr-write`), update concept pages (hand off to `starlight-concept-writer`). Replacing hard-coded values with tokens is a code change. Propose it and do it only if asked.

## Boundaries

- Do not invent design decisions, brand values or accessibility claims.
- Do not claim the UI is accessible because the linter and automated checks pass.
- Keep the same fact in one place. Documentation links to `DESIGN.md` instead of repeating its values.
