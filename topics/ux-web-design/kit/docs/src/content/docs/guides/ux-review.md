---
title: UX review
description: How to review UI changes, by hand or with the ux-review skill.
---

Use this for pull requests that change what users see. It takes about 15
minutes. For automated, evidence-based reviews, ask an assistant to use the
`ux-review` skill.

## Before you start

- Read `apps/web/ux-brief.md` (users, top tasks, states) and `apps/web/DESIGN.md`.
- Run the app and look at the change at 360, 768 and 1440 px.

## Checklist

**Task and hierarchy**

- [ ] I can tell in five seconds what the screen is for and what to do next.
- [ ] It serves a top task. The most important thing is the most prominent.
- [ ] It answers the user's question, not only displays data.

**Consistency**

- [ ] Tokens and `libs/ui` components are used, no hard-coded values.
- [ ] Status colours are used only for status, never alone.
- [ ] Vocabulary matches the glossary. Buttons use specific verbs.

**States**

- [ ] Loading, empty, error, stale or offline, no permission are handled.
- [ ] Errors say what happened and how to fix it.
- [ ] Risky actions can be confirmed or undone, in proportion to the cost of error.

**Accessibility**

- [ ] The main task works with the keyboard only. Focus is visible.
- [ ] Labels, headings and landmarks make sense. Contrast is sufficient.
- [ ] No horizontal page scroll at 360 px.

**If AI-generated**

- [ ] Nothing is there only as decoration or because it is the common default.
- [ ] The copy is specific and realistic, not placeholder text.

## When to ask for a specialist

- The change affects a safety-relevant or regulated interface (medical, industrial HMI).
- A top task cannot be completed, or users must relearn a core workflow.
- The customer's design system and our implementation disagree.
- Nobody on the team can say who the user is.
