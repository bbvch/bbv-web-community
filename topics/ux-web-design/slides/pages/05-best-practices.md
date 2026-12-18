---
layout: section
---

# Best practices, with AI

<!--
Abschnitt 5, ca. 10 Minuten. Ziel: das Minimum an Prinzipien, die die schlimmsten Fehler verhindern, und wie wir KI dabei einsetzen. Gliederung: Grundlagen, Zahlen, Arbeitsweise mit KI, Review, KI-Features.
-->

---

# Foundations that always apply

<div class="grid grid-cols-2 gap-x-10 gap-y-6 mt-4">
  <div class="text-xl"><b>Start with people and tasks.</b><br /><span class="opacity-75 text-base">Who, what job, what context. Top three tasks first.</span></div>
  <div class="text-xl"><b>Build a visual system, not screens.</b><br /><span class="opacity-75 text-base">Tokens for colour, type, spacing. Reuse components.</span></div>
  <div class="text-xl"><b>Design every state.</b><br /><span class="opacity-75 text-base">Loading, empty, partial, error, offline, stale, no permission.</span></div>
  <div class="text-xl"><b>Accessibility is baseline.</b><br /><span class="opacity-75 text-base">WCAG 2.2 AA. Never colour alone. Semantic HTML first.</span></div>
  <div class="text-xl"><b>Performance is UX.</b><br /><span class="opacity-75 text-base">Core Web Vitals. Reserve space, budget JavaScript.</span></div>
  <div class="text-xl"><b>Write the words.</b><br /><span class="opacity-75 text-base">The user's vocabulary, specific verbs, errors that say how to fix it.</span></div>
</div>

<DeepDive to="session/best-practices" label="05 Best practices, part A" />

<!--
Sechs Grundlagen, gut eine Minute. Nicht jede ausführen, zwei oder drei vertiefen.

- **Mit Menschen und Aufgaben starten:** Wer, welcher Job, welcher Kontext. Zuerst die drei wichtigsten Aufgaben.
- **Ein visuelles System bauen, keine Screens:** Tokens für Farbe, Typografie, Abstände. Komponenten wiederverwenden.
- **Jeden Zustand gestalten:** Laden, leer, partiell, Fehler, offline, veraltet, keine Berechtigung. KI vergisst das gern.
- **Accessibility ist Baseline:** WCAG 2.2 AA, nie nur Farbe, zuerst semantisches HTML.
- **Performance ist UX:** Core Web Vitals, Platz reservieren, JavaScript budgetieren.
- **Texte schreiben:** Vokabular der Nutzer:innen, präzise Verben, Fehlermeldungen, die sagen, wie man es behebt.
- Früh mit groben Prototypen testen: Fünf Nutzer:innen finden die meisten grossen Probleme.
- Nielsens zehn Heuristiken stehen im Anhang.
-->

---

# Baseline numbers worth remembering

<div class="grid grid-cols-2 gap-10 mt-2 text-xl">
<div>

## Accessibility (WCAG 2.2 AA)

- Text contrast **4.5 : 1**, large text and UI parts **3 : 1**
- Everything operable by keyboard, focus visible
- Touch targets **24 × 24 px** minimum, 44 to 48 px on touch
- Respect reduced motion

</div>
<div>

## Core Web Vitals (p75)

- **LCP** ≤ 2.5 s
- **INP** ≤ 200 ms
- **CLS** ≤ 0.1

Automated checks find only part of the issues. Test with a keyboard.

</div>
</div>

<DeepDive to="session/best-practices" label="05 Accessibility and performance" />

<!--
Zahlen zum Mitnehmen, ca. 1 Minute. Die Folie lädt zum Foto ein.

- **Kontrast:** Text 4.5:1, grosser Text und UI-Elemente 3:1.
- **Tastatur:** alles bedienbar, Fokus sichtbar.
- **Touch-Ziele:** mindestens 24 × 24 px nach WCAG 2.2, auf Touch-Geräten 44 bis 48 px. Reduced Motion respektieren.
- **Core Web Vitals (p75):** LCP ≤ 2.5 s, INP ≤ 200 ms, CLS ≤ 0.1.
- Wichtiger Hinweis: Automatische Checks finden nur einen Teil der Probleme. Immer auch mit der Tastatur testen.
-->

---

# Building with AI: five moves

<v-clicks>

1. **Constrain, don't describe.** "Make it modern" lets the model choose
   everything
2. **Put decisions in files.** Spec, tokens, skills, `AGENTS.md`
3. **Plan before building.** Review tokens and layout first
4. **Close the loop with evidence.** Screenshots, axe, keyboard, real users
5. **Review like a designer.** Not "does it look good?"

</v-clicks>

<DeepDive to="session/best-practices" label="05 Best practices, part B" />

<!--
Fünf Arbeitsprinzipien mit KI, per Klick einblenden. Jeweils ein Satz.

1. **Einschränken, nicht beschreiben.** «Mach es modern» lässt das Modell alles entscheiden.
2. **Entscheidungen in Dateien festhalten:** Spec, Tokens, Skills, `AGENTS.md`.
3. **Erst planen, dann bauen.** Tokens und Layout vorab prüfen.
4. **Den Kreis mit Evidenz schliessen:** Screenshots, axe, Tastatur, echte Nutzer:innen.
5. **Wie ein Designer prüfen.** Nicht «sieht es gut aus?».
- Diese Folie ist der rote Faden für Tooling und Experiment. Überleitung: «Wie sieht das als Ablauf aus?»
-->

---

# The loop that raises the floor

