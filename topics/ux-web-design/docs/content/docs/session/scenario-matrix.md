---
title: 'Scenario matrix'
description:
  'Application type, maturity and customer situation combined, with worked
  scenarios.'
sidebar:
  label: '04 Scenario matrix'
  order: 4
---

**Goal of this section (15 min):** combine the two dimensions (application type
from [02](../application-types/), maturity from [03](../maturity-levels/)), add
a third (what the customer already has), and work through concrete scenarios.

## Dimension 3: what does the customer bring?

Maturity says how well a team works. It doesn't say what artefacts exist. These
are separate:

| Customer situation                  | What we can rely on                                | Our stance                                            |
| ----------------------------------- | -------------------------------------------------- | ----------------------------------------------------- |
| **A. Has UX specialists**           | Research, flows, designs, usually Figma            | Implement faithfully, give engineering feedback early |
| **B. Has design language / system** | Tokens, components, guidelines, maybe no designers | Follow the system, extend carefully, flag gaps        |
| **C. Has a component library only** | Components, no guidance on use                     | Write a thin usage spec on top, don't invent a look   |
| **D. Has nothing**                  | Nothing, but expects a professional result         | We provide guidance. This is the main focus today.    |

Situations can be combined (A + B is common) and can differ by team within one
customer.

## Where does generated UI go wrong? (risk heat map)

How much the typical AI default (marketing-style cards, big headings, gradient
accents, generic data) misfits each type. 🟢 low, 🟡 medium, 🔴 high. This is a
discussion aid and our own judgement (opinion), not a measurement.

| Application type          | AI-default fit | Why                                                         |
| ------------------------- | -------------- | ----------------------------------------------------------- |
| Product / landing pages   | 🟡             | Fits the style, but looks generic and weak on performance   |
| Dashboards                | 🔴             | Cards and KPI tiles instead of answers; poor data design    |
| LOB applications          | 🔴             | UI mirrors data model, workflow efficiency ignored          |
| E-commerce                | 🟡             | Looks good, but checkout and trust details are easy to miss |
| HMIs / kiosk mode         | 🔴             | Wrong input model, wrong contrast and target sizes, safety  |
| Customer portals          | 🟡             | Functional, but vocabulary and status handling need work    |
| Public-sector forms       | 🔴             | Accessibility and error handling                            |
| AI-native apps            | 🟡             | Chat box by default, little transparency or control         |
| Internal admin tools      | 🟢             | Component library and spec are sufficient                   |
| Content / marketing sites | 🟡             | Sameness; content quality                                   |
| Collaborative tools       | 🟡             | State handling and conflict cases                           |
| Web-based mobile apps     | 🟡             | Responsive, but not app-like: navigation, offline, touch    |

Accessibility is a risk in every row, and the highest one for public-facing
types. AI-generated UI often passes a visual review and still fails keyboard and
screen-reader use, so the 🟢 and 🟡 ratings above don't mean "skip the
accessibility check".

## Recommended starting kit by maturity

Not a process. The minimum worth introducing at each level.

| Level             | Minimum kit                                                                    | Time to set up |
| ----------------- | ------------------------------------------------------------------------------ | -------------- |
| 1 Ad-hoc          | Component library, one-page design spec, checklist, one five-user test         | 1 to 2 days    |
| 2 Template-driven | Task-based brief, design spec with tokens, design skill, critique checklist    | 2 to 3 days    |
| 3 Structured      | Tokens synced with Figma, Storybook, CI accessibility checks, AI context files | 1 to 2 weeks   |
| 4 Integrated      | Use their stack; contribute components, performance and accessibility work     | n/a            |

## Worked scenarios

For each: situation, what we'd do, what to watch for, and a question for the
room. Scenarios are fictional composites.

### Scenario 1: "Dashboard for a machine vendor, no UX anywhere"

- **Type:** dashboard (2). **Maturity:** Level 1. **Customer has:** nothing (D).
- **Situation:** A manufacturer wants a telemetry dashboard for its fleet. Two
  developers, no designer, a deadline in six weeks. This is the scenario of our
  [experiment](../the-experiment/).
