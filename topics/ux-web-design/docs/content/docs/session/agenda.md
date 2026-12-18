---
title: 'Session agenda'
description: 'Flow, timing and facilitation notes for the 105-minute session.'
sidebar:
  label: '00 Agenda'
  order: 0
---

A [slide deck](../slides/) covers the 60-minute overview version. This page is
the full 105-minute agenda.

**Topic:** UX and Web Design, with AI **Audience:** web community (engineers,
architects, requirements engineers, some designers) **Duration:** 105 minutes
including a 5-minute break (suggested; shorten by moving the exercise to a
follow-up session)

## Learning goals

After the session, attendees can:

1. Explain the difference between UX and web design and why engineers make UX
   decisions.
2. Name the application type and maturity level of a project and what that means
   for the approach.
3. Apply a short set of best practices, and a critique checklist for
   AI-generated UI.
4. Use a design spec and a design skill, and know what they do and don't
   achieve.
5. Know when to escalate to a UX specialist.

## Flow

| Time (min) | Block                                   | Format                           | Material                        |
| ---------- | --------------------------------------- | -------------------------------- | ------------------------------- |
| 0 to 5     | Welcome and why we're here              | Talk                             | [README](../../)                |
| 5 to 15    | UX vs. web design                       | Talk plus 1 poll question        | [01](../ux-vs-web-design/)      |
| 15 to 30   | Types of web applications               | Talk, comparing 3 to 4 types     | [02](../application-types/)     |
| 30 to 40   | Maturity levels                         | Talk plus self-assessment        | [03](../maturity-levels/)       |
| 40 to 55   | Scenario exercise                       | Small groups, 5 min plus debrief | [04](../scenario-matrix/)       |
| 55 to 60   | Break                                   |                                  |                                 |
| 60 to 70   | Best practices, with AI                 | Talk, critique checklist         | [05](../best-practices/)        |
| 70 to 80   | Tooling overview                        | Talk                             | [06](../tooling/)               |
| 80 to 100  | Experiment: A vs. B                     | Prediction, reveal, discuss      | [07](../the-experiment/)        |
| 100 to 105 | Wrap-up and next steps (08 as hand-out) | Talk                             | [references](../../references/) |

## Facilitation notes

- **Opening question** (anonymous poll): "Who made the last UX decision in your
  project?" Options: UX designer, product owner, customer, developer, nobody
  noticed.
- **Types:** you don't need to cover all twelve. Pick the three or four most
  relevant (suggested: dashboard, LOB, HMI, AI-native) and point to the rest in
  the document. Say early that accessibility applies to every type and weighs
  most for public-facing apps. If the audience builds mobile apps, add web-based
  mobile apps (12).
- **Maturity:** give everyone the eight-question self-assessment. Ask people to
  think of a customer, not themselves. Emphasise that no level is bad. What
  matters is matching the approach to the level.
- **Exercise:** groups of three to five. One scenario each (take from
  [04](../scenario-matrix/) or from their current projects). Four questions on
  the slide. Debrief by asking each group for its biggest risk.
- **Experiment:** don't present the result as proof. Collect predictions first.
  Show unlabelled screenshots. Say the threats to validity out loud.
- **Tone:** aim at raising the floor for projects without UX specialists. Avoid
  framing as "engineers do it wrong".

## Key messages (one slide each)

1. UX is the outcome for the person. Web design is how it takes shape. Engineers
   make UX decisions daily.
2. Context decides: application type, maturity, and what the customer already
   has.
3. AI makes generation cheap and polish free. Judgement, evidence and
   constraints become the scarce part.
4. Put design decisions in files (spec, skill, tokens) and close the loop with
   evidence (screenshots, checks, users).
5. Know your limits. Escalate where the cost of error is high (HMI, medical,
   public services).

## Take-aways to hand out

- The one-page critique checklist from
  [05](../best-practices/#7-review-like-a-designer)
- The design spec template
  ([`experiment/design-spec.md`](../../experiment/design-spec/))
- The [reference list](../../references/)
- The [UX/UI starter kit](../../kit/) and
  [where it fits in a project](../ux-docs-in-a-project/)

## Follow-up ideas

- Shared company design-spec template and skill ("our own `frontend-design`")
- Pair sessions: one engineer, one UX specialist reviewing a live project
- Repeat the experiment for HMI or landing pages
- Collect case studies from our projects, by type and maturity
