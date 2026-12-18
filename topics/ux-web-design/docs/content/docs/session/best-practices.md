---
title: 'Best practices for UX and web design, with AI'
description:
  'Foundations, building with AI, building AI features, and a critique
  checklist.'
sidebar:
  label: '05 Best practices'
  order: 5
---

**Goal of this section (10 min):** a practical, short set of rules that raise
the quality floor, followed by the specific guidance for working with AI, both
when building _with_ AI and when building _AI features_.

## Part A: Foundations that always apply

### 1. Start with people and tasks

- Write down **who** uses it, **what** they are trying to do, and **in what
  context** (device, environment, time pressure).
- Prioritise the **top three tasks**. Design these first and best.
- Talk to at least a few real users. Five participants find most major usability
  problems in a qualitative test.

### 2. Apply established heuristics

Nielsen's 10 usability heuristics are still the best low-cost checklist:

1. Visibility of system status
2. Match between system and the real world
3. User control and freedom
4. Consistency and standards
5. Error prevention
6. Recognition rather than recall
7. Flexibility and efficiency of use
8. Aesthetic and minimalist design
9. Help users recognise, diagnose and recover from errors
10. Help and documentation

### 3. Build a visual system, not individual screens

- Define **design tokens**: colour, type scale, spacing, radius, elevation,
  motion.
- Use a small, consistent set. A type scale with 6 to 8 steps and a spacing
  scale on a 4 or 8 px grid are enough for most products.
- Use **semantic** names (`color-status-critical`) rather than visual names
  (`red-500`) in components.
- Reuse components. A new component should be an exception, not a habit.

### 4. Design every state, not only the happy path

For every view, ask: _loading, empty, partial, error, offline, stale, no
permission, too much data._ Most real usage happens in these states.

### 5. Typography and layout carry most of the quality

- Body text of 16 px or larger, line length under about 75 characters, enough
  line height.
- Clear hierarchy: one dominant element per view, then secondary, then tertiary.
- Whitespace is a tool for grouping, not wasted space.
- Align to a grid. Inconsistent alignment is the quickest tell of an amateur UI.

### 6. Accessibility is a baseline

- Target **WCAG 2.2 AA**: colour contrast (4.5:1 for body text, 3:1 for large
  text and UI components), keyboard operability, visible focus, text
  alternatives, target size (minimum 24×24 CSS px), labels for form controls.
- Never rely on colour alone. Add icons, labels or patterns.
- Respect `prefers-reduced-motion` and user font-size settings.
- Use semantic HTML first. ARIA is a repair tool, not the starting point.
- Automated tools find roughly a third to half of issues. Also test with
  keyboard and screen reader.

### 7. Performance is UX

- Measure **Core Web Vitals**: LCP ≤ 2.5 s, INP ≤ 200 ms, CLS ≤ 0.1 (at the 75th
  percentile of real users).
- Budget images, fonts and JavaScript. Reserve space for late-loading content.
- Perceived performance: skeletons, optimistic updates, streaming.

### 8. Responsive by default

- Design **mobile-first**, then enhance. For data-heavy UIs, decide deliberately
  what changes on small screens (table becomes list, filters move into a sheet)
  rather than shrinking.
- Test at real breakpoints and on real devices.

### 9. Write the words

- Interface text is design. Use the user's vocabulary, active voice and specific
  button labels ("Save changes", not "Submit").
- Error messages say what happened and how to fix it. Empty states say what to
  do next.
- Keep terminology consistent: the same thing has the same name everywhere.

### 10. Test and iterate

- Test early with rough prototypes. Test again with the real thing.
- Mix methods: usability tests (why), analytics (what), surveys (how many).
- Record decisions and rationale. Today's "why is it like this?" is tomorrow's
  regression.

---

## Part B: Best practices when building _with_ AI

AI tools generate UI quickly. They generate average UI, based on what's common
in their training data. These practices make the difference between average and
good.

### 1. Don't prompt for "a nice design". Provide constraints.

An open prompt makes the model choose every decision. Common defaults: the same
card layout, gradient accents, a certain font, big KPI numbers. Constraints turn
each decision into a human one.

**What to provide:** users and tasks, tokens, component library, status
semantics, layout, states, content rules, accessibility requirements, things to
avoid.

### 2. Put design decisions in a file, not in the prompt

- A **design spec** (`DESIGN.md`) that lives in the repository, is versioned,
  reviewed and reused. See [tooling](../tooling/).
- Machine-readable where possible (tokens in a structured format, plus prose
  explaining intent).
- Referenced from `AGENTS.md` or `CLAUDE.md` so every session picks it up.

### 3. Use skills and rules for repeatable behaviour

- A design **skill** encodes a working method (plan, review, build, critique)
  rather than a style.
- Be aware that a skill has opinions. Anthropic's `frontend-design` skill pushes
  towards distinctive, non-generic aesthetics. That's valuable for a landing
  page and potentially in conflict with a conservative operational dashboard or
  an existing corporate design. The brief wins, so say so in the spec.

