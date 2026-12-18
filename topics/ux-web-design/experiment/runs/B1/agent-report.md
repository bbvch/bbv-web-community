# Run B1: Alpenbrew Fleet Console, stats and findings

Date: 17 Dec 2026. Condition B (DESIGN.md spec plus the `frontend-design`
skill).

## 1. Outcome

A responsive fleet dashboard built to DESIGN.md in Preact and TypeScript, on the
existing Vite+ project. It uses mock data generated in code and has no backend.
`vp check` (format, lint, type check) and `pnpm build` both pass.

Dependencies added: `preact` and `@fontsource/ibm-plex-sans` (self-hosted, no
font CDN). No UI kit and no chart library.

## 2. Stats

| Item                     | Value                                                                                |
| ------------------------ | ------------------------------------------------------------------------------------ |
| Source files             | 20 files in `src/`                                                                   |
| Lines (incl. CSS)        | about 5,180 (CSS about 1,540, TS/TSX about 3,640)                                    |
| JS bundle                | 74.8 kB raw, **25.0 kB gzip** (budget: about 200 kB gzip)                            |
| CSS bundle               | 23.7 kB raw, 5.2 kB gzip                                                             |
| Fonts                    | 3 × woff2 (IBM Plex Sans 400/500/600, latin), about 71 kB total                      |
| Mock fleet               | 120 machines, 25 sites, 6 regions, 3 models                                          |
| Mock status split        | 102 Online, 7 Warning, 5 Critical, 6 Offline (10 % warning or critical, 5 % offline) |
| Mock history             | 168 hourly points per machine (cups, water temperature, pump pressure)               |
| Views                    | Fleet overview, Alerts, Maintenance, Sites, Settings, machine detail, ticket dialog  |
| Breakpoints checked      | 360, 390, 768, 1024, 1440 px; light and dark                                         |
| Horizontal page overflow | 0 px at every width tested                                                           |

## 3. How the spec was applied

- **Tokens:** every colour, type size, spacing step and radius (4 / 8 px) comes
  from DESIGN.md as CSS variables. There are no shadows except on overlays
  (drawer, sheet, dialog, toast).