- **Approach**
  1. One-hour workshop: who looks at this, when, to answer which question?
  2. Write the one-page design spec (tokens, status semantics, layout, states).
  3. Choose a component library and a chart library, add the spec and a design
     skill to the AI context.
  4. Generate, then critique against the checklist. Five-person test on the main
     flow.
- **Watch for:** KPI tiles without thresholds, colour-only status, no data
  freshness indicator.
- **Question:** Which decisions can the developers make themselves and which
  need the customer's domain expert?

### Scenario 2: "Component library exists, nobody knows how to use it"

- **Type:** LOB application (3). **Maturity:** Level 2. **Customer has:**
  component library (C).
- **Situation:** The customer's library has buttons, inputs and tables. Screens
  built by different teams look and behave differently.
- **Approach:** Write usage rules on top of the library: page templates, table
  patterns, form layout, error handling, terminology. Add them as AI context so
  generated screens follow the same rules. Audit three existing screens as a
  starting point.
- **Watch for:** Custom CSS overriding the library, AI introducing a second set
  of components.
- **Question:** Who owns these rules after we leave?

### Scenario 3: "Full design system, no designers left"

- **Type:** e-commerce (4). **Maturity:** Level 3 on paper, Level 2 in practice.
  **Customer has:** design system (B).
- **Situation:** The design system was built by an agency and is
  half-maintained. New requirements need patterns it doesn't cover.
- **Approach:** Follow the system where it exists. Where it doesn't, propose a
  pattern, document it, and flag it for review rather than inventing one
  silently. Check checkout accessibility against WCAG 2.2.
- **Watch for:** The system's documentation and the code being out of sync.
- **Question:** How do we decide whether a new component belongs in the system
  or is a one-off?

### Scenario 4: "Touch HMI (kiosk mode) on a medical device"

- **Type:** HMI (5). **Maturity:** varies, regulated. **Customer has:** often
  specialists, sometimes none for UI (A or D).
- **Situation:** The device team has built a web-based touch interface. It uses
  a desktop framework with small targets and hover states.
- **Approach:** Escalate to UX specialists and the customer's usability
  engineering process (IEC 62366-1). Our contribution is implementation quality:
  touch target sizing, contrast, state handling, performance on the device, and
  testing with the real screen.
- **Watch for:** Treating a generated prototype as a validated design.
  Regulatory files need documented usability evidence.
- **Question:** What is our responsibility if the customer has no usability
  process?

### Scenario 5: "Marketing site, one week, no brand"

- **Type:** product page (1). **Maturity:** Level 2. **Customer has:** a logo
  (D).
- **Approach:** Choose a direction deliberately rather than accept the AI's
  default. A design skill helps here, because it pushes against generic output.
  Write the copy first. Measure performance on a mid-range phone.
- **Watch for:** The page looks like all other AI pages.
- **Question:** How do we show the customer the options before building?

### Scenario 6: "Public-sector portal"

- **Type:** forms-heavy service (7). **Maturity:** Level 3. **Customer has:**
  guidelines and legal requirements (B).
- **Approach:** Accessibility is a requirement, not a polish step. Automated
  checks in CI, manual keyboard and screen-reader tests, multilingual content
  from day one.
- **Watch for:** AI-generated forms that pass visual review but fail a keyboard
  test.
- **Question:** Which accessibility checks can we automate, and which need a
  person?

### Scenario 7: "We want an AI assistant in the product"

- **Type:** AI-native feature inside an LOB app (3 + 8). **Maturity:** Level 2.
  **Customer has:** nothing for AI (D).
- **Approach:** Define what the assistant may do on its own and what needs
  confirmation. Show sources. Provide undo. Apply Microsoft HAX or Google PAIR
  as a checklist. Test with deliberately wrong outputs.
- **Watch for:** A chat box as the only interface, no way to correct the
  assistant.
- **Question:** What's the cost of a wrong answer here?

## Using this in the session

Run it as an exercise (see [agenda](../agenda/)): split into groups, each takes
one scenario or invents one from a current project, and answers four questions
in five minutes:

1. Which type, which maturity, which customer situation?
2. What is the single biggest UX risk?
3. What would we put in place first?
4. Where would AI help, and where would it hurt?