### 4. Make the AI plan before it builds

Ask for a short design plan (tokens, layout sketch, principles) _before_ code,
and review it. Correcting a plan costs a minute, correcting a finished UI costs
an hour.

### 5. Close the loop with real evidence

- Give the agent a way to **look at its own output**: screenshots through
  Playwright or similar, then critique and fix.
- Run **automated checks** (axe, Lighthouse, type-check, lint) as part of the
  loop.
- Check at multiple viewport sizes, with keyboard only, and with the data states
  from point 4 in Part A.

### 6. Prefer your component library over generated CSS

Tell the AI which library to use and forbid reinventing buttons, inputs and
tables. Generated one-off CSS is a maintenance cost that nobody sees until
later.

### 7. Review like a designer

Use a short critique checklist on every AI-generated screen:

- [ ] Can I tell in 5 seconds what this screen is for and what to do next?
- [ ] Is there a clear hierarchy? Is the most important thing the most
      prominent?
- [ ] Does it answer the user's real question, or just display data?
- [ ] Are all states handled (loading, empty, error, stale)?
- [ ] Is it consistent with the design spec? (spacing, colour, type, components)
- [ ] Does it work with keyboard only? Is contrast sufficient? Is colour the
      only signal anywhere?
- [ ] Does it work at 360 px and at 1440 px width?
- [ ] Is the content real and specific, or generic placeholder copy?
- [ ] Is anything here only decoration?

### 8. Know the "AI look" and decide whether you want it

Common tells: identical rounded cards with soft shadow, gradient washes, a big
number with a small label and an accent, tracked-out all-caps eyebrow labels,
em-dash label patterns, fade-up animation on every section, a cream background
with a serif and a terracotta accent. They aren't wrong, but they're defaults
rather than choices.

### 9. AI is not a substitute for user research

A model can simulate user feedback. It can't tell you what your real users do.
Use AI to **prepare and synthesise** research (interview guides, transcript
summaries, affinity clustering), and keep real users in the loop. Treat
synthetic personas as hypotheses.

### 10. Keep humans accountable

Someone must own accessibility, legal compliance (for example the Swiss
Disability Equality Act and the European Accessibility Act for relevant
services) and safety-critical UI. "The AI generated it" is not an answer.

---

## Part C: Best practices when building _AI features_

When the product contains AI (assistants, recommendations, summaries, agents).
Based on the Microsoft HAX guidelines for human-AI interaction and the Google
PAIR guidebook.

| Principle                       | In practice                                                                             |
| ------------------------------- | --------------------------------------------------------------------------------------- |
| Set expectations                | Say what the system can do and how well. Onboard with examples.                         |
| Show your work                  | Cite sources, show what data was used, show which actions were taken.                   |
| Keep the user in control        | Edit, undo, stop, and approve before irreversible actions.                              |
| Make errors recoverable         | Assume the AI will be wrong. Make it cheap to notice and cheap to correct.              |
| Calibrate trust                 | Don't present uncertain output with certainty. Design confidence cues honestly.         |
| Provide feedback paths          | Easy way to say "this was wrong", and show that it was acted on.                        |
| Match the interface to the task | A chat box is not always right. Consider inline suggestions, structured forms, buttons. |
| Handle latency                  | Stream, show progress, allow background work.                                           |
| Protect privacy                 | Explain what is stored and what is sent where. Provide controls.                        |
| Avoid dark patterns             | Don't use personalisation or AI to manipulate.                                          |

Ask: **what is the cost of a wrong answer here?** The higher the cost, the more
review, confirmation and transparency the interface needs.

---

## Part D: Domain-specific reminders

Short reminders that tie back to [application types](../application-types/):

- **Dashboards:** start from questions, not from data. Thresholds, freshness,
  drill-down, a table alternative for every chart.
- **LOB:** optimise for the tenth use, not the first. Keyboard, bulk actions,
  defaults.
- **E-commerce:** the costs shown upfront, guest checkout, mobile forms.
- **HMI / kiosk mode:** large targets, no hover, colour never alone,
  consequence-aware actions, a way out of every screen, test with the real
  device.
- **Public services:** plain language, accessibility, save-and-resume.
- **Web-based mobile apps:** thumb reach, platform navigation, offline and error
  states, test on real phones, VoiceOver and TalkBack.
- **Every public-facing app:** accessibility is part of the definition of done
  (keyboard path, contrast, labels, axe and Lighthouse, one manual screen-reader
  pass).
- **AI features:** control, transparency, recoverability.

## One-slide summary

1. Know the users and top three tasks.
2. Define a small design system and write it down.
3. Design all states.
4. Accessibility and performance are baseline.
5. With AI: constrain it, plan first, close the loop with evidence, review like
   a designer.
6. With AI features: control, transparency, recoverability.

## Discussion prompts

1. Which of these do we already do on every project? Which never?
2. What would be the smallest change in how we use AI coding tools that would
   improve UI quality?
3. Where should we draw the line between "an engineer can decide" and "get a
   specialist"?
