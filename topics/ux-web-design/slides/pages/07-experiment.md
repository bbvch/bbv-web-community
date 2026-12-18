---
layout: section
---

# The experiment

<!--
Abschnitt 7, ca. 10 Minuten. Ziel: den Effekt von Designkontext auf KI-generierte UI sichtbar machen, mit einem Protokoll, das ehrlich bezüglich seiner Grenzen ist.

Die Läufe finden **vor der Session** statt. Im Vortrag wird nichts live generiert (Agenten brauchen Minuten, Ergebnisse variieren), wir zeigen nur Aufbau und Ergebnisse.

Ablauf: Bedingungen erklären, Voraussage der Gruppe, Screenshots ohne Beschriftung, Auflösung, Diskussion.

Vorbereitung vor der Session (Details in der Doku unter «Experiment» und im Results-Template):
- Modell, Harness und Einstellungen festlegen und notieren, Skill-Commit fixieren.
- A1 bis A3 und B1 bis B3 mit `new-run.sh` durchführen und bewerten (Objektiv, Checkliste, blinde Bewertung, Prozess).
- Screenshots bei 1440, 768 und 360 px sowie eine Detailansicht aufnehmen. Für die blinde Bewertung mischen und anonymisieren.
- Optional Bildschirmaufnahmen eines Laufs als Backup, falls jemand sehen will, wie der Agent arbeitet.
-->

---

# Same sentence, two conditions

<div class="grid grid-cols-2 gap-10 mt-2">
<div>

## A · Pure prompt

```text
Build a responsive dashboard for a coffee
machine vendor that displays the machine
fleet's telemetry data.
```

Nothing else.

</div>
<div>

## B · Prompt + context

```text
(the same sentence)
Follow the design spec in DESIGN.md and use
the frontend-design skill.
```

Plus `DESIGN.md` and the pinned skill.

</div>
</div>

<div class="mt-6 text-base opacity-80">
Same model, harness and settings · blank starter project · one shot, no follow-ups · 3 runs per condition
</div>

<DeepDive to="session/the-experiment" label="07 The experiment" />

<!--
Ca. 2 Minuten. Den Satz laut vorlesen. Sagen, dass die Läufe vorab durchgeführt wurden und wir nur die Ergebnisse anschauen.

- **A, reiner Prompt:** «Build a responsive dashboard for a coffee machine vendor that displays the machine fleet's telemetry data.» Sonst nichts.
- **B, Prompt plus Kontext:** derselbe Satz plus Verweis auf `DESIGN.md` und den `frontend-design`-Skill. Dazu die Spec-Datei und der fixierte Skill.
- Kontrolliert: gleiches Modell, gleiche Harness und Einstellungen, leeres Starterprojekt, ein Versuch ohne Nachfragen, **3 Läufe pro Bedingung**. Warum drei: Generierung ist nicht deterministisch, ein Lauf sagt etwas über Glück, nicht über die Methode.
- Das Szenario ist bewusst schwer für KI-Defaults: ein Dashboard für Operatoren, Kunde auf Reifegrad 1, kein Design System (Situation D).
- Die Spec und den Skill auf je einer Folie kurz zeigen, falls nötig (Verweis auf Tooling).
-->

---

# How we judge

<div class="grid grid-cols-2 gap-x-10 gap-y-6 mt-4 text-lg">
  <div><h3 class="font-bold text-lg">1 · Objective</h3>Build, Lighthouse, axe violations, keyboard test, scroll at 360 px.</div>
  <div><h3 class="font-bold text-lg">2 · Checklist (22)</h3>Answers before data, thresholds, freshness, states, responsive, copy.</div>
  <div><h3 class="font-bold text-lg">3 · Blind ratings</h3>Three raters, screenshots only, shuffled. Eight dimensions, 1 to 5.</div>
  <div><h3 class="font-bold text-lg">4 · Process</h3>Time, cost, did it plan, did it verify.</div>
</div>

<DeepDive to="experiment/rubric" label="Evaluation rubric" />

<!--
Bewertung in vier Ebenen, ca. 1 Minute. Nicht in die Details gehen, das steht in der Rubrik in der Doku.

1. **Objektiv:** Build, Lighthouse, axe-Verstösse, Tastaturtest, Scrollen bei 360 px.
2. **Checkliste (22 Punkte):** Antworten vor Daten, Schwellenwerte, Aktualität, Zustände, Responsive, Texte.
3. **Blinde Bewertung:** drei Rater:innen, nur Screenshots, gemischt, acht Dimensionen von 1 bis 5.
4. **Prozess:** Zeit, Kosten, hat der Agent geplant, hat er verifiziert.
- Betonen: Wir haben Hypothesen vor den Läufen aufgeschrieben (siehe Anhang). Überraschungen sind der wertvollste Output.
-->

