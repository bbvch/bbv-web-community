---
layout: section
---

# Types of web applications

<!--
Abschnitt 2, ca. 8 Minuten. Ziel: zeigen, dass «Webanwendung» keine einheitliche Sache ist und dass der Typ bestimmt, worauf es ankommt.
-->

---

# A web application is not one thing

<div class="text-sm">

| Type                                | Dominant concern                        | Cost of error  |
| ----------------------------------- | --------------------------------------- | -------------- |
| Product / landing pages             | Speed, clarity, conversion              | Low            |
| Dashboards                          | Information design, filtering           | Medium         |
| Line-of-business apps               | Workflow efficiency                     | Medium to high |
| E-commerce                          | Trust, checkout, conversion             | Revenue        |
| HMIs / kiosk mode                   | Clarity, safety, accessibility          | High, critical |
| Customer portals                    | Task completion, trust                  | Medium         |
| Public-sector forms                 | Accessibility, plain language           | Legal          |
| AI-native apps                      | Trust, control, transparency            | Varies         |
| Web-based mobile apps (PWA, hybrid) | Touch ergonomics, offline, platform fit | Low to high    |

</div>

<DeepDive to="session/application-types" label="02 Application types (all 12)" />

<!--
Nicht alle Zeilen vorlesen. Drei oder vier Typen herauspicken, die für das Publikum am meisten zählen. Alle zwölf stehen im Anhang und in der Doku.

- Die Spalte «Cost of error» ist wichtig: Eine Landingpage verzeiht Fehler eher als ein HMI auf einem Medizingerät oder ein Behördenformular.
- Dashboards: Informationsdesign und Filterung. HMIs: Klarheit und Sicherheit, hohe Fehlerkosten. Öffentliche Formulare: Accessibility und einfache Sprache, rechtliche Folgen.
- **HMI** wird oft auch **Kiosk-Modus** genannt: eine Web-App im Vollbild auf einem dedizierten Gerät, ohne Browser-Chrome. Wir meinen denselben Typ.
- **Web-basierte Mobile Apps:** mobiles Web, PWA oder Hybrid-App (Web-App in nativer Hülle, z. B. Capacitor). Touch, Offline und Plattformgefühl stehen im Vordergrund.
- Aussage: Der Typ entscheidet, was dominiert. Dieselbe KI-Standardlösung passt also nicht überall.
-->

---

# Accessibility applies to every type

<div class="grid grid-cols-2 gap-10 text-base mt-2">
<div>

**Baseline for all types**

- Keyboard path for the main task
- Contrast, colour never the only signal
- Labels, errors and focus in forms
- Text scales, layout reflows at 360 px
- axe and Lighthouse, **plus** a manual pass

</div>
<div>

**Weighs most when public-facing**

- Landing pages, e-commerce, portals
- Public-sector services, content sites
- Mobile apps from public stores
- Unknown audience, legal obligations (BehiG, EU Accessibility Act: verify per
  customer)

</div>
</div>

<DeepDive to="session/application-types" label="02 Accessibility applies to every type" />

<!--
Diese Folie ist eine Folge der Diskussion: Accessibility ist kein Typ, sondern eine Grundanforderung für alle Typen.

- Bei **öffentlich zugänglichen** Apps wiegt sie am schwersten: Die Nutzer:innen sind unbekannt und nicht schulbar, und rechtliche Vorgaben sind am wahrscheinlichsten (BehiG in der Schweiz für öffentliche Stellen, European Accessibility Act für viele Konsumentendienste). Pro Kunde prüfen.
- Interne Tools sind nicht ausgenommen: Auch Kolleg:innen haben Einschränkungen, und gute Tastatur- und Kontrastqualität macht geübte Nutzer:innen schneller.
- Automatische Tools (axe, Lighthouse) finden nur einen Teil der Probleme. Tastatur und Screenreader bleiben nötig.
- Bei HMIs und Kiosken auch an Erreichbarkeit der Bedienelemente denken, bei Mobile Apps an VoiceOver, TalkBack und die Systemschriftgrösse.
-->

---

# Where AI defaults fit, and where not

AI defaults lean towards marketing-site style: big headings, cards, gradient
accents, generic data.

<div class="text-sm">

| Type                                                                | Fit of the AI default                                               |
| ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| Dashboards, LOB, HMI, public forms                                  | <span class="px-2 rounded bg-red-100 text-red-800">poor</span>      |
| Landing pages, e-commerce, portals, AI-native, content, mobile apps | <span class="px-2 rounded bg-amber-100 text-amber-800">mixed</span> |
| Internal admin tools                                                | <span class="px-2 rounded bg-green-100 text-green-800">good</span>  |

