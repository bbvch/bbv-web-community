---
layout: section
---

# Tooling

<!--
Abschnitt 6, ca. 5 Minuten. Ziel: eine Landkarte der Werkzeuge, mit Schwerpunkt auf den zwei, die wir im Experiment testen: Design-Spec und Design-Skill.
-->

---

# Make design decisions machine-readable

<div class="flow">
  <div>Research and discovery</div>
  <div class="arrow">→</div>
  <div><b>Design decisions</b><br /><span class="text-sm opacity-75">Figma, tokens, component library</span></div>
  <div class="arrow">→</div>
  <div><b>Machine-readable context</b><br /><span class="text-sm opacity-75">DESIGN.md, skills, Figma MCP, Storybook</span></div>
  <div class="arrow">→</div>
  <div><b>Build</b><br /><span class="text-sm opacity-75">AI agent, IDE</span></div>
  <div class="arrow">→</div>
  <div><b>Verify</b><br /><span class="text-sm opacity-75">axe, Lighthouse, Playwright, users</span></div>
</div>

<div class="text-xl mt-8">

The more decisions a machine can read, the better AI output gets. The better the
verification loop, the less a human has to catch.

</div>

<DeepDive to="session/tooling" label="06 Tooling" />

<!--
Die Grafik von links nach rechts erklären.

- Research und Discovery, dann Designentscheidungen (Figma, Tokens, Komponentenbibliothek), dann maschinenlesbarer Kontext (DESIGN.md, Skills, Figma MCP, Storybook), dann Build (KI-Agent, IDE), dann Verify (axe, Lighthouse, Playwright, Nutzer:innen).
- Thema der Session: Je mehr Entscheidungen eine Maschine lesen kann, desto besser wird der KI-Output. Je besser die Verifikationsschleife, desto weniger muss ein Mensch von Hand abfangen.
- Hinweis: Tool-Landschaften ändern sich schnell. Stand ist Dezember 2026, Aussagen vor Verwendung prüfen.
-->

---

# Design spec: `DESIGN.md`

<div class="grid grid-cols-2 gap-8">
<div class="text-base">

A plain-text file in the repo, written for people **and** agents.

- Tokens in YAML: exact values
- Prose: why, and how to apply them
- Versioned, reviewed, reused
- Cheapest way to give maturity levels 1 and 2 a foundation
- Format by Google Labs (alpha), with a linter that checks contrast

</div>
<div>

```yaml
---
name: Alpenbrew Fleet Console
colors:
  primary: '#1B1F23'
  tertiary: '#0B6E74'
  status-critical: '#B3261E'
typography:
  body:
    fontFamily: IBM Plex Sans
    fontSize: 14px
---
## Overview
Calm, instrument-like. Quiet by default.
```

</div>
</div>

<DeepDive to="session/tooling" label="06 Design spec" />

<!--
Die Spec ist der günstigste Weg, Reifegrad 1 und 2 eine Grundlage zu geben.

- Reine Textdatei im Repo, geschrieben für Menschen **und** Agenten. Werkzeugunabhängig: Jeder Agent, der Dateien lesen kann, kann sie nutzen.
- Tokens in YAML (exakte Werte), Prosa für das Warum und das Wie.
- Versioniert, reviewt, wiederverwendet.
- Das Format kommt von Google Labs und ist noch **alpha**. Es gibt einen Linter, der unter anderem Kontraste prüft. Vor der Einführung als Standard das Repository prüfen.
- Rechts das Beispiel aus dem Experiment (Alpenbrew Fleet Console). Hervorheben: Auch die Stimmung steht drin, z. B. «ruhig, instrumentenhaft».
- Tipps: kurz halten, zwei bis vier gelesene Seiten schlagen dreissig ungelesene. Das Warum aufnehmen, nicht nur das Was. In `AGENTS.md` referenzieren. Wie Code reviewen.
- Ein Entwurf darf von der KI kommen, aber ein Mensch muss ihn prüfen und entscheiden. Die Spec hält Entscheidungen fest, sie trifft sie nicht.
-->

---

# Design skill: `frontend-design`

<div class="grid grid-cols-2 gap-10 text-base">
<div>

## What it does

Anthropic's skill, a single `SKILL.md` of about 70 lines.