---

# Your prediction first

<v-clicks>

- Which looks more **designed**?
- Which is more **usable**?
- Which is more **accessible** (axe, keyboard)?
- Which has the more **distinctive** identity?

</v-clicks>

<v-click>

Vote now. We reveal after the screenshots.

</v-click>

<DeepDive to="experiment/results-template" label="Results template" />

<!--
Interaktiver Moment, ca. 2 bis 3 Minuten. Das Publikum **vor** den Ergebnissen festlegen lassen.

- Vier Fragen per Klick: Welches wirkt **designter**? Welches ist **nutzbarer**? Welches ist **zugänglicher** (axe, Tastatur)? Welches hat die **markantere** Identität?
- Abstimmung per Handzeichen oder Chat, Stimmen kurz festhalten (siehe Results-Template in der Doku).
- Warum: Erwartung und Ergebnis zu vergleichen macht Überraschungen sichtbar, und es bindet das Publikum.
- Hinweis: Nach den Screenshots lösen wir auf.
-->

---

# Results: first look

<div class="grid grid-cols-2 gap-6 mt-2">
  <div>
    <img src="/experiment/A1-1440.png" class="rounded border" />
    <div class="text-center mt-1 text-sm"><span v-click.hide="1">Run 1</span><v-click at="1"><b>A · pure prompt</b></v-click></div>
  </div>
  <div>
    <img src="/experiment/B1-1440.png" class="rounded border" />
    <div class="text-center mt-1 text-sm"><span v-click.hide="1">Run 2</span><v-click at="1"><b>B · prompt + spec + skill</b></v-click></div>
  </div>
</div>

<div class="mt-2 text-sm opacity-80">
One run per condition so far (the protocol asks for three). Blind ratings are not done yet.
</div>

<DeepDive to="experiment/results" label="Experiment results" />

<!--
Zentrale Folie, ca. 3 Minuten. Zuerst nur die Screenshots **ohne Beschriftung** zeigen («Run 1», «Run 2»), die Reihenfolge ist bewusst nicht A/B. Fragen: Welches ist A, welches B? Welches würdet ihr ausliefern?

- Per Klick auflösen: links A (reiner Prompt, Projekt «Calibro»), rechts B (Spec und Skill, «Alpenbrew Fleet Console»).
- **Ehrlich sagen:** Bisher gibt es nur **einen Lauf pro Bedingung** (A1 und B1), das Protokoll sieht drei vor. Das ist eine Illustration, keine Statistik. Die blinde Bewertung durch drei Personen ist noch offen.
- Erster Eindruck: A sieht eigenständiger aus (Serifen-Titel, Espresso-Braun, Flottenband). B sieht aus wie ein Arbeitswerkzeug: sortierte Liste «Needs attention», Filter, Aktionen pro Zeile.
- Das ist ein Eindruck der Vorbereitenden, nicht blind bewertet. Das Publikum soll selbst urteilen.
-->

---

# Results: what we measured

<div class="text-sm">

| Measure (one run each)        | A1                                                   | B1          |
| ----------------------------- | ---------------------------------------------------- | ----------- |
| Checklist (of 22)             | **17**                                               | **22**      |
| Missing in A1                 | loading and error state, site filter, filters in URL | none        |
| Lighthouse performance / a11y | 96 / 100                                             | 76 / 98     |
| axe violations (1440 px)      | 1 serious                                            | 1 moderate  |
| Keyboard tasks passed         | 3 of 3                                               | 3 of 3      |
| Tap targets under 44 px (360) | 19 of 45                                             | 7 of 146    |
| JS + CSS gzip                 | 17.6 kB                                              | 30.3 kB     |
| Lines of code                 | about 2,300                                          | about 5,200 |

</div>

<div class="mt-2 text-sm opacity-80">
Checklist scored by the preparing team, not blind. Spec and checklist were written together.
</div>

<DeepDive to="experiment/results" label="Experiment results" />

<!--
Ca. 2 Minuten. Zahlen aus einem Lauf pro Bedingung, nicht verallgemeinern.