</div>

_Our own judgement (opinion), not a measurement._

<DeepDive to="session/scenario-matrix" label="04 Scenario matrix" />

<!--
Die Heatmap ist unsere eigene Einschätzung, **keine Messung**. Das ausdrücklich sagen (steht auch auf der Folie als «opinion»).

- KI-Defaults tendieren zum Marketing-Site-Stil: grosse Überschriften, Karten, Gradient-Akzente, generische Daten.
- Schlecht passend (rot): Dashboards, Line-of-Business, HMI, öffentliche Formulare. Dort braucht es Informationsdichte, Effizienz, Sicherheit oder Accessibility statt Optik.
- Gemischt (gelb): Landingpages, E-Commerce, Portale, KI-native Apps, Content-Sites, mobile Web-Apps (responsiv, aber nicht app-artig). Sieht gut aus, aber Details wie Checkout, Vertrauen, Vokabular oder Transparenz fehlen leicht.
- Gut (grün): interne Admin-Tools. Dort reichen Komponentenbibliothek und Spec meist.
- Das Experiment wurde bewusst im roten Bereich angesiedelt (Dashboard).
-->

---

# Three spotlights

<div class="grid grid-cols-3 gap-6 mt-4 text-base">
<div>
    <h3 class="text-lg font-bold">Dashboards</h3>
    <p>Answer <em>"what needs attention?"</em> before showing data.</p>
    <ul>
      <li>Thresholds and freshness</li>
      <li>A table next to every chart</li>
      <li>Never colour alone</li>
    </ul>
</div>
<div>
    <h3 class="text-lg font-bold">HMIs / kiosk mode</h3>
    <p>Touch, gloves, glare, consequences.</p>
    <ul>
      <li>Large targets, no hover</li>
      <li>Confirm and undo</li>
      <li>High cost of error: <b>involve a specialist</b></li>
    </ul>
</div>
<div>
    <h3 class="text-lg font-bold">AI-native apps</h3>
    <p>The AI will be wrong sometimes.</p>
    <ul>
      <li>Show sources and actions</li>
      <li>Keep the user in control</li>
      <li>Make errors cheap to fix</li>
    </ul>
</div>
</div>

<DeepDive to="session/application-types" label="02 Application types" />

<!--
Drei Beispiele, jeweils etwa eine Minute. Nicht alles vorlesen.

- **Dashboards:** Zuerst die Frage «Was braucht Aufmerksamkeit?» beantworten, dann Daten zeigen. Schwellenwerte und Aktualität anzeigen. Neben jedes Diagramm eine Tabelle. Nie nur Farbe als Information.
- **HMIs / Kiosk-Modus:** Touch, Handschuhe, Blendung, Konsequenzen. Grosse Ziele, kein Hover. Bestätigen und Rückgängig machen. Bei hohen Fehlerkosten **Spezialist:in beiziehen**. Das ist eine klare Eskalationsregel.
- **KI-native Apps:** Die KI wird manchmal falsch liegen. Quellen und Aktionen zeigen, Kontrolle beim Nutzer lassen, Fehler günstig korrigierbar machen. Kommt später in den Best Practices wieder.
-->

---

# Three questions before any design

<v-clicks>

1. **Who** uses it, how often, and how expert are they?
2. **What** is the one job the screen must do well?
3. **What does an error cost?** (money, time, safety, legal)

</v-clicks>

<v-click>

The answers decide density, validation, testing effort, and when to escalate.

</v-click>

<DeepDive to="session/application-types" label="02 Cross-cutting observations" />

<!--
Zusammenfassung des Abschnitts. Die drei Fragen per Klick einblenden.

1. **Wer** nutzt es, wie oft, wie versiert?
2. **Was** ist die eine Aufgabe, die der Screen gut erledigen muss?
3. **Was kostet ein Fehler?** (Geld, Zeit, Sicherheit, Recht)

- Die Antworten bestimmen Dichte, Validierung, Testaufwand und den Zeitpunkt der Eskalation.
- Das ist die Frage, die wir uns vor jedem Prompt stellen sollten. Ohne diese Antworten wählt das Modell alles selbst.
- Überleitung: «Neben dem Typ gibt es eine zweite Dimension, nämlich die Reife des Kunden.»
-->
