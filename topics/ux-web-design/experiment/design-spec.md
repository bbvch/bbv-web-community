---
version: alpha
name: Alpenbrew Fleet Console
description:
  Calm, instrument-like operations console for monitoring a fleet of commercial
  coffee machines.
colors:
  primary: '#1B1F23'
  secondary: '#55606B'
  tertiary: '#0B6E74'
  neutral: '#F4F5F6'
  surface: '#FFFFFF'
  line: '#D9DDE1'
  line-strong: '#8A949E'
  on-tertiary: '#FFFFFF'
  status-ok: '#1E7B3A'
  status-ok-bg: '#E3F4E8'
  status-warning: '#7A4E00'
  status-warning-bg: '#FFF1CC'
  status-critical: '#B3261E'
  status-critical-bg: '#FDE7E5'
  status-offline: '#4A5560'
  status-offline-bg: '#E8EBEE'
  series-2: '#55606B'
  series-3: '#6B4FA0'
typography:
  metadata:
    fontFamily: IBM Plex Sans
    fontSize: 12px
    fontWeight: 400
    lineHeight: 1.33
  body:
    fontFamily: IBM Plex Sans
    fontSize: 14px
    fontWeight: 400
    lineHeight: 1.43
  label:
    fontFamily: IBM Plex Sans
    fontSize: 14px
    fontWeight: 500
    lineHeight: 1.43
  emphasis:
    fontFamily: IBM Plex Sans
    fontSize: 16px
    fontWeight: 400
    lineHeight: 1.5
  panel-title:
    fontFamily: IBM Plex Sans
    fontSize: 20px
    fontWeight: 600
    lineHeight: 1.4
  page-title:
    fontFamily: IBM Plex Sans
    fontSize: 24px
    fontWeight: 600
    lineHeight: 1.33
  readout:
    fontFamily: IBM Plex Sans
    fontSize: 32px
    fontWeight: 600
    lineHeight: 1.25
    fontFeature: '"tnum"'
rounded:
  sm: 4px
  md: 8px
spacing:
  xs: 4px
  sm: 8px
  md: 12px
  lg: 16px
  xl: 24px
  xxl: 32px
  xxxl: 48px
components:
  app-canvas:
    backgroundColor: '{colors.neutral}'
    textColor: '{colors.primary}'
    typography: '{typography.body}'
  button-primary:
    backgroundColor: '{colors.tertiary}'
    textColor: '{colors.on-tertiary}'
    typography: '{typography.label}'
    rounded: '{rounded.sm}'
  panel:
    backgroundColor: '{colors.surface}'
    textColor: '{colors.primary}'
    rounded: '{rounded.md}'
  badge-ok:
    backgroundColor: '{colors.status-ok-bg}'
    textColor: '{colors.status-ok}'
    rounded: '{rounded.sm}'
  badge-warning:
    backgroundColor: '{colors.status-warning-bg}'
    textColor: '{colors.status-warning}'
    rounded: '{rounded.sm}'
  badge-critical:
    backgroundColor: '{colors.status-critical-bg}'
    textColor: '{colors.status-critical}'
    rounded: '{rounded.sm}'
  badge-offline:
    backgroundColor: '{colors.status-offline-bg}'
    textColor: '{colors.status-offline}'
    rounded: '{rounded.sm}'
---

# DESIGN.md: Alpenbrew Fleet Console

