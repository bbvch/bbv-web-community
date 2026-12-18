---
version: alpha
name: "<Product name>"
description: "<One sentence: what the product is and how the interface should feel.>"
# Replace every value below with a decision made with the customer. The values are
# neutral placeholders that pass the linter, not recommendations.
colors:
  primary: "#1B1F23"
  secondary: "#55606B"
  tertiary: "#0B6E74"
  neutral: "#F4F5F6"
  surface: "#FFFFFF"
  on-tertiary: "#FFFFFF"
  status-ok: "#1E7B3A"
  status-ok-bg: "#E3F4E8"
  status-warning: "#7A4E00"
  status-warning-bg: "#FFF1CC"
  status-critical: "#B3261E"
  status-critical-bg: "#FDE7E5"
typography:
  body:
    fontFamily: "<Font family>"
    fontSize: 16px
    fontWeight: 400
    lineHeight: 1.5
  label:
    fontFamily: "<Font family>"
    fontSize: 14px
    fontWeight: 500
    lineHeight: 1.43
  title:
    fontFamily: "<Font family>"
    fontSize: 24px
    fontWeight: 600
    lineHeight: 1.33
rounded:
  sm: 4px
  md: 8px
spacing:
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px
components:
  app-canvas:
    backgroundColor: "{colors.neutral}"
    textColor: "{colors.primary}"
    typography: "{typography.body}"
  button-primary:
    backgroundColor: "{colors.tertiary}"
    textColor: "{colors.on-tertiary}"
    typography: "{typography.label}"
    rounded: "{rounded.sm}"
  badge-ok:
    backgroundColor: "{colors.status-ok-bg}"
    textColor: "{colors.status-ok}"
    rounded: "{rounded.sm}"
  badge-warning:
    backgroundColor: "{colors.status-warning-bg}"
    textColor: "{colors.status-warning}"
    rounded: "{rounded.sm}"
  badge-critical:
    backgroundColor: "{colors.status-critical-bg}"
    textColor: "{colors.status-critical}"
    rounded: "{rounded.sm}"
---

<!--
Template for DESIGN.md (Google Labs DESIGN.md format, alpha). Section order follows the
spec. Delete this comment and every <placeholder> before the first release.
Check with: npx @google/design.md lint apps/web/DESIGN.md
Rules of thumb: short beats complete, give the reason for every rule, and keep numbers in the
YAML tokens only (the prose explains, the tokens decide).
-->

## Overview

<Two to four sentences: product, main users, the feeling the interface should create (for example calm and precise, or warm and approachable), and what it must never feel like.>

Who the users are, their top tasks, the states every view must handle and the accessibility target are in `@ux-brief.md`.

**Customer situation** (delete the lines that do not apply):

- Design source of truth: <Figma file or customer design system, with link and owner>, see `docs/references/design-sources`.
- Component library: <name and version>. Components are not restyled outside the tokens below.

## Colors

<Explain the roles of the palette in prose: what primary, secondary and tertiary are used for, and when colour carries meaning.>

- **Status colours are reserved for status.** They are never used for charts, decoration or branding.
- Status is never conveyed by colour alone. Every status has a text label and an icon shape.

## Typography

<Typeface, why it was chosen, the scale and how weights are used. Numbers in tables use tabular figures.>

## Layout

<Grid, breakpoints, page templates, density. State the smallest supported viewport and whether the product is used on touch devices.>

## Elevation & Depth

<Borders or shadows? Where, if anywhere, shadows are allowed.>

## Shapes

<Where each corner radius is used. Keep the set small.>

## Motion & Micro-interaction

<When motion is allowed. Default: only in response to user action, and always respect `prefers-reduced-motion`.>

## Voice & Content Strategy

<Vocabulary (the user's words, not the system's), tone, formats for dates, numbers and units, languages. Button labels are verbs. Errors say what happened and how to fix it.>

## Components

Use the component library for everything it provides. This section only records what is specific to this product.

- **Status badge:** icon, text label and status colours. One component, never re-styled per page.
- **<Component>:** <rule and reason>

## Do's and Don'ts

| Do                                                           | Don't                                                     |
| ------------------------------------------------------------ | --------------------------------------------------------- |
| <Rule that prevents the most common mistake in this product> | <The default an AI or a rushed developer would reach for> |
