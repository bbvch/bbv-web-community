# arc42 additions for UX and UI

Text blocks to paste into the arc42 chapters of `docs/src/content/docs/arc42/`. Replace `<placeholders>`. This file is **not** published, because it sits outside `docs/src/content/docs/`. Delete it after use.

arc42 already makes room for this: chapter 8 lists _User Experience concepts (UX)_ as a standard group of cross-cutting concepts.

## 01 Introduction and goals

Under _Stakeholders_, add the user roles (from `apps/web/ux-brief.md`). Under _Quality goals_, add:

```markdown
| Priority | Quality goal  | Scenario                                                                    |
| :------- | :------------ | :-------------------------------------------------------------------------- |
| <n>      | Usability     | A <role> can <top task> without help in under <time>.                       |
| <n>      | Accessibility | All top tasks can be completed with the keyboard only and meet WCAG 2.2 AA. |
```

## 02 Constraints

```markdown
| Constraint        | Background                                                           |
| :---------------- | :------------------------------------------------------------------- |
| Design language   | <Customer design system / brand guide / none, see Design sources>    |
| Accessibility     | WCAG 2.2 AA. <BehiG, European Accessibility Act, customer contract.> |
| Devices, browsers | <Smallest viewport, touch devices, supported browsers>               |
| Languages         | <DE / FR / IT / EN>                                                  |
```

## 04 Solution strategy

```markdown
| Goal                       | Approach                                                                                                                                                                                                                   |
| :------------------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Consistent, usable UI      | Design language in `apps/web/DESIGN.md`, tokens in `libs/design-tokens`, components in `libs/ui`. Strategy: <reuse the customer system / build on <library> / own minimal system>, see [ADR-<n>](../../decisions/<file>/). |
| Quality of AI-generated UI | Design context in the repository (`DESIGN.md`, `ux-brief.md`, `AGENTS.md`), skills, and a review before merge. See [Working with AI on the UI](../../guides/ai-assisted-ui/).                                              |
```

## 05 Building block view

Add to the level 1 table:

```markdown
| Building block       | Responsibility                                     |
| :------------------- | :------------------------------------------------- |
| `apps/web`           | The web application and its screens                |
| `libs/ui`            | UI components following the design language        |
| `libs/design-tokens` | Design tokens, generated from `apps/web/DESIGN.md` |
```

## 08 Cross-cutting concepts

Under _User Experience concepts_:

```markdown
- [Design language](../../concepts/ux/design-language/): tokens, rules and where they live
- [Accessibility](../../concepts/ux/accessibility/): target, how it is built in, how it is verified
- [UI states](../../concepts/ux/ui-states/): loading, empty, error, stale, no permission
```

## 09 Architecture decisions

Add UI-relevant ADRs to the list as they are written. Typical first ADRs:

- Component library or design system strategy
- Charting library (if the product has data visualisation)
- How tokens are generated and consumed (CSS variables, Tailwind theme)
- Source of truth between design tool and code

## 10 Quality requirements

Add testable scenarios, for example:

```markdown
| ID  | Quality       | Scenario                                                                | Verified by                |
| :-- | :------------ | :---------------------------------------------------------------------- | :------------------------- |
| U-1 | Usability     | A <role> finds and opens a machine in the needs-attention list in 30 s. | Task test with <n> users   |
| U-2 | Accessibility | No critical axe violations. The main task works with keyboard only.     | `a11y` target, walkthrough |
| U-3 | Performance   | LCP ≤ 2.5 s, INP ≤ 200 ms, CLS ≤ 0.1 on the home page at p75.           | Lighthouse CI / RUM        |
```

## 11 Risks and technical debt

Track UX debt next to technical debt: known accessibility gaps, screens that bypass `libs/ui`, hard-coded values, states not yet designed, decisions waiting for the customer.

## 12 Glossary

Add the product vocabulary from the UX brief (preferred term, meaning, terms to avoid). The UI should use exactly these words.
