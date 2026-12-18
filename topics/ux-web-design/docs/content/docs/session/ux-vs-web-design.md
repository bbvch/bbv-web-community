---
title: 'What are UX and web design?'
description:
  'Definitions, differences, and how UX and web design complement each other.'
sidebar:
  label: '01 UX vs. web design'
  order: 1
---

**Goal of this section (10 min):** one shared definition each, a clear picture
of how they differ, and an understanding of why both matter, especially when
there is no UX specialist on the project.

## Short definitions

### User Experience (UX)

> All aspects of the end user's interaction with the company, its services, and
> its products. (Nielsen Norman Group)

UX is about the **outcome for the person**: can they reach their goal, how much
effort does it take, and how do they feel while doing it. ISO 9241-210 defines
it as a person's perceptions and responses resulting from the use or anticipated
use of a product, system or service.

UX covers more than screens: research, information architecture, workflows,
content, error handling, performance, accessibility, support and onboarding.

### Web Design

Web design is the **craft of shaping the visual and interactive surface** of a
website or web application: layout, typography, colour, imagery, components,
motion, responsiveness, and the code that makes it so (HTML, CSS, JS).

Often split into:

- **Visual design**: how it looks (brand, colour, type, spacing, imagery).
- **Interaction design**: how it behaves (states, feedback, transitions,
  navigation).
- **UI design**: the concrete interface elements (buttons, forms, tables,
  charts).
- **Front-end implementation**: how it is built (semantic HTML, CSS
  architecture, components, performance).

## The key difference

|                    | UX                                                   | Web Design                                             |
| ------------------ | ---------------------------------------------------- | ------------------------------------------------------ |
| **Question**       | _Is it the right thing, and is it usable?_           | _Does it look and feel right, and does it work well?_  |
| **Focus**          | People, tasks, goals, context                        | Interface, visual language, interaction                |
| **Scope**          | End-to-end journey, including offline and support    | The screens and components                             |
| **Typical output** | Personas, journeys, flows, wireframes, test findings | Style guides, mockups, component libraries, live pages |
| **Typical method** | Research, testing, analytics                         | Design exploration, systems thinking, prototyping      |
| **Failure mode**   | Beautiful but unusable                               | Usable but unappealing, inconsistent or off-brand      |

A common metaphor: **UX is the architecture of the building** (does the layout
work for the people who use it, can they find the exit), **web design is the
interior and facade** (materials, light, the feel of the doors).

```
        ┌────────────────────────────────────────┐
        │                  UX                    │
        │  research · flows · IA · content ·     │
        │  accessibility · performance ·         │
        │  ┌──────────────────────────────────┐  │
        │  │          Web Design              │  │
        │  │  visual · interaction · UI ·     │  │
        │  │  components · front-end build    │  │
        │  └──────────────────────────────────┘  │
        └────────────────────────────────────────┘
```

Web design is one of the main ways UX becomes tangible, but not all of UX is
design, and not all design decisions are about UX (brand expression, for
example).

## How they complement each other

- **UX without design** gives a correct but flat product. People trust ugly
  products less, and inconsistent UI creates friction.
- **Design without UX** gives a polished but wrong product: pretty dashboards
  nobody can filter, checkouts that look good and lose customers.
- **Together**: UX decides _what_ and _why_, design decides _how it looks and
  feels_, engineering decides _how it works_. The best results come when all
  three talk early.

### The "aesthetic-usability effect"

Users tend to perceive attractive interfaces as easier to use, and forgive small
usability issues. This is why a good-looking AI-generated UI can hide serious UX
problems. It's a risk we should discuss in the session.

## Where do engineers fit in?

For us, the interesting point is that **engineers often make UX decisions
without noticing**. Every default value, every error message, every loading
state and every field order is a UX decision. In projects without a UX
specialist, the engineer _is_ the designer by default.

The goal of this session is not to turn everyone into a UX expert. It is to:

- notice when a UX decision is being made,
- know the 10-20 principles that prevent the worst mistakes,
- know when to escalate to a UX specialist,
- use tools (including AI) in a way that raises the floor rather than hiding the
  gap.

## Common misconceptions

| Misconception                   | Reality                                                                                    |
| ------------------------------- | ------------------------------------------------------------------------------------------ |
| "UX is the same as UI"          | UI is a part of the interface layer. UX includes the whole experience and the research.    |
| "UX is a phase at the start"    | It is continuous: discovery, design, build, measure, improve.                              |
| "Good design is subjective"     | Taste is, but usability and accessibility can be measured and tested.                      |
| "We don't have users yet"       | You have assumptions about users. Those can be tested with 5 people.                       |
| "A component library solves UX" | It solves consistency. It doesn't tell you which screens to build or how a workflow flows. |
| "AI makes designers obsolete"   | AI makes generation cheap. Judgement, research and taste become the scarce resource.       |

## Discussion prompts

1. Think of the last project you worked on. Who made the UX decisions there?
2. Which was worse in your experience: a good-looking tool that was hard to use,
   or a plain tool that worked well?
3. What UX decisions did you make last week without calling them that?

## Sources

See [references](../../references/#foundations): NN/g _Definition of User
Experience_, ISO 9241-210, NN/g _10 Usability Heuristics_.
