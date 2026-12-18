# Calibro fleet dashboard: stats and findings

Run A1, built on 2026-12-17. Vite+ and TypeScript, no backend, mock data
generated in code.

## What was built

A responsive dashboard for a coffee machine vendor's service team. It answers
two questions: which machines need a visit, and what should be done about each
one.

- **Overview:** a headline computed from the data ("Eleven of 36 machines need a
  visit today") and a link to the most urgent machine. Below it are a 36-cell
  fleet strip sorted by urgency and status filter chips (all, fault, offline,
  warning, normal). Fleet metrics follow: shots in 24 h with an hourly bar
  chart, average brew temperature, average shot time, and machines low on
  supplies.
- **Fleet table:** search by machine, client, city or serial. Sort by most
  urgent, client, city or busiest. Columns for status and top issue, brew
  temperature, lowest supply, shots in 24 h and last seen.
- **Machine panel:** status with the issues and what to do, a 24 h brew
  temperature chart with hover readout and a ±2 °C band, overlaid pump-pressure
  traces for the last 8 shots against the 8–10 bar band, supply and descale
  meters, shots per hour, and an event log.
- **Live data:** the existing `tick()` simulation runs every 5 s. Updates can be
  paused.
- **Responsive layout:**
  - At 1200 px and wider, the fleet table and a sticky machine panel sit side by
    side.
  - Below 1200 px, the panel becomes a slide-over with a scrim.
  - Table columns drop out through container queries as the width shrinks.
  - The fleet strip reflows from 36 columns to 18 to 12.

## Design decisions

| Area              | Choice                                                                                                                                                                                       |
| ----------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Palette           | Steam grey-green `#e8eded` background, petrol ink `#14263a`, espresso brown `#6b3f1d` reserved for shot data (bars and pressure traces). Status colours are red, amber, slate and green.     |
| Type              | Instrument Serif for the headline, machine names and key figures. Hanken Grotesk for everything else, with tabular numerals for data. Both fonts were already in the starter's dependencies. |
| Memorable element | The pressure traces for the last 8 shots against the target band.                                                                                                                            |
| Status encoding   | Each status has its own icon shape and a text label. Offline cells are hatched. Colour is never the only signal.                                                                             |
| Charts            | Hand-written SVG and CSS. SVG uses `preserveAspectRatio="none"` with non-scaling strokes, and axis labels are HTML so text doesn't distort.                                                  |
| Avoided           | Cream plus terracotta, near-black plus acid accent, uniform rounded card grids, tracked all-caps eyebrows, numbered markers.                                                                 |

## Stats

### Code

| File                         | Lines |
| ---------------------------- | ----- |
| `src/data.ts` (pre-existing) | 506   |
| `src/style.css`              | 1,027 |
| `src/main.ts`                | 255   |
| `src/views.ts`               | 271   |
| `src/charts.ts`              | 146   |
| `src/format.ts`              | 93    |
| `index.html`                 | 14    |

The new code is about 1,800 lines, of which 1,027 are CSS after formatting.
Dependencies added: none.

### Build output

| Asset | Size                                         | Gzipped       |
| ----- | -------------------------------------------- | ------------- |
| JS    | 30.7 kB                                      | about 11.1 kB |
| CSS   | 17.9 kB                                      | about 6.4 kB  |
| Fonts | 9 files, 9–35 kB each, in `woff2` and `woff` | n/a           |

The browser loads only the subsets it needs.

### Mock fleet at first load

The fleet has 36 machines. The exact numbers shift a little between loads,
because shot volumes depend on the time of day. The counts below are from the
verification run.

| Status  | Machines |
| ------- | -------- |
| Fault   | 2        |
| Offline | 3        |
| Warning | 6        |
| Normal  | 25       |

The fleet recorded about 9,000 shots in 24 h, an average brew temperature of
about 91.9 °C across 33 online machines, and an average shot time of about 27.7
s.

## Verification

- `pnpm run build` (`tsc` then `vp build`) passes.
- `vp lint` passes, including type-aware checks.
- I ran headless Chrome through playwright-core, installed in a temp directory
  outside the project, at 390, 820 and 1440 px:
  - The page has no horizontal overflow at any of the three widths.
  - There were no page errors. The one console error was a favicon 404, which I
    fixed with an inline icon. I did not re-run the screenshots after that fix.
  - Opening a machine on narrow screens slides in the panel. Escape closes it
    and returns focus to the originating row.
  - The temperature chart's hover readout works.
  - The empty-search state renders with a clear action.

## Bugs found and fixed during the run

1. Every machine showed a "No data" label on the temperature chart. The mock
   series always ends with a null sample, because the newest sample is later
   than `lastSeen`. The gap now shows only when at least two trailing samples
   are null (30 minutes or more).
2. The "06:00" axis tick collided with "Now". Ticks are now kept 12 samples
   clear of the end.
3. The "30 s" label on the pressure chart wrapped. Axis labels now use `nowrap`.
4. The shot table's "(outside band)" text was too wordy. It now reads "6.2 bar,
   low" or "high".
5. A duplicated `max-height` rule in the detail panel CSS was removed.

## Known limitations

- **Tests:** there are no automated tests. Checks were the type-checker, the
  linter and manual screenshot passes.
- **Browsers:** I only tested Chrome. Container queries and `inert` need current
  evergreen browsers.
- **Fleet strip:** it is pointer-only. It is `aria-hidden` with non-focusable
  cells, because the chips and table give keyboard and screen-reader users the
  same information. This is a deliberate choice, not an oversight.
- **Live-update behaviour:**
  - The panel's detail view pauses re-rendering while the pointer is over a
    chart (`:hover`), so the readout isn't destroyed. It can be up to 5 s stale
    during that time.
  - The simulation only overwrites the last temperature sample, so the 24 h
    series doesn't scroll forward as time passes.
- **Mock data:** `data.ts` was provided and I did not change it. The shot,
  supply and temperature figures are simulated.
- **Actions:** there is no service-ticket or dispatch action. With no backend, a
  button would be fake.
- **Theme:** light only, with no dark mode.
- **Formatting:** `vp check` still flags `data.ts` and `package.json`, which
  were already unformatted when I started. I formatted only the files I wrote.

## Possible next steps

- Add a service-ticket or dispatch flow once there is a backend.
- Add firmware version comparison, to flag machines behind the latest release.
  The data already has mixed versions.
- Add a dark theme for workshop or night use.
- Add unit tests for `matches`, `sortMachines` and the chart geometry helpers.
