---
title: 'Types of web applications and their UX needs'
description: 'Eleven kinds of web application and what each needs from UX.'
sidebar:
  label: '02 Application types'
  order: 2
---

**Goal of this section (15 min):** show that "web application" is not one thing.
The right UX priorities, patterns and risks depend heavily on the type. A design
that is right for a marketing page is wrong for a control-room HMI.

Each type has the same structure so they can be compared quickly:

- **Primary job**: what the user is there to do
- **UX priorities**: what must be right
- **Typical patterns**: what to reach for
- **Common failure modes**: what goes wrong (especially when AI generates it)
- **AI angle**: where AI helps and where it hurts
- **Without a UX specialist**: the minimum we should do

> The first five types come from our initial list. Types 6 to 11 are additions
> to discuss.

## Overview

| #   | Type                                    | Dominant concern                  | User expertise  | Session length | Cost of error    |
| --- | --------------------------------------- | --------------------------------- | --------------- | -------------- | ---------------- |
| 1   | Product / landing pages                 | Speed, clarity, conversion        | None (visitors) | Seconds        | Low              |
| 2   | Data dashboards                         | Information design, filtering     | Medium to high  | Minutes, daily | Medium           |
| 3   | Line-of-business (LOB) apps             | Workflow efficiency               | High (trained)  | Hours, daily   | Medium to high   |
| 4   | E-commerce                              | Trust, conversion, checkout       | None            | Minutes        | Revenue          |
| 5   | HMIs (industrial, medical)              | Clarity, safety, accessibility    | Trained         | Continuous     | High to critical |
| 6   | Customer portals / self-service         | Task completion, trust            | Low to medium   | Minutes, rare  | Medium           |
| 7   | Forms-heavy / public-sector services    | Accessibility, plain language     | None, broad     | Minutes, rare  | Legal            |
| 8   | AI-native apps (chat, copilots, agents) | Trust, control, transparency      | Varies          | Varies         | Varies           |
| 9   | Internal admin / back-office tools      | Speed to build, clarity           | Medium          | Daily          | Medium           |
| 10  | Content and marketing sites             | Readability, SEO, brand           | None            | Seconds        | Low              |
| 11  | Collaborative / real-time tools         | Presence, sync, conflict handling | Medium          | Hours          | Medium           |

---

## 1. Highly responsive product pages

**Primary job:** understand an offer quickly and take one action (sign up, buy,
contact).

**UX priorities**

- Load time and perceived speed (Core Web Vitals: LCP, INP, CLS)
- One clear message and one primary call to action per viewport
- Mobile-first layouts and legible type at all sizes
- Trust signals (references, pricing clarity, contact)

**Typical patterns:** hero with a proof point, sectioned scroll, sticky CTA,
progressive image loading, minimal JS.

**Failure modes:** heavy hero video, layout shift from late-loading fonts or
images, five competing CTAs, generic "AI-landing-page look", carousel of
unreadable text.

**AI angle:** AI generates attractive landing pages in seconds, and they all
look alike. The risk is sameness and weak copy, not poor code. The Anthropic
frontend-design skill targets exactly this problem.

**Without a UX specialist:** measure with Lighthouse, test on a real mid-range
phone, write copy before layout, limit to one primary CTA.

---

## 2. Complex dashboards

**Primary job:** monitor, compare and decide. Spot what needs attention and
drill into why.

**UX priorities**

- Information hierarchy: what needs attention _now_ vs. context
- Choosing the right chart for the question
- Filtering, time ranges, saved views, drill-down
- Handling of loading, stale, empty, partial and error data
- Density controls: dashboards are used daily by trained users and benefit from
  density

**Typical patterns:** KPI strip, status table with sparklines, map or topology
view, global time-range and filter bar, detail drawers, alert list.

**Failure modes:** "everything is a card", decorative charts, too many KPIs
without thresholds, colour-only status, pie charts for 12 categories, no way to
know how fresh the data is, unreadable on tablets.

**AI angle:** AI is good at scaffolding charts and tables and generates
realistic mock data. It is bad at choosing _what matters_. It tends to produce
the same big-number-plus-gradient KPI cards.

**Without a UX specialist:** start from the user's question ("which machines
need attention today?"), not from the data. Define status thresholds with the
customer. Show timestamps. Always provide a table view alongside charts.

---