- **Answers before data:** the first screen leads with a sentence ("18 of 120
  machines need attention, 5 critical, 6 offline, 7 warning") and the _Needs
  attention_ list. Rows are sorted by severity, then duration. Each row has a
  status badge, machine, site, plain-language reason, duration and one action.
- **Never colour alone:** each status has a label and its own icon shape (tick
  circle, triangle, octagon with `!`, dashed circle). One badge component is
  used everywhere.
- **Quiet by default:** Online is shown in neutral grey with no fill. Only
  abnormal states get colour and weight. Critical rows are tinted.
- **Freshness and states:**
  - The "Updated hh:mm:ss, n min ago" indicator is shown in the page header.
  - Initial load uses skeletons.
  - A failed refresh shows an error banner with Retry, keeps the old data, and
    marks it stale (`?simulate=error`).
  - Stale machines show "Data from 08:22, 6 min ago" on each reading.
  - Offline machines show greyed last-known values with a timestamp.
  - The no-permission state is on Settings.
- **Accessibility:**
  - Real `<table>` with `aria-sort`, and a sticky header that sits below the
    sticky filter bar.
  - Native `<dialog>` for the drawer, ticket dialog and nav sheet, which gives
    focus trapping and Esc to close.
  - 2 px accent focus ring.
  - Touch targets of 44 px below 1024 px.
  - Reduced motion and dark mode are respected.
  - Charts support arrow-key reading, show exact values in a visible readout,
    and have a "View as table" toggle.
  - Sparklines have text alternatives such as "peak 14 cups at 08:00, rising".
  - Critical alerts that arrive after a refresh go to an assertive live region.
- **Content:** all strings are in `src/strings.ts`. Numbers use `Intl` with
  `de-CH` (1’234), times are 24 h, the time zone is Europe/Zurich, and the date
  format is `16 Dec 2026`.
- **Layout:** left rail at 1024 px and above. Below that, a top bar with a menu
  sheet, a collapsible "Filters (n applied)" panel, and a machine list instead
  of the table. The detail view is a drawer at 1024 px and above and a full page
  below.

## 4. Design decisions

- The spec fixes palette, type and layout, so the `frontend-design` skill had
  little room. I spent the "one bold thing" on the _Needs attention_ list and
  kept the rest plain, as principle 6 asks.
- I avoided the skill's template tells: no cream and terracotta, no all-caps
  eyebrow labels, no identical KPI cards, no decorative motion, no gradients.
- The fleet summary is one panel with four status buttons that act as filters,
  not a row of equal cards. It also holds the usage chart and the maintenance
  share.

## 5. Assumptions

- Water supply is measured as inlet flow in l/min (normal 1.5 or more, warning
  0.8 to under 1.5, critical under 0.8). DESIGN.md gives no threshold for it.
- Descaling does not affect status. It only counts towards "maintenance due"
  (due within 7 days or overdue).
- The Säntis 200 model has no milk system, so its milk cleaning age shows "No
  milk system".
- Offline overrides other alerts: an offline machine has no current metrics.
- A machine with a heartbeat of 2 to 10 minutes counts as Warning ("data is
  stale"), as in the thresholds table.
- The first manual Refresh brings in one new critical alert, to show the
  live-region announcement.
- Alerts, Maintenance and Sites are thin views over the same data. Settings only
  shows the no-permission state.
- I added an alert-type filter. The spec names it in the task list but not in
  the filter bar.

## 6. Issues found and fixed during the run

| Finding                                                                      | Fix                                                                                                  |
| ---------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| Today's line fell sharply at the current partial hour                        | The running hour is shown as a projected hourly rate and hidden until 15 min of the hour have passed |
| Every metric badge said "Online", which is wrong for a pump or beans reading | Metric badges now say "Normal"; machine status keeps the Online label                                |
| Sticky table header was pushed down inside a scroll wrapper                  | Wrappers only scroll below 1024 px, and the sticky offset applies only at 1024 px and above          |
| 1024 to 1279 px attention rows were four lines tall                          | Switched to a two-row grid with duration beside the machine name                                     |
| Number format came out as `1'234` in Chrome                                  | Normalised to the `’` apostrophe from the spec                                                       |
| Lead sentence wrapped badly at 360 px                                        | The breakdown is now a separate line below 768 px                                                    |
| Band and direct labels collided with the data line                           | Labels moved, with a halo behind the text                                                            |
| "In 36 h" was capitalised mid-sentence                                       | Lower-cased                                                                                          |

## 7. Limitations and not verified

- **Screen readers:** I did not test with VoiceOver or any other screen reader.
  The announcements and the `<dialog>` behaviour are built to the standard but
  not confirmed by ear.
- **Contrast:** the dark-theme colours are derived by eye. I did not run a
  contrast checker on them, and the light theme uses the spec's pairs unchanged.
- **Browsers:** I only tested in Chrome (headless, puppeteer-core). Safari and
  Firefox are untested.
- **Zoom:** 200 % zoom was not tested directly, only narrow widths.
- **Table fit:** the machine table is tight at 1024 px. Long site names wrap to
  two lines to avoid horizontal scrolling.
- **Mock data:** the faults cluster at the Basel hospital because of the seeded
  shuffle. That is acceptable for a demo but not realistic.
- **Time zone:** the mock data is anchored to the real current time, and "today"
  uses Europe/Zurich. Cup totals depend on when you open the page.
- **Ticket creation:** this is simulated in memory and is lost on reload.
- **Machine detail on small screens:** it is a full-screen `<dialog>` and not a
  separate route page. History Back still closes it.

## 8. Run it

```
vp install
vp dev        # development
pnpm build    # tsc + vp build
```

Useful URLs: `/?machine=AB-3548` (critical machine), `/?machine=AB-3450`
(offline), `/?machine=AB-3632` (stale), `/?simulate=error` (failed refresh).
