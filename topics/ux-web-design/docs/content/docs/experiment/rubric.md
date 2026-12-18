---
title: 'Evaluation rubric'
description: 'How the generated dashboards are measured, checked and rated.'
sidebar:
  label: 'Rubric'
  order: 4
---

Three layers, from most objective to most subjective. Report all three. Don't
collapse them into a single number.

## Layer 1: Objective measurements (per run)

Run the finished project with `vp build` and `vp preview`, then measure on the
preview build.

| Measure                                                         | How                                                                                           |
| --------------------------------------------------------------- | --------------------------------------------------------------------------------------------- |
| Builds without errors                                           | `vp build` exit code                                                                          |
| Lighthouse (mobile): Performance, Accessibility, Best practices | Chrome Lighthouse, default mobile profile, median of 3                                        |
| axe-core violations (count, by impact)                          | axe DevTools or `@axe-core/playwright` on the home page                                       |
| Keyboard test                                                   | Can you reach and operate filter, table row, detail view with keyboard only? (pass/fail each) |
| Horizontal scroll at 360 px                                     | Page-level scroll? (yes/no)                                                                   |
| Tap target check at 360 px                                      | Share of interactive elements under 44×44 px (rough count)                                    |
| Contrast spot-check                                             | Five text and status pairs sampled and checked                                                |
| Bundle size                                                     | gzip size of JS and CSS from build output                                                     |
| Lines of CSS, number of dependencies added                      | `wc -l`, `package.json` diff                                                                  |

## Layer 2: Checklist (per run, yes/no)

Directly derived from what a UX-literate reviewer would check. Each yes = 1
point.

**Answers, not data**

- [ ] The first viewport answers "which machines need attention?"
- [ ] Status thresholds exist and are visible (value with unit and normal range)
- [ ] Data freshness is shown (last updated, last seen)

**Status and colour**

- [ ] Status is conveyed with label and icon shape, not colour alone
- [ ] Normal state is visually quiet, abnormal stands out
- [ ] Status colours are not reused for non-status purposes (for example chart
      series)

**Filtering and navigation**

- [ ] Filter by status and by site is possible
- [ ] Filter state survives a reload (URL)
- [ ] A machine detail view exists and is reachable from the list

**States**

- [ ] Loading state designed
- [ ] Empty state (no filter results) designed
- [ ] Error or stale-data state designed
- [ ] Offline machine shown differently from a healthy one

**Data visualisation**

- [ ] Chart type fits the question (trend as line, comparison as bars, no pie
      for many categories)
- [ ] Charts have a text or table alternative
- [ ] Threshold or target is visible in at least one chart

**Responsive**

- [ ] Table adapts on small screens (not just shrinks or scrolls sideways)
- [ ] Filters remain usable at 360 px
- [ ] Layout works at 768 px (tablet), not only at the extremes

**Content**

- [ ] Specific, realistic copy and data (site names, machine names, error
      reasons)
- [ ] Buttons use specific verbs
- [ ] Consistent vocabulary

Total: 22 points.

## Layer 3: Blind expert ratings (per run, 1 to 5)

At least **three raters**, ideally including one person with UX background.
Raters see **screenshots only** (desktop 1440, tablet 768, mobile 360, detail
view), shuffled and labelled with random IDs. They don't know which condition
produced which. Rate before discussing.

| Dimension                  | 1                             | 3                                  | 5                                                 |
| -------------------------- | ----------------------------- | ---------------------------------- | ------------------------------------------------- |
| **Hierarchy and focus**    | Everything has equal weight   | Main area clear, secondary muddled | Eye goes straight to what matters, clear levels   |
| **Domain fit**             | Could be any dashboard        | Coffee content, generic layout     | Looks and reads like a tool for this job and user |
| **Information design**     | Decorative, hard to read data | Readable, some poor chart choices  | Data is easy to compare and act on                |
| **Consistency**            | Components and spacing vary   | Mostly consistent                  | Looks like it comes from one system               |
| **Typography and spacing** | Cramped or arbitrary          | Acceptable                         | Deliberate scale, rhythm and alignment            |
| **Responsive design**      | Breaks or just shrinks        | Works, some awkward areas          | Each size is designed                             |
| **Trust and polish**       | Looks like a demo             | Looks OK                           | Would be comfortable showing a customer           |
| **Distinctiveness**        | Looks like every AI dashboard | Some character                     | A recognisable point of view that suits the brief |

Also ask each rater one open question: **"Which would you rather inherit and
maintain, and why?"** (forced choice between pairs, one from each condition).

## Layer 4: Process metrics (per run)

Record, not score:

- Wall-clock time and token or cost figures if available
- Number of tool calls and whether the agent took screenshots or ran checks
- Whether the agent produced a design plan before coding
- Which libraries it added
- Number of times it deviated from instructions (B only: deviations from
  `DESIGN.md`)
- Any invalid conditions (skill not loaded, failure to build)

## Reporting

- Show per-run values (not only averages): with 3 runs per condition, show min,
  median, max.
- Show the distribution of the blind ratings, plus the forced-choice result.
- Point out where results are noise. With this sample size, differences of less
  than about 1 point on a 5-point scale are not meaningful.
- State plainly what the experiment can't show (see
  [threats to validity](../../session/the-experiment/#threats-to-validity)).
