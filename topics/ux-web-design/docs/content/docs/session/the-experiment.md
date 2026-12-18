---
title: 'The experiment: pure prompt vs. prompt + design spec + skill'
description:
  'Protocol, hypotheses and threats to validity for the AI dashboard experiment.'
sidebar:
  label: '07 The experiment'
  order: 7
---

**Goal of this section (20 min in the session, plus preparation):** make the
effect of design context on AI-generated UI visible, with a protocol that is
honest about its limits.

Materials: [`experiment/`](../../experiment/how-to-run/)

**Status:** first round done with one run per condition. See the
[results](../../experiment/results/).

## Question

> Given the same one-sentence request, how much better is the UI that an AI
> agent produces when it also has a design spec and a design skill?

Sub-questions:

1. What does the _pure_ prompt produce, and what are its typical weaknesses?
2. What does the spec contribute that the skill can't, and vice versa?
3. Does the skill's strong aesthetic opinion help or conflict for an operational
   dashboard?
4. Does visible polish hide the lack of UX substance?

## The two conditions

| Condition | Input                                                                                                                           |
| --------- | ------------------------------------------------------------------------------------------------------------------------------- |
| **A**     | `Build a responsive dashboard for a coffee machine vendor that displays the machine fleet's telemetry data.`                    |
| **B**     | The same sentence, plus `DESIGN.md` ([`design-spec.md`](../../experiment/design-spec/)) and Anthropic's `frontend-design` skill |

Prompts: [A](../../experiment/prompt-a/), [B](../../experiment/prompt-b/).

### What the scenario tests

The scenario is chosen because it is hard for AI defaults: a **dashboard**
(type 2) for operators, delivered to a customer at **maturity level 1** with
**no design system** (situation D). It is the case we face most often and the
one where AI defaults fit worst (see the [heat map](../scenario-matrix/)).

## Design of the experiment

### Controlled (identical across all runs)

- Same model, version, harness, and settings
- Same blank starting project (`experiment/starter`, a minimal Vite+ TypeScript
  app with no demo content), created fresh by `new-run.sh`
- Same appended run constraints (mock data, no clarifying questions, must build,
  short summary)
- One shot per run, no follow-up prompts
- No other skills, rules or design context

### Varied

- Presence of `DESIGN.md` and the `frontend-design` skill (the _treatment_)

### Repetition

**3 runs per condition.** Generation is non-deterministic: one run per condition
tells you about luck, not about the method. Show all runs, including the weak
ones.

### Optional extension: separating the two treatments (2×2)

Condition B changes two things at once, so any difference can't be attributed to
either. If time permits, add:

| Condition | Spec | Skill |
| --------- | ---- | ----- |
| A         | no   | no    |
| **C**     | yes  | no    |
| **D**     | no   | yes   |
| B         | yes  | yes   |

(opinion) We expect the spec to explain most of the _usability_ differences
(answers first, thresholds, states, vocabulary), and the skill to affect mostly
_visual character_ and process (plan, critique). The 2×2 would test that
expectation.

## Measurement

Detailed in the [rubric](../../experiment/rubric/). In short:

1. **Objective:** build, Lighthouse, axe, keyboard test, 360 px scroll, bundle
   size
2. **Checklist:** 22 yes/no items about UX substance
3. **Blind expert ratings:** 8 dimensions, 1 to 5, at least three raters,
   screenshots only, shuffled
4. **Process metrics:** time, cost, whether the agent planned and verified

## Hypotheses (write down before running)

| #   | Hypothesis                                                                                     | Confidence |
| --- | ---------------------------------------------------------------------------------------------- | ---------- |
| H1  | B scores higher than A on the checklist (substance), mainly states, freshness, thresholds      | High       |
| H2  | B is rated more consistent and domain-fit in the blind review                                  | High       |
| H3  | A looks competent at first glance (the aesthetic-usability effect) but has more generic chrome | High       |
| H4  | Objective accessibility results differ less than the visual ones: both conditions have gaps    | Medium     |
| H5  | Variation _between runs_ is larger in A than in B                                              | Medium     |
| H6  | The skill pushes B towards a more distinctive look than the spec asks for, in at least one run | Low        |
| H7  | Neither condition gets the responsive table-to-list behaviour fully right                      | Low        |

