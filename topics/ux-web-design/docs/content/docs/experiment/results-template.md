---
title: 'Experiment results (template)'
description: 'Template for recording the results of the experiment.'
sidebar:
  label: 'Results template'
  order: 5
---

> Copy this page to `docs/content/docs/experiment/results.md` and fill it in, so
> the results are published with the site. Screenshots go to
> `experiment/runs/<run-id>/screenshots/` (committed), the generated projects
> themselves stay outside the repository.

## Setup

| Item                               | Value |
| ---------------------------------- | ----- |
| Date of runs                       |       |
| Harness and version                |       |
| Model and version                  |       |
| Reasoning or effort settings       |       |
| Skill commit (`anthropics/skills`) |       |
| Spec commit (this repo)            |       |
| Runs per condition                 |       |
| Deviations from protocol           |       |

## Run log

| Run ID | Condition | Valid? | Duration | Tokens / cost | Plan before code? | Screenshots taken by agent? | Notes |
| ------ | --------- | ------ | -------- | ------------- | ----------------- | --------------------------- | ----- |
| A1     | A         |        |          |               |                   |                             |       |
| A2     | A         |        |          |               |                   |                             |       |
| A3     | A         |        |          |               |                   |                             |       |
| B1     | B         |        |          |               |                   |                             |       |
| B2     | B         |        |          |               |                   |                             |       |
| B3     | B         |        |          |               |                   |                             |       |

## Layer 1: objective measurements

| Run | Builds | Lighthouse perf | Lighthouse a11y | axe violations | Keyboard (pass of 3) | H-scroll at 360 | JS+CSS gzip | Deps added |
| --- | ------ | --------------- | --------------- | -------------- | -------------------- | --------------- | ----------- | ---------- |
| A1  |        |                 |                 |                |                      |                 |             |            |
| A2  |        |                 |                 |                |                      |                 |             |            |
| A3  |        |                 |                 |                |                      |                 |             |            |
| B1  |        |                 |                 |                |                      |                 |             |            |
| B2  |        |                 |                 |                |                      |                 |             |            |
| B3  |        |                 |                 |                |                      |                 |             |            |

## Layer 2: checklist (of 22)

| Run | Score | Notes |
| --- | ----- | ----- |
| A1  |       |       |
| A2  |       |       |
| A3  |       |       |
| B1  |       |       |
| B2  |       |       |
| B3  |       |       |

## Layer 3: blind ratings (median of raters, 1 to 5)

| Run | Hierarchy | Domain fit | Info design | Consistency | Type & spacing | Responsive | Trust & polish | Distinctive |
| --- | --------- | ---------- | ----------- | ----------- | -------------- | ---------- | -------------- | ----------- |
| A1  |           |            |             |             |                |            |                |             |
| A2  |           |            |             |             |                |            |                |             |
| A3  |           |            |             |             |                |            |                |             |
| B1  |           |            |             |             |                |            |                |             |
| B2  |           |            |             |             |                |            |                |             |
| B3  |           |            |             |             |                |            |                |             |

**Forced-choice ("which would you rather inherit?"):** A chosen \_\_ times, B
chosen \_\_ times, out of \_\_ comparisons.

## Audience prediction versus result

Collected live before the reveal.

| Question                                    | Audience vote | Result |
| ------------------------------------------- | ------------- | ------ |
| Which condition looks more "designed"?      |               |        |
| Which is more usable?                       |               |        |
| Which is more accessible (axe, keyboard)?   |               |        |
| Which has more distinctive visual identity? |               |        |

## Observations

- What did B do better?
- What did A do better, if anything?
- Where did the skill conflict with the spec?
- What did the spec contribute that the skill couldn't (domain content,
  thresholds, vocabulary)?
- What did neither fix?
- Surprises:

## Conclusions and next steps

-
