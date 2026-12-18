---
title: Accessibility
description: The accessibility target of the web application and how it is built in and
  verified.
---

## Target

WCAG 2.2 level AA. <Add legal context: the Swiss Disability Equality Act (BehiG),
the European Accessibility Act for services offered in the EU, or customer
requirements.>

## How it is built in

- Semantic HTML first, ARIA only to fill gaps.
- Components from `libs/ui` carry keyboard and screen reader behaviour. New
  components must meet the same bar before they are added.
- Tokens guarantee contrast: colour pairs are checked when `DESIGN.md` is
  linted.
- Status is conveyed by text and icon shape as well as colour.
- Motion is user-triggered and respects `prefers-reduced-motion`.

## How it is verified

| Check                                | When                         | Catches                                  |
| :----------------------------------- | :--------------------------- | :--------------------------------------- |
| `DESIGN.md` lint (contrast of pairs) | Pull request                 | Token-level contrast failures            |
| Automated axe checks                 | Pull request (`a11y` target) | A subset of WCAG issues                  |
| Keyboard walkthrough of top tasks    | Before each release          | Focus order, traps, missing focus styles |
| Screen reader pass (VoiceOver/NVDA)  | <Frequency>                  | What automated tools cannot              |

Automated checks find only part of the issues. Passing them is not a claim of
conformance.

## Known gaps

See [Risks and technical debts](../../../arc42/11-risks-and-technical-debt/).