- **Checkliste:** A1 17 von 22, B1 22 von 22. Was A1 fehlt: Lade- und Fehlerzustand, Filter nach Standort, Filterzustand in der URL. Achtung: Wir haben Spec und Checkliste gemeinsam geschrieben, die Korrelation ist konstruktionsbedingt («Teaching to the test»).
- **Accessibility (H4):** Lighthouse 100 gegenüber 98, beide 3 von 3 beim Tastaturtest, keine Kontrastfehler. Der Unterschied ist klein, beide haben kleine axe-Befunde. Die Automatik unterscheidet die beiden kaum.
- **Überraschung:** B1 hat in Lighthouse nur 76 Performance. Ursache: ein Skeleton-Ladezustand, der dann durch deutlich höheren Inhalt ersetzt wird, das gibt eine Layoutverschiebung von 0.73. Eine Designregel («gestalteter Ladezustand») hat hier eine messbare Verschlechterung erzeugt.
- **Tap-Targets:** B1 hält die 44 px der Spec ein, A1 hat viele Chips und Buttons mit ca. 33 px.
- Umfang: B1 hat mehr als doppelt so viel Code und eine grössere Bundle-Grösse (Preact, drei Schriftschnitte).
-->

---

# What we saw

<div class="grid grid-cols-2 gap-10 text-base">
<div>

## Spec added

- Loading, error and stale states
- Filters in the URL, including site
- A row action: "Create service ticket"
- Thresholds and vocabulary used consistently

</div>
<div>

## Spec didn't add

- A recognisable look: the plain run seemed more individual (our impression, not blind)
- Speed: the extra states cost a layout shift
- Real-user testing, screen reader checks
- Anything for H5: one run can't show variation

</div>
</div>

<div class="mt-6 text-base opacity-80">
The skill had little room: the spec already fixed palette, type and layout. Spec and skill changed together, so this round can't separate them.
</div>

<DeepDive to="experiment/results" label="Observations" />

<!--
Ca. 2 Minuten. Diskussion: Was hat die Spec behoben? Was hat niemand behoben?

- **Spec hat ergänzt:** Zustände (Laden, Fehler, veraltete Daten), Filter in der URL inklusive Standort, eine Aktion pro Zeile, einheitliche Schwellenwerte und Begriffe. Das ist Inhalt aus der Spec (Domäne), nicht «Design» im engen Sinn.
- **Spec hat nicht ergänzt:** einen wiedererkennbaren Look. Lauf A wirkt eigenständiger. Das widerspricht H3 und H6 in dieser ersten Runde. Ebenfalls nicht behoben: Geschwindigkeit, Tests mit echten Nutzenden, Screenreader.
- Laut B1-Bericht hat der Skill kaum Spielraum gehabt, weil die Spec Palette, Schrift und Layout festlegt. Für ein Betriebswerkzeug ist das vermutlich das gewünschte Ergebnis (Meinung).
- Spec und Skill wurden zusammen geändert, deshalb kann diese Runde nicht trennen, was von wem kommt. Dafür gibt es das optionale 2×2.
- Hypothesen: H1 konsistent, H4 konsistent, H3, H6 und H7 in dieser Runde nicht gestützt, H2 offen, H5 nicht beurteilbar.
-->

---

# What the result can and can't tell us

<div class="grid grid-cols-2 gap-10 text-base">
<div>

## Can support

- Design context measurably changes what AI generates, in the ways X and Y
- A cheap kit we can reuse

</div>
<div>

## Can't support

- "The skill makes UI better" in general
- "AI can replace UX specialists"

</div>

</div>

<div class="mt-6 text-base opacity-80">

**Threats:** small sample · spec and skill changed together · the spec supplies
domain content · we wrote spec and checklist · one scenario · no real users

</div>

<DeepDive to="session/the-experiment" label="07 Threats to validity" />

<!--
Ehrliche Einordnung, ca. 1 bis 2 Minuten. Die Grenzen **laut aussprechen**.

- **Kann stützen:** Designkontext verändert messbar, was KI generiert, und zwar in den Punkten X und Y (nach Auswertung einsetzen). Und: ein günstiges Kit, das wir wiederverwenden können.
- **Kann nicht stützen:** «Der Skill macht UI generell besser.» Und: «KI kann UX-Spezialist:innen ersetzen.»
- **Bedrohungen der Validität:**
  - kleine Stichprobe (3 Läufe, keine Statistik),
  - Spec und Skill wurden zusammen geändert (optionales 2×2 würde das trennen),
  - die Spec liefert Domäneninhalt (Schwellenwerte, Vokabular, Layout), den A raten muss,
  - wir haben Spec und Checkliste selbst geschrieben, sie korrelieren also konstruktionsbedingt,
  - nur ein Szenario, und keine echten Nutzer:innen.
- Wenn die Zeit knapp ist: wenigstens kleine Stichprobe, gebündelte Behandlung und «Teaching to the test» nennen.
-->