## 3. Line-of-business applications

**Primary job:** execute specific business workflows efficiently (orders,
claims, planning, maintenance, case handling).

**UX priorities**

- Efficiency for expert, repeated use: keyboard support, bulk actions, sensible
  defaults
- Clear workflow state ("where am I, what's next, what is blocked")
- Data entry quality: validation, inline help, error recovery
- Consistency across many screens
- Permissions and role-specific views

**Typical patterns:** master-detail, multi-step wizards (only when truly
sequential), editable data grids, status pipelines, audit trails, saved filters.

**Failure modes:** form-per-database-table design, modal on modal, unclear
required fields, destructive actions without undo, inconsistent terminology
between screens.

**AI angle:** AI can generate CRUD screens quickly, which is a strength _and_ a
trap: the UI mirrors the data model rather than the workflow. Embedded AI
features (summaries, suggestions, auto-fill) need clear review-and-confirm
patterns.

**Without a UX specialist:** do a workflow walkthrough with one real user. Use
an established component library. Write down the vocabulary once and stick to
it.

---

## 4. E-commerce platforms

**Primary job:** find, evaluate and buy with confidence.

**UX priorities**

- Product discovery: search, filtering, sorting, clear categories
- Product pages: imagery, price, delivery, returns, reviews
- Checkout friction (guest checkout, address and payment forms, error recovery)
- Trust: payment options, security, clear costs up front
- Performance and mobile (most traffic)
- Accessibility (the European Accessibility Act applies to many consumer
  e-commerce services)

**Typical patterns:** faceted search, quick-add, persistent cart,
progress-indicating checkout, address autocomplete, wallet payments,
recommendation modules.

**Failure modes:** surprise costs at the last step, forced account creation,
filters that reset, poor mobile forms, personalisation that feels creepy or
irrelevant, dark patterns.

**AI angle:** personalised recommendations, search, and conversational shopping
assistants. The risks are irrelevant or biased results, lack of transparency,
and chat bots replacing basic findability.

**Without a UX specialist:** use proven platform defaults (Shopify, Shopware and
similar), research checkout patterns from Baymard Institute, and test the
purchase on a phone with a real card.

---

## 5. HMIs (industrial and medical touch interfaces)

**Primary job:** operate a machine or device safely and efficiently, often under
stress, with gloves, in poor light, or while distracted.

**UX priorities**

- Clear visual hierarchy and unambiguous status
- Large touch targets (WCAG 2.2 sets a 24×24 CSS px minimum, platform guidelines
  suggest 44 to 48 px, and gloved use needs more)
- Consequence-aware interaction: confirmation, undo, protection against
  accidental input
- Colour is never the only signal (colour-vision deficiency, glare, monochrome
  displays)
- Predictable behaviour and consistent location of critical controls
- Operation in context: offline-capable, low-latency, fixed screen sizes, kiosk
  mode
- Regulatory context: IEC 62366-1 for medical devices, ISA-101 for
  process-industry HMIs, ISO 9241 series generally

**Typical patterns:** large, flat controls, high-contrast themes, calm "grey
with colour only for abnormal" screens, physical-button integration, alarm
management.

**Failure modes:** hover interactions, small icon-only buttons, decorative
gradients that reduce contrast, alarm floods, deep menus, using a desktop web
design on a touch device.

**AI angle:** AI-generated defaults are tuned for desktop marketing sites and
are usually wrong here. Safety-relevant UI must follow documented requirements
and be validated with real users. AI can help produce variants, but not
sign-off.

**Without a UX specialist:** treat this as a case for _escalating_ to a
specialist. If that's not possible, test with actual operators in realistic
conditions, and follow a standard such as ISA-101 or IEC 62366-1 where
applicable.

---

## 6. Customer portals and self-service

**Primary job:** let customers complete rare but important tasks without calling
support (check an invoice, change a contract, track a claim).

**UX priorities:** clear status and next step, plain language, authentication
that doesn't block users, mobile-friendly, support fallback.

**Typical patterns:** status timelines, document lists, guided tasks,
notification preferences.

**Failure modes:** internal vocabulary leaking into the UI, dead ends without a
support option, login friction, unclear status after a submission.

**AI angle:** assistants that answer questions are tempting, but they must know
the customer's actual data and must hand over to a human gracefully.

