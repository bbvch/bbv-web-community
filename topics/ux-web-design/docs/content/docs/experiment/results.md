---
title: 'Experiment results'
description:
  'Results of the first run of the experiment: one run each of condition A (pure
  prompt) and B (spec and skill).'
sidebar:
  label: 'Results'
  order: 6
---

> **Status: first round, one run per condition (A1 and B1).** The protocol asks
> for three runs each, so nothing here is more than an illustration. Layers 1, 2
> and 4 are filled in. Layer 3 (blind ratings), the forced choice and the
> audience vote are **not done yet**. Everything marked "scored by the
> assistant" was scored by the AI assistant that prepared this page, not blind,
> and the checklist was written together with the spec (see
> [threats to validity](../../session/the-experiment/#threats-to-validity)).

Per-run files (screenshots, run info, the agent's own report) are in
`experiment/runs/<run-id>/` in the repository. Measurements were taken on
`vp build` output served with `vp preview`, in Chrome for Testing (Playwright),
by script.

## Side by side

First viewport at 1440 px. Condition A is on the left, B on the right.

| A1: pure prompt                                                                | B1: spec and skill                                                             |
| ------------------------------------------------------------------------------ | ------------------------------------------------------------------------------ |
| ![A1 at 1440 px](../../../../experiment/runs/A1/screenshots/1440-viewport.png) | ![B1 at 1440 px](../../../../experiment/runs/B1/screenshots/1440-viewport.png) |

Machine detail:

| A1: pure prompt                                                                             | B1: spec and skill                                                                          |
| ------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- |
| ![A1 machine detail at 1440 px](../../../../experiment/runs/A1/screenshots/1440-detail.png) | ![B1 machine detail at 1440 px](../../../../experiment/runs/B1/screenshots/1440-detail.png) |

At 360 px (first viewport, then detail view):

| A1                                                                                                                                                             | B1                                                                                                                                                             |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| ![A1 at 360 px](../../../../experiment/runs/A1/screenshots/360-viewport.png) ![A1 detail at 360 px](../../../../experiment/runs/A1/screenshots/360-detail.png) | ![B1 at 360 px](../../../../experiment/runs/B1/screenshots/360-viewport.png) ![B1 detail at 360 px](../../../../experiment/runs/B1/screenshots/360-detail.png) |

The 768 px and state screenshots (empty, and for B the failed refresh) are in
`experiment/runs/*/screenshots/`.

## Setup

| Item                               | Value                                                                                                         |
| ---------------------------------- | ------------------------------------------------------------------------------------------------------------- |
| Date of runs                       | 17 Dec 2026                                                                                                   |
| Harness and version                | Not recorded                                                                                                  |
| Model and version                  | Not recorded                                                                                                  |
| Reasoning or effort settings       | Not recorded                                                                                                  |
| Skill commit (`anthropics/skills`) | `c82f95bc9d46711013adb11f692bcd915f559ce0`                                                                    |
| Spec commit (this repo)            | `f4d89dd` (file hash `830b9c72b264`, identical to the `DESIGN.md` in B1). Project created from repo `af5de82` |
| Runs per condition                 | 1 (protocol: 3)                                                                                               |
| Deviations from protocol           | See [below](#deviations-from-the-protocol)                                                                    |

## Run log

| Run ID | Condition | Valid?                                            | Duration                       | Tokens / cost | Plan before code? | Screenshots taken by agent? | Notes                                                                            |
| ------ | --------- | ------------------------------------------------- | ------------------------------ | ------------- | ----------------- | --------------------------- | -------------------------------------------------------------------------------- |
| A1     | A         | Yes (see deviations for one open point)           | About 10 min (file timestamps) | Not recorded  | Not recorded      | Yes (headless Chrome)       | Named the product "Calibro". Own mock data (`data.ts`) and two font packages     |
| A2, A3 | A         | Not run                                           |                                |               |                   |                             |                                                                                  |
| B1     | B         | Yes by the agent's report; transcript not checked | About 13 min (file timestamps) | Not recorded  | Not recorded      | Yes (headless Chrome)       | Preact and IBM Plex Sans added. Follows the spec's tokens, states and vocabulary |
| B2, B3 | B         | Not run                                           |                                |               |                   |                             |                                                                                  |

Durations are estimates from file modification times (first dependency change to
last build). Replace them with the real figures if the transcripts have them.

## Layer 1: objective measurements

| Run | Builds | Lighthouse perf | Lighthouse a11y | axe violations (1440 / 360 px)                                                                   | Keyboard (pass of 3) | H-scroll at 360 | JS+CSS gzip | Deps added                                       |
| --- | ------ | --------------- | --------------- | ------------------------------------------------------------------------------------------------ | -------------------- | --------------- | ----------- | ------------------------------------------------ |
| A1  | Yes    | 96              | 100             | 1 serious (`scrollable-region-focusable`) / 0                                                    | 3                    | No              | 17.6 kB     | 2 (Hanken Grotesk, Instrument Serif, fonts only) |
| B1  | Yes    | 76              | 98              | 1 moderate (`heading-order`) / 1 moderate plus 120 nodes serious (`label-content-name-mismatch`) | 3                    | No              | 30.3 kB     | 2 (Preact, IBM Plex Sans)                        |

- **Lighthouse:** mobile profile, median of 3. Best practices was 100 for both.
  The performance score is stable for B1 (76 on all three runs). Cause:
  cumulative layout shift of 0.73, because B1 shows skeletons for about 0.8 s
  and then swaps in much taller content. A1 had a layout shift of 0.13. Both
  have LCP of 1.4 s or less and almost no blocking time (B1: 70 ms).
- **axe:** home page, default rule set. `label-content-name-mismatch` in B1
  means the accessible name of the machine buttons does not contain the visible
  text, which matters for voice control. For A1, the flagged region is a
  scrollable container that cannot be focused. Colour contrast is reported by
  axe as "needs review" for both, so it was computed separately (below).
- **Keyboard:** tested by script, three tasks: filter, open a machine, close the
  detail view. Both pass. A1 opens a slide-over or side panel and returns focus
  to the row on Esc. B1 uses a native `<dialog>` with focus on Close and returns
  focus to the row on Esc. A1's fleet strip is deliberately pointer-only (the
  chips and table give the same information).
- **Tap targets at 360 px:** A1 has 19 of 45 interactive elements under 44×44 px
  (chips and buttons are about 33 px high). B1 has 7 of 146 (the skip link and
  the inline machine-name buttons). B1's spec asks for 44 px targets on touch.
- **Contrast:** computed for all distinct text and background pairs on the home
  page at 1440 px: 9 pairs in A1 and 15 in B1, none under the WCAG AA minimum.
  The lowest are 4.79:1 (A1, warning temperature in orange) and 5.07:1 (B1, link
  colour). This is an automated check on the light theme only, B1's dark theme
  is untested.
- **Bundle:** gzip sizes are JS plus CSS from the build output. A1: 11.15 kB JS
  and 6.46 kB CSS. B1: 25.05 kB JS and 5.21 kB CSS. Fonts come on top: B1 loads
  three IBM Plex Sans files (about 71 kB). A1 loads only the subsets it needs.
- **Code size** (`src/`, including CSS): A1 about 2,300 lines (1,027 CSS, 506
  mock data). B1 about 5,180 lines (1,538 CSS).

## Layer 2: checklist (of 22), scored by the assistant, not blind

| Run | Score | Notes                                                                                                                                                                                                                                                                                                                            |
| --- | ----- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| A1  | 17    | Missing: loading state, error or stale-data state, filter by site (search only), filter state in the URL (only the selected machine is in the hash). Normal state is not quiet: the fleet strip shows 25 solid green blocks. Text alternatives exist as summaries (`role="img"`), not as a table, except for the pressure chart. |
| B1  | 22    | All items met. Nothing was found that contradicts an item, but see the caveat: the checklist and the spec were written together.                                                                                                                                                                                                 |

Both runs score 3 of 3 on "answers, not data", "data visualisation",
"responsive" and "content".

## Layer 3: blind ratings

Not done. This needs at least three raters who see shuffled, anonymised
screenshots. The raw material is in `experiment/runs/*/screenshots/`. Until
then, **there is no judgement about "looks better" in this page**, only the
observations below.

**Forced choice ("which would you rather inherit?"):** not done.

## Layer 4: process notes

| Run | Dependencies          | Plan before code | Verification by the agent                                                                          | Deviations from `DESIGN.md`                                                                                               |
| --- | --------------------- | ---------------- | -------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| A1  | Two font packages     | Not recorded     | Headless Chrome at 390, 820 and 1440 px, `vp lint`, build. Found and fixed 5 bugs                  | Not applicable                                                                                                            |
| B1  | Preact, IBM Plex Sans | Not recorded     | Headless Chrome at 360, 390, 768, 1024, 1440 px, light and dark, `vp check`, build. Fixed 8 issues | Added an alert-type filter (spec names it only in the task list); assumed a water-supply threshold the spec does not give |

Both agents also wrote a report (`agent-report.md` in each run folder). These
are the agents' own words and were not checked line by line. Where a claim was
checked, it held (build output, sizes, line counts, states). One did not: see
the next section.

## Deviations from the protocol

- **One run per condition instead of three.** No spread can be shown, so H5
  (variation between runs) can't be assessed.
- **Model, harness and settings were not recorded**, and no transcripts were
  saved with the results. Whether B1 actually read `DESIGN.md` and loaded the
  skill is therefore judged only from its report and output. The output follows
  the spec closely (tokens, thresholds, strings, states), and the report
  mentions the skill's "template tells", so the treatment very likely happened.
  Check the transcript before publishing a claim.
- **A1's report contradicts the project files.** It says `data.ts` was
  "pre-existing" and that both fonts were "already in the starter's
  dependencies". The starter in this repository has neither (`src/main.ts` is
  empty, no `dependencies`). The files were created at 08:11 to 08:12, after the
  project was set up. So they are part of A1's output, and they are counted
  here. The most likely explanation is that the agent's context was split
  between phases, but it can't be confirmed without the transcript.
- **An extra report file.** The prompt asks for a summary of at most five lines.
  The `REPORT.md` files were written about 28 minutes after the last build,
  which suggests a follow-up prompt after the run. This doesn't change the
  generated apps, but strictly it breaks "one shot, no follow-ups" for the
  report.
- **Checklist scored by one person, not blind.** The measurements are scripted
  and repeatable. The checklist scores are judgement.

## Hypotheses against the first result

One run each, so these are first impressions. None is confirmed.

| #   | Hypothesis                                                                | First result                                                                                                                                                                        |
| --- | ------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| H1  | B scores higher on the checklist, mainly states, freshness and thresholds | **Consistent:** 22 vs 17. The gaps in A1 are states (loading, error), URL state and the site filter. Freshness and thresholds were already present in A1                            |
| H2  | B is rated more consistent and domain-fit in the blind review             | **Open:** no blind ratings yet                                                                                                                                                      |
| H3  | A looks competent at first glance but has more generic chrome             | **Not supported by this run:** A1 is not generic. It has a clear point of view (serif headline, an espresso-brown data colour, a fleet strip). Needs the blind ratings to be sure   |
| H4  | Accessibility results differ less than the visual ones                    | **Consistent:** Lighthouse 100 vs 98, 3 of 3 keyboard tasks in both, no contrast failures. axe finds different small issues in each. B1 is better on tap targets, A1 on label match |
| H5  | Variation between runs is larger in A than in B                           | **Can't be assessed:** one run each                                                                                                                                                 |
| H6  | The skill pushes B towards a more distinctive look than the spec asks for | **Not supported:** B1 reports that the spec left the skill little room and that it kept the look plain on purpose. B1 looks less distinctive than A1                                |
| H7  | Neither condition gets the responsive table-to-list behaviour fully right | **Not supported at first look:** B1 switches to a card list below 1024 px. A1 drops columns until two remain. Both work at 360 px without horizontal scroll                         |

## Observations

- **What did B do better?** Substance around the data: designed loading, error
  and stale states with a retry, filters (including site) that live in the URL,
  a text alternative for charts ("View as table"), an action on every row
  ("Create service ticket"), 44 px touch targets, and a first screen that is a
  sorted list of what needs attention. Everything uses the spec's thresholds and
  vocabulary, so labels such as "Normal range 92 to 96 °C" are consistent.
- **What did A do better, if anything?**
  - Visual character: serif headline, one data colour, a pressure trace as a
    recognisable element.
  - A clean, fast build: Lighthouse performance 96 against 76, no layout shift
    from loading, less than half the code.
  - A side-by-side table and detail panel at 1440 px.
  - Its fleet strip gives an at-a-glance overview that B1 doesn't have.
- **Where did the skill conflict with the spec?** Per B1's own report, mainly it
  didn't need to: the spec fixed palette, type and layout, so the skill's call
  for a bold aesthetic was confined to the "Needs attention" list. (opinion) For
  an operations console that is the right outcome.
- **What did the spec contribute that the skill couldn't?** Domain content:
  thresholds, status vocabulary, the list of states, filters and the freshness
  indicator. A1 invented plausible thresholds (93 °C ±2, 25 to 31 s shots, 8 to
  10 bar), which shows that a good model already knows some of this domain.
- **What did neither fix?** Neither agent tested with a screen reader, in Safari
  or Firefox, or at 200 % zoom. Both mock datasets depend on the clock, so
  numbers change between loads. B1's dark theme was derived by eye and its
  contrast was not checked.
- **Surprises:**
  - We expected B to look more "designed". The screenshots don't show that: A1
    looks more individual and B1 looks more like a work tool (not a blind
    judgement).
  - The spec made the result heavier and slower to load: B1's skeleton swap
    causes a large layout shift. A design rule ("designed loading state")
    produced a measurable performance regression.
  - A1 scored well on automated accessibility without any instruction, so
    Lighthouse and axe are poor at telling the two apart.

## Conclusions and next steps

- This round supports one narrow claim: **given the spec, the agent produced all
  the states and navigation a UX reviewer would ask for, and without the spec it
  produced a more distinctive but thinner tool.** It doesn't support a claim
  about the skill, because spec and skill were applied together (a 2×2 would
  separate them).
- Before presenting, run A2, A3, B2 and B3 with the same model and settings,
  record model and harness this time and save the transcripts.
- Have three people rate shuffled screenshots (layer 3) and run the forced
  choice.
- Check B1's layout shift, since it contradicts the "fast and calm" intent of
  the spec.
- Collect the audience votes in the session and fill in the table below.

## Audience prediction versus result

Collected live before the reveal.

| Question                                    | Audience vote | Result (first round, one run each)                                        |
| ------------------------------------------- | ------------- | ------------------------------------------------------------------------- |
| Which condition looks more "designed"?      |               | Open (needs blind ratings). Assistant's impression: A1 is more individual |
| Which is more usable?                       |               | B1 on the checklist (22 vs 17). Not tested with users                     |
| Which is more accessible (axe, keyboard)?   |               | Roughly equal: Lighthouse 100 vs 98, keyboard 3 of 3 in both              |
| Which has more distinctive visual identity? |               | Open. Assistant's impression: A1                                          |