<div class="flow">
  <div>Brief + <code>DESIGN.md</code></div>
  <div class="arrow">→</div>
  <div>Plan: tokens, layout, states</div>
  <div class="arrow">→</div>
  <div><b>Human review</b></div>
  <div class="arrow">→</div>
  <div>Build</div>
  <div class="arrow">→</div>
  <div>Verify: screenshots, axe, keyboard</div>
  <div class="arrow">→</div>
  <div><b>Human UX review</b></div>
</div>

<div class="text-xl mt-8">

Repeat build and verify until the result meets the spec. The two human steps are
where judgement matters.

</div>

<DeepDive to="session/best-practices" label="05 Best practices, part B" />

<!--
Der Ablauf, der den Boden anhebt. Von links nach rechts durchgehen.

- Brief plus `DESIGN.md`, dann Plan (Tokens, Layout, Zustände), dann **menschliche Prüfung**, dann bauen, dann verifizieren (Screenshots, axe, Tastatur), dann **menschliche UX-Prüfung**.
- Bauen und Verifizieren wiederholen, bis das Resultat die Spec erfüllt.
- Die zwei menschlichen Schritte sind die Stellen, an denen Urteilsvermögen zählt.
- Einen Plan zu korrigieren kostet eine Minute, eine fertige UI zu korrigieren eine Stunde.
- Dem Agenten Augen geben: Screenshots, z. B. über Playwright oder Ähnliches.
-->

---

# Review like a designer

<div class="grid grid-cols-2 gap-8 text-lg">
  <ul>
    <li>Clear in <b>5 seconds</b>: what is this for, what next?</li>
    <li>Clear hierarchy, one dominant element</li>
    <li>Answers the user's question, not just data</li>
    <li>All states handled</li>
  </ul>
  <ul>
    <li>Consistent with the spec: tokens, components</li>
    <li>Keyboard, contrast, colour never alone</li>
    <li>Works at <b>360 px</b> and at 1440 px</li>
    <li>Real copy. Nothing that is only decoration</li>
  </ul>
</div>

<DeepDive to="session/best-practices" label="05 Critique checklist" />

<!--
Die Kritik-Checkliste, ca. 1 Minute. Beide Spalten kurz lesen.

- **In 5 Sekunden klar:** Wofür ist das, was kommt als Nächstes?
- Klare Hierarchie, ein dominantes Element.
- Beantwortet die Frage der Nutzer:in, nicht nur Daten.
- Alle Zustände behandelt.
- Konsistent mit der Spec: Tokens, Komponenten.
- Tastatur, Kontrast, Farbe nie allein.
- Funktioniert bei **360 px** und 1440 px.
- Echte Texte, nichts, das nur Dekoration ist.
- Das ist die Checkliste fürs nächste Pull Request (kommt in «Monday morning» wieder). Sie steht in der Doku und im Hand-out.
-->

---

# Know the "AI look"

Defaults, not choices:

<v-clicks>

- Identical rounded cards with the same soft shadow
- Big number, small label, gradient accent
- Tracked-out ALL-CAPS labels above every heading
- Fade-up animation on every section
- Cream background with a serif and a terracotta accent

</v-clicks>

<v-click>

None of these are wrong. They are wrong when nobody **decided** them.

</v-click>

<DeepDive to="session/tooling" label="06 The frontend-design skill" />

<!--
Der «KI-Look». Punkte per Klick einblenden. Ruhig, mit etwas Humor, ohne jemanden blosszustellen.

- Identische abgerundete Karten mit dem gleichen weichen Schatten.
- Grosse Zahl, kleines Label, Gradient-Akzent.
- Gesperrte GROSSBUCHSTABEN-Labels über jeder Überschrift.
- Fade-up-Animation bei jeder Sektion.
- Cremefarbener Hintergrund mit Serife und Terrakotta-Akzent.
- Pointe: Nichts davon ist falsch. Es ist falsch, wenn es niemand **entschieden** hat. Defaults, keine Entscheidungen.
- Diese Liste stammt auch aus dem `frontend-design`-Skill, der solche Muster explizit vermeiden will (kommt im Tooling-Teil).
-->

---

# Building AI features: control, transparency, recovery

<div class="grid grid-cols-2 gap-10 mt-2 text-xl">
  <ul>
    <li><b>Set expectations:</b> what it can and can't do</li>
    <li><b>Show your work:</b> sources, actions taken</li>
    <li><b>Keep control:</b> edit, undo, stop, approve</li>
    <li><b>Make errors recoverable</b></li>
    <li><b>Calibrate trust:</b> no false certainty</li>
  </ul>
<div class="text-2xl self-center">

What is the **cost of a wrong answer** here?

<span class="text-base opacity-70">The higher it is, the more review,
confirmation and transparency the interface needs.</span>

</div>
</div>

<DeepDive to="session/best-practices" label="05 Best practices, part C" />

<!--
Letzter Block, falls Features mit KI gebaut werden. Ca. 1 Minute.

- **Erwartungen setzen:** was die KI kann und was nicht.
- **Arbeit zeigen:** Quellen, ausgeführte Aktionen.
- **Kontrolle behalten:** bearbeiten, rückgängig machen, stoppen, freigeben.
- **Fehler behebbar machen.**
- **Vertrauen kalibrieren:** keine falsche Sicherheit vermitteln.
- Die Leitfrage rechts: **Was kostet eine falsche Antwort hier?** Je höher, desto mehr Review, Bestätigung und Transparenz braucht die Oberfläche.
- Quellen: Microsoft HAX Guidelines for Human-AI Interaction und Google PAIR Guidebook. Eine Chatbox ist nicht immer die richtige Oberfläche.
-->
