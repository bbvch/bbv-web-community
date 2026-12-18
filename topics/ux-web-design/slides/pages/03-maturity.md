---
layout: section
---

# UX and design maturity

<!--
Abschnitt 3, ca. 7 Minuten. Ziel: ein gemeinsames Modell, um zu beschreiben, wo ein Kunde oder Projekt steht. So wählen wir das richtige Mass an Unterstützung.
-->

---

# Four levels

<div class="grid grid-cols-4 gap-4 mt-2 text-base">
<div>
    <h3 class="text-base font-bold">1 · Ad-hoc</h3>
    <p class="opacity-70">"Noob"</p>
    <p>Decisions while coding. Ambitious CSS, no system.</p>
    <p><b>Helps:</b> one palette and type scale, a component library, a one-page spec.</p>
</div>
<div>
    <h3 class="text-base font-bold">2 · Template-driven</h3>
    <p class="opacity-70">"Basic AI hipster"</p>
    <p>Templates and AI suggestions, little research.</p>
    <p><b>Helps:</b> task-based brief, spec plus skill, a critique habit.</p>
</div>
<div>
    <h3 class="text-base font-bold">3 · Structured</h3>
    <p class="opacity-70">"Intermediate"</p>
    <p>A UX process, research, a design system.</p>
    <p><b>Helps:</b> tokens shared with Figma, CI checks, AI inside the system.</p>
</div>
<div>
    <h3 class="text-base font-bold">4 · Integrated</h3>
    <p class="opacity-70">"Advanced"</p>
    <p>UX specialists, continuous research, governance.</p>
    <p><b>Helps:</b> fit into their process, excel at engineering.</p>
</div>
</div>

<DeepDive to="session/maturity-levels" label="03 Maturity levels" />

<!--
Die vier Stufen zügig durchgehen, pro Stufe etwa 30 Sekunden.

- **1 Ad-hoc («Noob»):** Entscheide fallen beim Coden. Ambitioniertes CSS, aber kein System. Hilft: eine Palette und Typo-Skala, eine Komponentenbibliothek, eine einseitige Spec.
- **2 Template-driven («Basic AI Hipster»):** Templates und KI-Vorschläge, wenig Research. Hilft: aufgabenbasiertes Brief, Spec plus Skill, Review-Gewohnheit.
- **3 Structured («Intermediate»):** UX-Prozess, Research, Design System. Hilft: Tokens mit Figma teilen, CI-Checks, KI innerhalb des Systems.
- **4 Integrated («Advanced»):** UX-Spezialist:innen, laufende Research, Governance. Wir fügen uns in ihren Prozess ein und glänzen durch Engineering.
- Die Reife gilt für den Kunden, das Projektteam **und für uns selbst**.
- Mit Kunden neutrale Namen verwenden, nicht «Noob». Die Stufen entsprechen grob dem sechsstufigen NN/g-Modell.
- Die Selbsteinschätzung mit acht Fragen steht im Anhang.
-->

---
layout: statement
---

# AI makes teams look one level more mature than they are.

Polish says nothing about research, structure, accessibility or consistency.

<DeepDive to="session/maturity-levels" label="03 A note on AI and maturity" />

<!--
Eine der wichtigsten Aussagen der Session, bewusst einen Moment wirken lassen.

- KI lässt Teams eine Stufe reifer aussehen, als sie sind. Ein Team auf Stufe 1 kann Screens produzieren, die nach Stufe 3 aussehen.
- Die Politur sagt nichts darüber, ob Research, Struktur, Accessibility und Konsistenz vorhanden sind.
- Verbindung zum aesthetic-usability effect von vorhin.
- Mögliche Diskussionsfrage: «Wie kann ein Team wie Stufe 3 aussehen und trotzdem auf Stufe 1 sein?»
-->

---

# What does the customer bring?

<div class="text-base">

| Situation                          | We can rely on                       | Our stance                                 |
| ---------------------------------- | ------------------------------------ | ------------------------------------------ |
| **A** Has UX specialists           | Research, flows, designs, Figma      | Implement faithfully, feed back early      |
| **B** Has a design language/system | Tokens, components, guidelines       | Follow it, flag gaps, don't invent         |
| **C** Has a component library only | Components, no usage guidance        | Add a thin usage spec, don't invent a look |
| **D** Has nothing                  | Nothing, but expects professional UI | **We provide the guidance**                |

</div>

<v-click>

Today's focus: **D**, at maturity level **1 or 2**.

</v-click>

<DeepDive to="session/scenario-matrix" label="04 Scenario matrix" />

<!--
Dritte Dimension: Was bringt der Kunde mit? Reife sagt, wie gut ein Team arbeitet, aber nicht, welche Artefakte existieren.

- **A, hat UX-Spezialist:innen:** Research, Flows, Designs, meist Figma. Wir setzen treu um und geben früh Feedback.
- **B, hat Designsprache oder System:** Tokens, Komponenten, Guidelines. Wir folgen, melden Lücken, erfinden nichts.
- **C, hat nur eine Komponentenbibliothek:** Komponenten, aber keine Nutzungsanleitung. Wir ergänzen eine dünne Usage-Spec und erfinden keinen eigenen Look.
- **D, hat nichts:** erwartet aber trotzdem professionelle UI. **Wir liefern die Anleitung.**
- Per Klick den Fokus einblenden: Heute geht es um **D bei Reifegrad 1 oder 2**. Das ist der häufigste Fall, und dort passen KI-Defaults am schlechtesten.
- Situationen lassen sich kombinieren (A + B ist üblich) und unterscheiden sich je nach Team beim gleichen Kunden.
- Überleitung zur Übung.
-->
