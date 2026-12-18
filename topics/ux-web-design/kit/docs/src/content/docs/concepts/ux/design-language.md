---
title: Design language
description: How the visual and interaction language of the web application is defined,
  where it lives and how it reaches the code.
---

This page explains the **idea**. The values and rules live in
[`apps/web/DESIGN.md`](https://github.com/<owner>/<repo>/blob/main/apps/web/DESIGN.md)
and are not repeated here, so they cannot drift apart.

## What it is

<One paragraph: what the design language of this product is, in the product's
own words, and who it serves. For example: calm and precise, built for operators
who use it all day.>

## Where it lives

| Layer                  | Location                        | Role                                                                    |
| :--------------------- | :------------------------------ | :---------------------------------------------------------------------- |
| Rules and rationale    | `apps/web/DESIGN.md`            | Source of truth for tokens and rules, read by people and AI assistants. |
| Users, tasks, states   | `apps/web/ux-brief.md`          | Who the interface is for and what every view must handle.               |
| Tokens in code         | `libs/design-tokens`            | Generated from the tokens in `DESIGN.md`, consumed as CSS variables.    |
| Components             | `libs/ui`                       | Implementations that follow the rules.                                  |
| Visual design (if any) | <Figma file or customer system> | See [Design sources](../../../references/design-sources/).              |

## How a change flows

1. A design decision is made with the customer (and a UX specialist if there is
   one).
2. It is written into `DESIGN.md`. Significant, hard-to-reverse choices also get
   an [ADR](../../../decisions/).
3. Tokens are regenerated, components are updated.
4. The `design-spec-sync` check confirms that spec, code and docs agree.

## Invariants

- Tokens, not literal values, in application code.
- Status colours are reserved for status, and status is never colour alone.
- <Product-specific invariant.>

## Related

- Customer situation and maturity: <link to arc42 chapter 04>
- [Accessibility](../accessibility/)
- [UI states](../ui-states/)
