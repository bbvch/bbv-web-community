---
title: Slide deck
description:
  The slide deck for the 60-minute version of the session, with links to the
  deep-dive pages.
sidebar:
  label: Slide deck
  order: 100
---

The session is too broad to cover in depth, so the deck gives the **60-minute
overview**. Every content slide has a "Deep dive" link to the page in this
documentation that goes further.

**[Open the slide deck](../../slides/)** (opens the deck built from `slides/`)

## What is in it

| Part                          | Slides | Minutes | Deep dive                                                             |
| ----------------------------- | ------ | ------- | --------------------------------------------------------------------- |
| Opening, goals, agenda        | 5      | 3       | [Agenda](../agenda/)                                                  |
| What are UX and web design?   | 5      | 5       | [01](../ux-vs-web-design/)                                            |
| Types of web applications     | 6      | 8       | [02](../application-types/)                                           |
| Maturity and customer context | 4      | 7       | [03](../maturity-levels/), [04](../scenario-matrix/)                  |
| Exercise                      | 3      | 10      | [04](../scenario-matrix/)                                             |
| Best practices, with AI       | 8      | 10      | [05](../best-practices/)                                              |
| Tooling                       | 5      | 5       | [06](../tooling/)                                                     |
| The experiment                | 7      | 10      | [07](../the-experiment/)                                              |
| UX documentation in a project | 3      | 3       | [08](../ux-docs-in-a-project/)                                        |
| Wrap-up                       | 4      | 2       | [References](../../references/)                                       |
| Appendix (backup)             | 6      | n/a     | All twelve application types, self-assessment, heuristics, hypotheses |

Speaker notes with talk track and timing are in the presenter view.

## The results slides are a first round

The three results slides in `slides/pages/07-experiment.md` show the **first
round: one run per condition** (A1 and B1), taken from the
[experiment results](../../experiment/results/). The screenshots are copies of
`experiment/runs/*/screenshots/1440-viewport.png` in
`slides/public/experiment/`. After the remaining runs and the blind ratings,
update the screenshots and the table, and replace "one run each" with the min,
median and max.

## Work with the deck

The deck is a [Slidev](https://sli.dev) project in `slides/`, based on the
company slide template (default theme, logo, `pages/` split per section). It has
its own dependencies and does not share the site's toolchain.

```sh
pnpm slides:install   # once
pnpm slides:dev       # present and edit at http://localhost:3030 (press o for the overview, p for presenter mode)
pnpm slides:build     # static deck in public/slides/, served by the site at /slides/
pnpm slides:export    # PDF next to the repository (needs a Playwright browser)
pnpm build:all        # deck and site together
```

Edit `slides/pages/*.md`. Each file is one section. A slide shows its deep-dive
link with `<DeepDive to="session/tooling" label="06 Tooling" />`. The link is
relative to the deck, so it works wherever the site is hosted.