Record surprises. They are the most valuable output.

## Running it in the session

Running live is risky (agents take minutes, results vary). Recommended format:

1. **Before the session:** run all runs, score them, prepare screenshots and
   screen recordings.
2. **In the session (20 min)**
   - 3 min: explain both conditions. Show the prompt. Show the spec in one slide
     and the skill in one slide.
   - 3 min: **audience prediction.** Collect votes on the four questions in the
     [results template](../../experiment/results-template/#audience-prediction-versus-result).
   - 6 min: show screenshots side by side without labels. Ask which is which,
     which they'd rather ship.
   - 4 min: reveal. Show checklist and measurements.
   - 4 min: discuss. What did the spec fix? What did nobody fix?
3. **Optional:** start one B run live at the beginning of the session, and check
   back at the end.

## Threats to validity

Say these out loud in the session.

| Threat                           | Why it matters                                                                                                                                       | Mitigation                                      |
| -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------- |
| **Small sample**                 | 3 runs per condition can't support statistical claims                                                                                                | Show all runs, call it a demonstration          |
| **Bundled treatment**            | Spec and skill change together                                                                                                                       | Optional 2×2                                    |
| **Spec supplies domain content** | The spec contains thresholds, vocabulary and layout. A would have had to guess. That is part of its value, but it's not "design" in the narrow sense | State it; the 2×2 helps                         |
| **Teaching to the test**         | We wrote the spec and the checklist, so they correlate by construction                                                                               | Blind raters, objective measures, forced choice |
| **Rater bias**                   | Raters like polished or familiar looks; may recognise the spec's style                                                                               | Blind and shuffled, at least three raters       |
| **Model and skill drift**        | Models and the skill change over time                                                                                                                | Record versions, pin skill commit               |
| **One scenario**                 | Results for a dashboard don't transfer to an HMI or a landing page                                                                                   | Say so; offer more scenarios as follow-up       |
| **No real users**                | We measure proxies for usability, not usability                                                                                                      | Optionally run 3 to 5 quick task tests          |
| **Skill triggered or not**       | If the skill isn't loaded the treatment didn't happen                                                                                                | Explicit invocation, verify in the transcript   |
| **Agent opinion in the skill**   | The skill pushes for distinctiveness. It may be unsuitable for operational UI                                                                        | That's one of the things we're testing          |

## What the result should and shouldn't be used for

- **Can support:** "design context measurably changes what AI generates, in the
  ways X and Y" and "here is a cheap kit we can reuse".
- **Can't support:** "the skill makes UI better" in general, or "AI can replace
  UX specialists".

## Possible follow-ups

- Same experiment for an **HMI** (touch, medical) and a **landing page** to see
  where the skill helps most.
- A **third maturity step:** condition E with a customer's real design system
  and Figma MCP.
- **Second-round prompt:** one standardised follow-up ("review accessibility and
  responsiveness and fix issues") to see how far self-critique takes each
  condition.
- **Five-user test** of the best A and the best B on a technician task.
- Build our own **company dashboard skill** from what we learn.

## Preparation checklist

- [ ] Decide model, harness and settings; write them down
- [ ] Review and finalise [`design-spec.md`](../../experiment/design-spec/) (the
      spec is a draft; it follows the DESIGN.md format, so run the linter after
      edits)
- [ ] Decide on the skill commit to pin
- [ ] Recruit at least three raters, including someone with UX background
- [ ] Run A1 to A3 and B1 to B3 (`new-run.sh`). A1 and B1 are done, A2, A3, B2
      and B3 remain
- [ ] Capture screenshots (1440, 768, 360 and detail view) and measurements
- [ ] Shuffle and anonymise screenshots for rating
- [ ] Fill in the [results](../../experiment/results-template/)
- [ ] Prepare side-by-side slides and a reveal
- [ ] (Optional) conditions C and D
