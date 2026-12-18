---
name: ux-review
description: >-
  Review a screen, flow, branch or pull request of the web application against
  the project's DESIGN.md, UX brief and a UX/accessibility checklist, and report
  findings with evidence and severity. Use when the user asks for a UX, UI,
  design or accessibility review, before a release of UI changes, or to critique
  AI-generated UI.
---

# UX Review

Produce an evidence-based review of UI work. This skill **reports findings**. It does not fix them unless the user asks.

## Inputs to read first

1. `apps/web/DESIGN.md`: tokens and design rules.
2. `apps/web/ux-brief.md`: users, top tasks, principles, cost of error, states, accessibility targets.
3. `docs/src/content/docs/concepts/ux/` and ADRs in `docs/src/content/docs/decisions/` that concern the UI.
4. The change under review: `git diff`, the files, or the URL the user names.

If `DESIGN.md` or `ux-brief.md` is missing or still contains `<placeholders>`, say so first. The review can then only use general heuristics.

## Gather evidence

Prefer evidence over opinion. Do what the environment allows and state what was not possible:

- Start the app and take screenshots at 360, 768 and 1440 px (Playwright if available), including the empty, error and loading states where reachable.
- Run the accessibility check configured in the repository (for example axe through Playwright, or `nx run web:a11y`). Automated checks find only part of the issues, so also exercise the keyboard path of the main task.
- Search the changed files for hard-coded colours, font sizes and spacing that are not tokens.
- Check contrast of any new colour pair.

## Checklist

**Task and hierarchy**

- Can a user in the "Users and context" table tell in five seconds what this screen is for and what to do next?
- Does it serve one of the top tasks? Is the most important thing the most prominent?
- Does it answer the user's question, or only display data?

**Consistency with the design language**

- Tokens and library components used? No second visual language?
- Status colours used only for status? Status never conveyed by colour alone?
- Vocabulary matches the glossary and the brief? Button labels are specific verbs?

**States and error handling**

- Loading, empty, error, stale or offline and no-permission states handled?
- Errors say what happened and how to fix it? Destructive actions confirmable or undoable, in proportion to the cost of error?

**Accessibility**

- Keyboard operable, visible focus, logical focus order?
- Semantic HTML, labels for all form controls, text alternatives, landmarks and heading order?
- Contrast of text (4.5:1, large text 3:1) and UI components (3:1)? Target size?
- `prefers-reduced-motion` respected? Usable at 200 % zoom?

**Responsive and performance**

- Works at 360 px without page-level horizontal scroll? Is the small-screen layout designed, not shrunk?
- Layout shift, large images or fonts, unnecessary JavaScript?

**If the change contains AI features**

- Does the user see what the AI did or used (sources, actions)? Can they correct, undo or stop it?
- What happens when the AI is wrong, and how costly is that (see cost of error in the brief)?

**Generic-output check**

- Does anything exist only as decoration, or only because it is the common AI default (identical cards with soft shadows, gradient accents, big number with small label, fade-up animations everywhere)?

## Report format

```
## UX review: <scope>
Evidence: <what was run and looked at, and what could not be checked>

### Blocking (fix before release)
- <finding>: <where> | <evidence> | <which DESIGN.md or brief rule, or heuristic> | <suggested fix>

### Should fix
### Consider
### What works well

### Needs a human decision
- <question for the customer or a UX specialist>
```

Severity guide: **Blocking** means a user cannot complete a top task, an accessibility barrier, or a safety or data-loss risk. **Should fix** means a clear violation of `DESIGN.md` or noticeable friction. **Consider** is polish.

## Boundaries

- Do not invent preferences. Cite the rule in `DESIGN.md` or the brief, or name the heuristic.
- Do not edit `DESIGN.md` to make the UI pass. If the rule looks wrong, list it under "Needs a human decision".
- This review is not a usability test. State that real users have not been involved, and recommend a task test with users for high-risk flows.
- High cost-of-error interfaces (medical, industrial HMI) need a specialist and the customer's usability process. Say so.
