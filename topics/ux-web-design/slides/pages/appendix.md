---
layout: section
---

# Appendix

Backup slides

<!--
Backup-Folien, nur bei Bedarf zeigen. Nicht Teil der 60 Minuten.
-->

---

# All twelve application types

<div class="text-xs">

| #   | Type                          | Dominant concern                        |
| --- | ----------------------------- | --------------------------------------- |
| 1   | Product / landing pages       | Speed, clarity, conversion              |
| 2   | Data dashboards               | Information design, filtering           |
| 3   | Line-of-business apps         | Workflow efficiency                     |
| 4   | E-commerce                    | Trust, conversion, checkout             |
| 5   | HMIs / kiosk mode             | Clarity, safety, accessibility          |
| 6   | Customer portals              | Task completion, trust                  |
| 7   | Forms-heavy public services   | Accessibility, plain language           |
| 8   | AI-native apps                | Trust, control, transparency            |
| 9   | Internal admin tools          | Speed to build, clarity                 |
| 10  | Content and marketing sites   | Readability, SEO, brand                 |
| 11  | Collaborative real-time tools | Presence, sync, conflict handling       |
| 12  | Web-based mobile apps         | Touch ergonomics, offline, platform fit |

</div>

<DeepDive to="session/application-types" label="02 Application types" />

<!--
Als Antwort auf «Welche Typen gibt es noch?».

- Die ersten acht und die mobilen Web-Apps (12) kennen wir aus der Hauptfolie. Zusätzlich: interne Admin-Tools (Tempo beim Bauen, Klarheit), Content- und Marketing-Sites (Lesbarkeit, SEO, Marke), kollaborative Echtzeit-Tools (Präsenz, Sync, Konfliktbehandlung).
- Accessibility gilt für alle Typen, am stärksten bei öffentlich zugänglichen.
- Vollständige Beschreibung in der Doku (Abschnitt 02).
-->

---

# Maturity self-assessment

Answer yes or no for a customer project:

<div class="grid grid-cols-2 gap-8 text-sm">
  <ol>
    <li>Written palette, type scale, spacing scale</li>
    <li>Component library or design system, mostly followed</li>
    <li>Talked to real users in the last 3 months</li>
    <li>Keyboard and contrast checked before release</li>
  </ol>
  <ol start="5">
    <li>Design decisions written down outside the code</li>
    <li>Designers and developers share tokens</li>
    <li>Measured task success or time on task once</li>
    <li>A review process for AI-generated UI</li>
  </ol>
</div>

0 to 1 yes: level 1 · 2 to 3: level 2 · 4 to 6: level 3 · 7 to 8: level 4

<DeepDive to="session/maturity-levels" label="03 Maturity levels" />

<!--
Als Werkzeug für Gespräche mit Kunden oder Teams. Acht Ja/Nein-Fragen.

- Auswertung: 0 bis 1 Ja = Stufe 1, 2 bis 3 = Stufe 2, 4 bis 6 = Stufe 3, 7 bis 8 = Stufe 4.
- Wichtig: Das ist ein grober Gesprächseinstieg und **kein validiertes Instrument** (opinion).
- Kann auch für uns selbst und unsere internen Tools verwendet werden.
-->

---

# Nielsen's 10 usability heuristics

<div class="grid grid-cols-2 gap-8 text-sm">
  <ol>
    <li>Visibility of system status</li>
    <li>Match between system and real world</li>
    <li>User control and freedom</li>
    <li>Consistency and standards</li>
    <li>Error prevention</li>
  </ol>
  <ol start="6">
    <li>Recognition rather than recall</li>
    <li>Flexibility and efficiency of use</li>
    <li>Aesthetic and minimalist design</li>
    <li>Help users recognise, diagnose and recover from errors</li>
    <li>Help and documentation</li>
  </ol>
</div>

<DeepDive to="session/best-practices" label="05 Best practices" />

<!--
Nur bei Bedarf als Referenz für Reviews.

- Zehn Heuristiken von Nielsen (NN/g): Sichtbarkeit des Systemstatus, Übereinstimmung mit der realen Welt, Nutzerkontrolle und Freiheit, Konsistenz und Standards, Fehlervermeidung.
- Dann: Wiedererkennen statt Erinnern, Flexibilität und Effizienz, ästhetisches und minimalistisches Design, Hilfe beim Erkennen, Diagnostizieren und Beheben von Fehlern, Hilfe und Dokumentation.
- Praktisch als Review-Raster, auch für KI-generierte UI.
-->

---

# Hypotheses for the experiment

<div class="text-xs">

| #   | Hypothesis                                                                      |
| --- | ------------------------------------------------------------------------------- |
| H1  | B beats A on the checklist, mainly states, freshness and thresholds             |
| H2  | B is rated more consistent and domain-fit in the blind review                   |
| H3  | A looks competent at first glance but has more generic chrome                   |
| H4  | Accessibility results differ less than visual ones: both have gaps              |
| H5  | Variation between runs is larger in A than in B                                 |
| H6  | The skill pushes B towards a more distinctive look than the spec asks for (low) |
| H7  | Neither condition gets the responsive table-to-list behaviour right (low)       |

</div>

<DeepDive to="session/the-experiment" label="07 Hypotheses" />

<!--
Backup für Fragen zum Experiment. Die Hypothesen wurden **vor** den Läufen aufgeschrieben.

- **H1:** B schlägt A bei der Checkliste, vor allem bei Zuständen, Aktualität und Schwellenwerten.
- **H2:** B wird in der blinden Bewertung als konsistenter und domänenpassender eingestuft.
- **H3:** A sieht auf den ersten Blick kompetent aus (aesthetic-usability effect), hat aber mehr generische Chrome.
- **H4:** Accessibility unterscheidet sich weniger als das Visuelle: Beide haben Lücken.
- **H5:** Die Streuung zwischen Läufen ist bei A grösser als bei B.
- **H6 (niedrige Zuversicht):** Der Skill drängt B zu einem markanteren Look, als die Spec verlangt.
- **H7 (niedrige Zuversicht):** Keine Bedingung bekommt das responsive Tabelle-zu-Liste-Verhalten richtig hin.
- Nach der Auswertung nennen, was bestätigt wurde und was nicht.
-->

---

# Facts to re-check before presenting

- **Figma MCP server:** availability depends on plan and seat type
- **`DESIGN.md` format:** still alpha, may change
- **`frontend-design` skill:** pin the commit used in the experiment, install
  paths change
- **Swiss and EU accessibility obligations:** verify per customer (BehiG,
  eCH-0059, European Accessibility Act)
- **Starter kit:** draft, not yet used in a real customer project

<DeepDive to="references" label="References" />

<!--
**Checkliste für dich vor dem Vortrag** (nicht zeigen).

- **Figma MCP:** Verfügbarkeit hängt von Plan und Seat-Typ ab, aktuelle Doku prüfen.
- **`DESIGN.md`-Format:** noch alpha, kann sich ändern.
- **`frontend-design`-Skill:** den im Experiment verwendeten Commit fixieren, Installationspfade ändern sich.
- **Schweizer und EU-Vorgaben zur Barrierefreiheit:** pro Kunde prüfen (BehiG, eCH-0059, European Accessibility Act).
- **Starter-Kit:** Entwurf, noch nicht in einem echten Kundenprojekt eingesetzt.
- Zusätzlich: Ergebnisfolie (Screenshots, Tabelle) füllen, Platzhalter-Kommentar entfernen, Modellversionen und Einstellungen notieren.
-->
