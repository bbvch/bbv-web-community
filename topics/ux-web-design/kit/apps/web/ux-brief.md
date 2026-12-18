# UX brief

Companion to [`DESIGN.md`](DESIGN.md). It holds what the DESIGN.md format has no place for: who the interface is for, what they need to do, and the behaviour every view must have. Keep it to one or two pages. Review it with the customer.

## Users and context

| Role   | Context (device, environment, time pressure) | Main question                      |
| ------ | -------------------------------------------- | ---------------------------------- |
| <Role> | <For example: desktop, open all day>         | <"Which items need my attention?"> |

## Top tasks

In priority order. Design and test the first three first.

1. <Task>
2. <Task>
3. <Task>

## Principles

Three to five rules that settle arguments. Example shape: _Answers before data._ _Quiet by default, loud when abnormal._

1. <Principle and the reason for it>

## Cost of error

<What happens when the user gets it wrong, or when the system (or AI) gets it wrong? Low, medium or high, with one example. This decides how much confirmation, undo and testing is needed.>

## States every view must handle

- **Loading:** <for example a skeleton matching the final layout>
- **Empty:** says why it is empty and what to do next
- **Error:** says what failed and offers a retry, and keeps already loaded data visible
- **Stale or offline:** <how freshness is shown>
- **No permission:** says which role is needed

## Accessibility and performance targets

- Target: WCAG 2.2 AA. <Add legal context, for example BehiG or European Accessibility Act.>
- Keyboard operable, visible focus, `prefers-reduced-motion` respected.
- Smallest supported viewport: <360 px>. Touch targets: <44×44 px on touch devices>.
- Performance budget: LCP ≤ 2.5 s, INP ≤ 200 ms, CLS ≤ 0.1. <Add a JavaScript budget.>

## Content

- Languages: <list>. All strings in one place.
- Formats: <date, number, time zone, units>.
- Vocabulary: <preferred term (not the term to avoid)>. Keep in sync with the arc42 glossary.

## Out of scope

<What this interface deliberately does not do.>

## Open questions

- <Decision that needs the customer or a UX specialist>
