---
title: UI states
description: The states every view of the web application must handle, and how each is
  presented.
---

Most real usage happens outside the happy path. Every view handles these states.
The exact wording and visuals follow
[`DESIGN.md`](https://github.com/<owner>/<repo>/blob/main/apps/web/DESIGN.md).

| State            | What the user sees                                                | Rule                                                        |
| :--------------- | :---------------------------------------------------------------- | :---------------------------------------------------------- |
| Loading          | <Skeleton matching the final layout>                              | No spinner-only screens, no layout shift when data arrives. |
| Empty            | Why it is empty and what to do next                               | An empty screen is an invitation to act.                    |
| Error            | What failed, what to do, a retry                                  | Keep already loaded data visible. Never blame the user.     |
| Stale or offline | <How freshness is shown, last known values greyed with timestamp> | Never show old data as current.                             |
| No permission    | Which role is needed                                              |                                                             |
| Partial          | <What is shown when only some data is available>                  |                                                             |

## Why this is a concept page

The same rules apply to every screen, so they are described once here and
checked in review (see the [UX review guide](../../../guides/ux-review/)).