**Without a UX specialist:** map the top five support requests and design the
portal to eliminate them.

---

## 7. Forms-heavy and public-sector services

**Primary job:** let any citizen or customer complete a legally relevant form
correctly.

**UX priorities:** accessibility (in Switzerland the Disability Equality Act,
BehiG, covers public-sector web services, and eCH-0059 is the Swiss
accessibility standard, which builds on WCAG; verify the exact obligations per
customer. Many Swiss customers also serve EU users), multilingual support
(DE/FR/IT/EN), plain language, error prevention, save-and-resume.

**Typical patterns:** one question per page for complex journeys, clear summary
page before submission, inline validation after the user leaves a field.

**Failure modes:** placeholder text used as labels, inaccessible date pickers,
time-outs that lose data, error messages that don't say what to fix.

**AI angle:** AI-generated forms often look correct but fail keyboard,
screen-reader and error-handling requirements. Automated tests (axe) catch only
a part of that.

**Without a UX specialist:** use an existing public design system as a baseline
(for example the GOV.UK or US Web Design System patterns) and test with keyboard
and screen reader.

---

## 8. AI-native applications (chat, copilots, agents)

**Primary job:** collaborate with an AI system to get something done.

**UX priorities**

- Setting expectations: what it can and cannot do
- Transparency: sources, confidence, what the system did on the user's behalf
- Control: edit, undo, stop, approve before irreversible actions
- Graceful failure and clear feedback loops
- Latency handling: streaming, progress, partial results
- A chat box is not always the right interface

**Typical patterns:** inline suggestions with accept/reject, citations, activity
logs, permission prompts for agent actions, structured output instead of free
text.

**Failure modes:** blank chat box with no guidance, confident wrong answers with
no sources, agents that act without confirmation, loss of the user's context
between sessions.

**AI angle:** this is where established guidelines (Google PAIR, Microsoft HAX)
apply directly.

**Without a UX specialist:** apply the Microsoft HAX guidelines as a checklist
and test how the system behaves when it is wrong.

---

## 9. Internal admin and back-office tools

**Primary job:** let a small team manage data and processes. Often built quickly
as a by-product of a project.

**UX priorities:** speed to build, consistency, clarity of destructive actions,
role-based access.

**Typical patterns:** data tables, filters, forms, bulk actions. Libraries such
as shadcn/ui, Material UI, or Ant Design are a good fit.

**Failure modes:** no design at all because "only we use it", then decisions get
remembered as bugs for years.

**AI angle:** the best candidate for generating almost everything from a
component library with a short spec.

**Without a UX specialist:** pick a component library and don't deviate from it.

---

## 10. Content and marketing sites

**Primary job:** inform and be found.

**UX priorities:** readability (line length, contrast, type scale), information
architecture, search-engine optimisation, performance, editor experience (the
CMS is a UX too).

**Failure modes:** unreadable text over images, navigation that mirrors the org
chart, sites that nobody can edit.

**AI angle:** content generation at scale tends to produce bland, repetitive
text. Editorial review is required.

**Without a UX specialist:** card-sort the navigation with five people, and
write for scanning.

---

## 11. Collaborative and real-time tools

**Primary job:** work together on shared artefacts (boards, documents,
planning).

**UX priorities:** presence and awareness, conflict handling, offline and sync
state, undo history, notifications without noise.

**Failure modes:** silent overwrites, unclear sync state, noisy notifications.

**AI angle:** AI participants (assistants editing shared content) add new
questions of attribution and undo.

**Without a UX specialist:** make state visible (saved, saving, offline,
conflict) and make everything undoable.

---

## Cross-cutting observations

1. **Density versus clarity:** a dashboard for specialists and a customer portal
   need opposite density settings.
2. **Expertise versus discoverability:** LOB tools favour efficiency for
   experts, public services favour discoverability for anyone.
3. **Cost of error** drives the amount of validation and research. HMIs and
   medical devices need formal processes, landing pages can be iterated quickly.
4. **AI-generated defaults skew towards marketing-site aesthetics** (big
   headings, cards, gradients). That's right for type 1 and 10, but a poor fit
   for 2, 3, 5 and 9.

## Discussion prompts

1. Which of these types do we deliver most often? Which do we deliver without
   any UX expertise?
2. Which types are highest-risk for AI-generated UI?
3. Is there a type missing that matters for our customers?