> Design spec for the experiment (condition B). **Alpenbrew** is a fictional
> Swiss vendor of commercial coffee machines. This file is a worked example of
> the one-page spec we'd write for a customer who has no design system. It was
> written for this experiment and is not a real brand.
>
> Format: the YAML front matter holds the machine-readable tokens in the
> [DESIGN.md format](https://github.com/google-labs-code/design.md) (alpha). The
> prose below holds the rationale and the rules the format has no place for.
> Lint with `pnpm dlx @google/design.md lint experiment/design-spec.md` (`npx`
> in repositories that do not pin pnpm) (it also checks WCAG contrast of the
> component colour pairs). If tokens and prose disagree, the tokens win.
>
> Precedence: where this spec is silent, use judgement. Where it speaks, follow
> it, including over any general design skill's stylistic preferences.

## 1. Product and users

**Product:** a web console where Alpenbrew's service organisation monitors the
telemetry of coffee machines installed at customer sites (offices, hospitals,
railway stations, hotels).

**Primary users**

| Role                  | Context                                          | Main question                                       |
| --------------------- | ------------------------------------------------ | --------------------------------------------------- |
| Fleet operations lead | Desktop, 1440 px, open all day, scans every hour | "Which machines need attention today?"              |
| Service technician    | Phone or tablet, in a customer's back room       | "What is wrong with this machine, what do I bring?" |
| Account manager       | Desktop, occasional                              | "How is customer X's fleet doing?"                  |

**Top tasks, in priority order**

1. See which machines need attention, and why.
2. Open one machine and understand its state and history.
3. Filter the fleet by site, status, model or alert type.
4. See whether supplies and maintenance are due (beans, milk-system cleaning,
   grinder burrs, descaling).
5. Check overall fleet usage versus normal.

## 2. Principles

1. **Answers before data.** The first screen answers "what needs attention?",
   not "here are all numbers".
2. **Quiet by default, loud when abnormal.** Normal states use neutral colour.
   Only abnormal states use colour and weight.
3. **Never colour alone.** Every status has a label and an icon shape.
4. **Say how fresh the data is.** Stale data is worse than no data when it looks
   live.
5. **Dense is fine, cramped is not.** Operators use this every day and want
   density, with clear grouping.
6. **One memorable thing:** the _Needs attention_ list. Everything else stays
   disciplined and plain.

## 3. Visual direction

Calm, precise, instrument-like. Think of a well-made measuring device, not a
marketing site. No decorative gradients, illustrations, glass effects or stock
coffee photography. No decorative motion.

## 4. Tokens

### Colour

All text and meaningful UI pairs below meet WCAG 2.2 AA (contrast ratios
calculated; re-verify if values change).

| Token                 | Hex       | Use                                              |
| --------------------- | --------- | ------------------------------------------------ |
| `--color-ink`         | `#1B1F23` | Primary text (16.6:1 on white)                   |
| `--color-ink-muted`   | `#55606B` | Secondary text (6.4:1 on white)                  |
| `--color-surface`     | `#FFFFFF` | Panels, table rows                               |
| `--color-canvas`      | `#F4F5F6` | App background                                   |
| `--color-line`        | `#D9DDE1` | Decorative dividers only                         |
| `--color-line-strong` | `#8A949E` | Input and control boundaries (3.1:1)             |
| `--color-accent`      | `#0B6E74` | Links, primary buttons, selection, focus (6.0:1) |

**Status colours** are reserved for status. They are never used for chart
series, decoration or branding.

| Status   | Foreground | Background | Icon shape              | Label    |
| -------- | ---------- | ---------- | ----------------------- | -------- |
| OK       | `#1E7B3A`  | `#E3F4E8`  | circle with tick        | Online   |
| Warning  | `#7A4E00`  | `#FFF1CC`  | triangle                | Warning  |
| Critical | `#B3261E`  | `#FDE7E5`  | octagon with `!`        | Critical |
| Offline  | `#4A5560`  | `#E8EBEE`  | hollow circle with dash | Offline  |

**Chart series** (categorical, maximum three per chart, always directly
labelled): `#0B6E74`, `#55606B`, `#6B4FA0`. Differentiate by line style or
marker as well as colour. Threshold bands use the status backgrounds at low
emphasis.

**Dark theme:** optional. If provided, derive from the same semantic tokens and
keep all contrast ratios.

### Typography

- Single family: **IBM Plex Sans**, self-hosted (for example via
  `@fontsource/ibm-plex-sans`), with a `system-ui` fallback. No external font
  CDN.
- Numbers in tables and readouts use `font-variant-numeric: tabular-nums`.
- Scale (px / line-height): `12/16` metadata, `14/20` body and table, `16/24`
  emphasis, `20/28` panel title, `24/32` page title, `32/40` single large
  readout.
- Weights: 400 body, 500 labels and table headers, 600 titles. Sentence case
  everywhere. No all-caps labels.
- Maximum line length for prose: 70 characters.

### Spacing, shape, elevation

- Base unit 4 px: `4, 8, 12, 16, 24, 32, 48`.
- Radius: `4` for controls and badges, `8` for panels. Nothing else.
- Elevation: none by default (use borders). A shadow is allowed only for
  overlays (drawer, menu, dialog).
- Touch target minimum 44×44 px on viewports under 1024 px; 32 px row height
  minimum on desktop tables.

## 5. Layout

**Breakpoints:** 360 (design floor), 768, 1024, 1440.

**App shell**

- ≥ 1024 px: left navigation rail (Fleet, Alerts, Maintenance, Sites, Settings),
  top bar with global filters.
- < 1024 px: top bar with menu button, navigation in a sheet, filters in a
  collapsible panel.

**Fleet overview page (home)**, top to bottom:

1. **Page header** with title, "Updated 14:32:05" freshness indicator and manual
   refresh.
2. **Filter bar:** site, region, model, status, time range (default: last 24 h).
   Filter state is reflected in the URL.
3. **Needs attention**: list of machines with active Critical or Warning alerts,
   sorted by severity then duration. Each row: status badge, machine name, site,
   the reason in plain language, how long it has been so, and one next action
   (Open, Create service ticket).
4. **Fleet summary** strip: count per status (acts as a filter), cups served
   today compared with the usual for this weekday, share of machines with
   maintenance due.
5. **Machine table:** sortable, dense, with columns: Status, Machine, Site,
   Model, Cups today, Cups last 24 h (sparkline), Beans, Last cleaned (milk),
   Last seen. Row click opens detail.

```
┌────┬──────────────────────────────────────────────────────────┐
│Nav │ Fleet overview                   Updated 14:32:05  [↻]   │
│    │ [Site ▾] [Model ▾] [Status ▾] [Last 24 h ▾]              │
│    │ ┌ Needs attention (7) ───────────────────────────────┐   │
│    │ │ ▲ Bahnhof Zürich 03  Milk system not cleaned 31 h  │   │
│    │ │ ⬢ Spital Basel 12    Water temperature 82 °C       │   │
│    │ └────────────────────────────────────────────────────┘   │
│    │ Online 104 · Warning 5 · Critical 2 · Offline 9          │
│    │ ┌ All machines ──────────────────────────────────────┐   │
│    │ │ table …                                            │   │
│    │ └────────────────────────────────────────────────────┘   │
└────┴──────────────────────────────────────────────────────────┘
```

**Machine detail** (drawer on ≥ 1024 px, full page below):

- Header: name, site, model, status, last seen, firmware.
- Current readings, each with value, unit, normal range and status: brew water
  temperature, pump pressure, beans level, water supply, milk system cleaning
  age, grinder wear.
- Charts (time range follows global filter): water temperature with target band,
  cups per hour, pump pressure. Each has a "View as table" toggle.
- Maintenance: what is due, when, and a checklist of what the technician should
  bring.
- Event log: errors and state changes, newest first.

**Small screens:** the machine table becomes a list. Each item shows status
badge, name, site and the single most relevant metric. Charts stack. Sticky
filters are replaced by a "Filters" button with an applied-count.

## 6. Components

- Build with plain semantic HTML and CSS using the tokens, or any accessible
  headless primitives (for example Radix UI, React Aria). **Do not** introduce a
  styled component kit that brings its own visual language.
- **Status badge:** icon + text label + status colours. Always the same
  component, never re-styled per page.
- **Data table:** real `<table>` markup, sticky header, sortable columns
  announced via `aria-sort`, no horizontal scrolling at ≥ 1024 px.
- **Sparkline:** no axes, accompanied by the numeric value, with a text
  alternative that summarises it ("rising", "peak 14 cups at 08:00").
- **Readout:** label, large value with unit, range, status badge.
- **Charts:** direct labels over legends, zero baseline for counts, visible
  threshold bands, hover and keyboard focus show exact values, "View as table"
  alternative.
- **Buttons:** one primary per view. Labels are verbs ("Create service ticket").
- **Focus:** 2 px `--color-accent` outline with 2 px offset on all interactive
  elements.

## 7. Thresholds (illustrative, for mock data)

| Metric                            | Normal      | Warning                      | Critical                     |
| --------------------------------- | ----------- | ---------------------------- | ---------------------------- |
| Brew water temperature            | 92 to 96 °C | 88 to <92 or >96 to 98 °C    | <88 or >98 °C                |
| Pump pressure                     | 8 to 10 bar | 7 to <8 or >10 to 11 bar     | <7 or >11 bar                |
| Beans level                       | ≥ 20 %      | 5 to <20 %                   | < 5 %                        |
| Milk system last cleaned          | ≤ 24 h      | >24 to 36 h                  | > 36 h                       |
| Grinder wear (share of life used) | < 90 %      | 90 to <100 %                 | ≥ 100 %                      |
| Last heartbeat                    | ≤ 2 min     | >2 to 10 min (data is stale) | >10 min (machine is Offline) |

A machine's overall status is its worst current metric status.

## 8. States

Every view defines these:

- **Loading:** skeleton matching the final layout. No spinner-only screens.
- **Empty:** says why it's empty and what to do ("No machines match these
  filters. Clear filters").
- **Error:** says what failed and offers a retry. Keeps previously loaded data
  visible and marked as stale.
- **Stale:** a visible "Data from 14:21, 11 min ago" marker on affected
  readouts.
- **Offline machine:** last known values are shown greyed with their timestamp.
  Never show them as current.
- **No permission:** explains which role is needed.

## 9. Content

- **Language:** English UI text. All strings in one place so de/fr/it can be
  added.
- **Formats:** use `Intl` with `de-CH` for numbers (1’234), 24-hour time, date
  as `16 Dec 2026`, time zone Europe/Zurich, SI units (°C, bar).
- **Vocabulary:** _machine_ (not device or unit), _site_ (not location), _alert_
  (not event, except in the log), _service ticket_.
- **Tone:** plain, specific, no apology, no marketing. Error codes are secondary
  to the plain-language reason ("Water inlet blocked (E-101)").
- **Mock data:** about 120 machines at 25 sites, with realistic Swiss site
  names, three machine models, about 10 % in Warning or Critical, about 5 %
  Offline. Include at least one machine of each state in the "needs attention"
  list.

## 10. Accessibility and performance

- WCAG 2.2 AA. Full keyboard operation. Visible focus. Respect
  `prefers-reduced-motion` and `prefers-color-scheme`.
- Status is conveyed by text and icon shape as well as colour.
- Landmarks and headings in logical order. Live-region announcement when new
  critical alerts arrive.
- Charts and sparklines have text alternatives and a table view.
- Works at 360 px width without horizontal page scroll. Zoom to 200 % is usable.
- Initial JavaScript under about 200 kB gzipped, no layout shift from
  late-loading fonts or data.

## 11. Do and don't

| Do                                         | Don't                                                  |
| ------------------------------------------ | ------------------------------------------------------ |
| Lead with the attention list               | Lead with a hero or a row of identical KPI cards       |
| Use neutral colour for normal state        | Use green everywhere to say "fine"                     |
| Show units, ranges and freshness           | Show bare numbers                                      |
| Keep the layout stable while data loads    | Animate counters, charts and panels on load            |
| Use one panel style, two radii, no shadows | Add gradients, glow, glass effects or decorative icons |
| Put exact values in a table alternative    | Rely on hover for essential information                |

## 12. Out of scope

Authentication, user management, real backend and API, remote machine control,
billing, native apps.