1. Ground the design in subject and audience
2. Write a **design plan** first (palette, type, layout, principles)
3. Review the plan for generic defaults, then build
4. Keep a quality floor and critique the result

</div>
<div>

## What it doesn't do

- No domain knowledge
- No component library
- No accessibility depth, no performance budget
- It has **opinions**: it pushes for distinctive looks

<v-click>

> The brief wins. For operational UI, say so in the spec.

</v-click>

</div>
</div>

<DeepDive to="session/tooling" label="06 UI design skill" />

<!--
Ein Skill ist ein Ordner mit einer `SKILL.md`, die der Agent bei Bedarf lädt.

- **Was er tut:** Der Skill von Anthropic (eine einzige `SKILL.md`, ca. 70 Zeilen) macht den Agenten zum Design-Lead, der ein eigenständiges, themenspezifisches Design erzeugen soll statt eines generischen. Ablauf: im Thema und Publikum verankern, zuerst einen **Design-Plan** schreiben (Palette, Typografie, Layout, Prinzipien), den Plan auf generische Defaults prüfen, dann bauen, danach selbst kritisieren.
- Er hält einen Qualitätsboden ein: responsiv, sichtbarer Tastaturfokus, Reduced Motion, zugängliche Farben.
- **Was er nicht tut:** kein Domänenwissen, keine Komponentenbibliothek, keine Tiefe bei Accessibility, kein Performance-Budget, keine Kenntnis der Marke des Kunden.
- Wichtig: Er hat **Meinungen** und drängt auf einen markanten Look. Das passt zu Kampagnen und Marken-Sites, aber nicht unbedingt zu operativen UIs.
- Per Klick: «Das Briefing gewinnt.» Bei operativer UI muss man das in der Spec ausdrücklich sagen. Genau das macht Bedingung B im Experiment.
- Im Experiment verwenden wir einen fixierten Commit des Skills.
-->

---

# Figma, libraries, verification

<div class="grid grid-cols-3 gap-6 text-base">
<div>
    <h3 class="text-lg font-bold">Figma</h3>
    <p>Source of truth when the customer has designers.</p>
    <ul>
      <li>Variables are design tokens</li>
      <li>Dev Mode and MCP server give agents real design context</li>
      <li>A polished file is not proof of good UX</li>
    </ul>
</div>
<div>
    <h3 class="text-lg font-bold">Libraries</h3>
    <p>The biggest quality lever without a designer.</p>
    <ul>
      <li>shadcn/ui, Radix, React Aria</li>
      <li>Material, Carbon, Fluent</li>
      <li>GOV.UK for forms</li>
    </ul>
</div>
<div>
    <h3 class="text-lg font-bold">Verification</h3>
    <p>Give the agent eyes and a checklist.</p>
    <ul>
      <li>Playwright screenshots</li>
      <li>axe, Lighthouse (automated a11y)</li>
      <li>Keyboard and screen reader</li>
      <li>Five users</li>
    </ul>
</div>
</div>

<DeepDive to="session/tooling" label="06 Tooling" />

<!--
Drei Spalten, jeweils etwa 30 Sekunden. Nur das Wichtigste.

- **Figma:** Quelle der Wahrheit, wenn der Kunde Designer:innen hat. Variablen sind Design-Tokens. Dev Mode und MCP-Server geben Agenten echten Designkontext. Eine polierte Figma-Datei ist kein Beweis für gute UX.
- **Bibliotheken:** der grösste Qualitätshebel ohne Designer:in. shadcn/ui, Radix, React Aria. Material, Carbon, Fluent. GOV.UK für Formulare.
- **Verifikation:** dem Agenten Augen und eine Checkliste geben. Playwright-Screenshots, axe-core, Lighthouse, Tastatur und Screenreader, fünf Nutzer:innen. axe und Lighthouse (dessen Accessibility-Score auf axe-Regeln beruht) automatisieren die Accessibility-Prüfung, finden aber nur einen Teil der Probleme.
- Fakten vor der Session prüfen: Die Verfügbarkeit von Figma MCP hängt von Plan und Seat-Typ ab, und das DESIGN.md-Format ist noch alpha.
- Überleitung: «Jetzt schauen wir, ob Spec und Skill wirklich etwas ändern.»
-->
