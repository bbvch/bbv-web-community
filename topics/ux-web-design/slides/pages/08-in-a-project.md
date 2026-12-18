---
layout: section
---

# In a real project

<!--
Abschnitt 8, ca. 3 Minuten. Ziel: zeigen, wo UX-Dokumentation in einem echten Projekt lebt, damit sie nicht in einem Wiki verstaubt.
-->

---

# Where does it live?

<div class="grid grid-cols-2 gap-6">

```text
apps/web/
  DESIGN.md     spec: tokens + rationale
  ux-brief.md   users, tasks, states
  AGENTS.md     "read the spec, plan, verify"
libs/
  design-tokens/  ui/
docs/  (arc42 site)
  concepts/ux/  decisions/  guides/
.claude/skills/
  ux-review  design-spec-sync
```

<div class="text-base">

**By audience and rate of change**

- Rules and tokens: next to the app
- Rationale and quality scenarios: docs site, arc42
- Why we chose X: ADRs
- Figma and research: outside git, registered

<v-click>

**One fact in one place.** Docs link to the spec, they don't copy it.

</v-click>

</div>
</div>

<DeepDive to="session/ux-docs-in-a-project" label="08 UX docs in a project" />

<!--
Referenz-Setup: unser Nx-Monorepo-Template (.NET/JS) mit arc42-Dokumentation auf Astro Starlight.

- Aufteilung **nach Zielgruppe und Änderungsrate:** Regeln und Tokens neben der App (`DESIGN.md`, `ux-brief.md`, `AGENTS.md`). Begründungen und Qualitätsszenarien auf der Doku-Site (arc42). «Warum haben wir X gewählt» in ADRs. Figma und Research ausserhalb von Git, aber registriert.
- Skills unter `.claude/skills/`, z. B. `ux-review` und `design-spec-sync`.
- Per Klick: **Eine Tatsache an einem Ort.** Die Doku verlinkt auf die Spec, sie kopiert sie nicht.
-->

---

# The starter kit

<div class="grid grid-cols-2 gap-10 text-base">
<div>

## Drop-in files

- `DESIGN.md` and `ux-brief.md` templates
- Nested `AGENTS.md` for the web app
- `ux-review` and `design-spec-sync` skills
- Concept pages, UX review guide, design-sources register
- arc42 additions and a PR checklist

</div>
<div>

## Minimum by maturity

1. Brief, spec, `AGENTS.md`, PR template
2. Plus pinned skill, review skill, spec lint in CI
3. Plus tokens, components, a11y in CI, sync skill
4. Their process. The kit only fills gaps

</div>
</div>

<DeepDive to="kit" label="Starter kit" />

<!--
Kurz halten, ca. 1 Minute. Das Kit ist ein Angebot, kein Muss.

- **Drop-in-Dateien:** Templates für `DESIGN.md` und `ux-brief.md`, verschachtelte `AGENTS.md` für die Web-App, die Skills `ux-review` und `design-spec-sync`, Konzeptseiten, UX-Review-Guide, Register für Designquellen, arc42-Ergänzungen und PR-Checkliste.
- **Minimum nach Reifegrad:** 1: Brief, Spec, `AGENTS.md`, PR-Template. 2: dazu fixierter Skill, Review-Skill, Spec-Lint in CI. 3: dazu Tokens, Komponenten, A11y in CI, Sync-Skill. 4: ihr Prozess, das Kit füllt nur Lücken.
- **Ehrlich sagen:** Status ist Entwurf. Es baut in einer Kopie des Templates, wurde aber noch nicht in einem echten Kundenprojekt eingesetzt.
- Interessierte Teams ansprechen, die das Kit in einem echten Projekt ausprobieren wollen.
-->
