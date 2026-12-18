---
title: 'References and resources'
description: 'Links to read after the session, grouped by topic.'
---

For attendees to use after the session. Grouped by topic, roughly in the order
of the session. Links were checked in December 2026. Tool documentation changes
quickly, so prefer the linked source over our summary.

**Start here if you only have an hour:**

1. [NN/g: 10 Usability Heuristics](https://www.nngroup.com/articles/ten-usability-heuristics/)
2. [Laws of UX](https://lawsofux.com/)
3. [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)
4. [The `frontend-design` skill](https://github.com/anthropics/skills/tree/main/skills/frontend-design)
   (a 70-line file, read it in 5 minutes)
5. [Google PAIR People + AI Guidebook](https://pair.withgoogle.com/guidebook/)

---

## Foundations

UX and web design, definitions, heuristics, methods. (Session section
[01](../session/ux-vs-web-design/))

- [NN/g: The Definition of User Experience](https://www.nngroup.com/articles/definition-user-experience/)
- [NN/g: Usability 101](https://www.nngroup.com/articles/usability-101-introduction-to-usability/)
- [NN/g: 10 Usability Heuristics for User Interface Design](https://www.nngroup.com/articles/ten-usability-heuristics/)
- [NN/g: The Aesthetic-Usability Effect](https://www.nngroup.com/articles/aesthetic-usability-effect/)
- [NN/g: Why You Only Need to Test with 5 Users](https://www.nngroup.com/articles/how-many-test-users/)
- [NN/g: UX Research Cheat Sheet](https://www.nngroup.com/articles/ux-research-cheat-sheet/)
- [ISO 9241-210: Human-centred design for interactive systems](https://www.iso.org/standard/77520.html)
- [Laws of UX](https://lawsofux.com/)

**Books**

- Steve Krug, _Don't Make Me Think_ (short, the best first book)
- Don Norman, _The Design of Everyday Things_
- Adam Wathan and Steve Schoger,
  [_Refactoring UI_](https://www.refactoringui.com/) (visual design for
  developers)
- Stephen Few, _Information Dashboard Design_
  ([Perceptual Edge](https://www.perceptualedge.com/))
- Jenifer Tidwell and others, _Designing Interfaces_ (pattern catalogue)

## Maturity and process

(Session section [03](../session/maturity-levels/))

- [NN/g: UX Maturity Model](https://www.nngroup.com/articles/ux-maturity-model/)
  (six stages, which we compressed to four)
- [GOV.UK Service Manual](https://www.gov.uk/service-manual): a complete example
  of a mature, open design process with lightweight practices we can copy

## Application types

(Session section [02](../session/application-types/))

**E-commerce**

- [Baymard Institute: Checkout usability research](https://baymard.com/research/checkout-usability)

**Dashboards and data**

- Stephen Few, _Information Dashboard Design_ (see Books)
- [IBM Carbon Design System: data visualisation guidance](https://carbondesignsystem.com/)

**Public services and forms**

- [GOV.UK Design System / Service Manual: design](https://www.gov.uk/service-manual/design)
- [US Web Design System](https://designsystem.digital.gov/)
- [Fedlex: Swiss Disability Equality Act (BehiG, SR 151.3)](https://www.fedlex.admin.ch/eli/cc/2003/667/de)
- [Zugang für alle (Access for all) Foundation](https://access-for-all.ch/):
  Swiss accessibility competence centre
- [EU: European Accessibility Act and digital accessibility policy](https://digital-strategy.ec.europa.eu/en/policies/accessibility)

**Web-based mobile apps (PWA, hybrid)**

- [web.dev: Learn PWA](https://web.dev/learn/pwa)
- [MDN: Progressive web apps](https://developer.mozilla.org/en-US/docs/Web/Progressive_web_apps)
- [Capacitor](https://capacitorjs.com/): web app in a native shell (hybrid apps)
- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
  and [Material Design 3](https://m3.material.io/): platform navigation and
  touch conventions
- [W3C WAI: Mobile accessibility](https://www.w3.org/WAI/standards-guidelines/mobile/)

**HMIs, kiosk mode and regulated devices**

- [IEC 62366-1: Medical devices, application of usability engineering](https://webstore.iec.ch/en/publication/21863)
- ISA-101: Human-machine interfaces for process automation systems (ISA
  standard, see [isa.org](https://www.isa.org/))
- [WCAG 2.2: Target Size (Minimum)](https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html)
  (a floor, not a target, for touch)
- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
  (touch targets and ergonomics)

## Accessibility

- [WCAG 2.2](https://www.w3.org/TR/WCAG22/) and the
  [Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)
- [W3C WAI overview of WCAG](https://www.w3.org/WAI/standards-guidelines/wcag/)
- [ARIA Authoring Practices Guide](https://www.w3.org/WAI/ARIA/apg/): patterns
  for accessible widgets
- [WebAIM Contrast Checker](https://webaim.org/resources/contrastchecker/)
- [W3C WAI: Mobile accessibility](https://www.w3.org/WAI/standards-guidelines/mobile/):
  how WCAG applies to mobile web and hybrid apps

**Automated accessibility tools**

They find only part of the issues (typically the machine-checkable subset of
WCAG). Add a keyboard and screen-reader pass.

- [axe-core](https://github.com/dequelabs/axe-core): the open-source rules
  engine behind most of the tools below
- [axe DevTools](https://www.deque.com/axe/devtools/): browser extension from
  Deque, built on axe-core
- [`@axe-core/playwright`](https://github.com/dequelabs/axe-core-npm/tree/develop/packages/playwright)
  and
  [Playwright: Accessibility testing](https://playwright.dev/docs/accessibility-testing):
  run axe in end-to-end tests and CI, also usable by agents
- [Lighthouse accessibility audits](https://developer.chrome.com/docs/lighthouse/accessibility/scoring):
  accessibility score in Chrome DevTools and CI, weighted by axe rules
- [W3C WAI: Web accessibility evaluation tools list](https://www.w3.org/WAI/test-evaluate/tools/list/):
  filterable list of further tools

## Performance

- [web.dev: Core Web Vitals](https://web.dev/articles/vitals)
- [Largest Contentful Paint](https://web.dev/articles/lcp),
  [Interaction to Next Paint](https://web.dev/articles/inp),
  [Cumulative Layout Shift](https://web.dev/articles/cls)
- [Lighthouse](https://developer.chrome.com/docs/lighthouse/overview)

## UX for AI features

(Session section
[05](../session/best-practices/#part-c-best-practices-when-building-ai-features))

- [Google PAIR: People + AI Guidebook](https://pair.withgoogle.com/guidebook/)
- [Microsoft HAX Toolkit](https://www.microsoft.com/en-us/haxtoolkit/) (design
  library, workbook, playbook)
- [Microsoft Research: Guidelines for Human-AI Interaction, 18 best practices](https://www.microsoft.com/en-us/research/articles/guidelines-for-human-ai-interaction-eighteen-best-practices-for-human-centered-ai-design/)
- [NN/g: AI: First New UI Paradigm in 60 Years](https://www.nngroup.com/articles/ai-paradigm/)
- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/):
  includes a machine learning pattern page

## AI design context: specs, skills, tokens

(Session section [06](../session/tooling/))

**Design spec (`DESIGN.md`)**

- [google-labs-code/design.md](https://github.com/google-labs-code/design.md):
  format specification (alpha at time of writing)
- [Specification document](https://github.com/google-labs-code/design.md/blob/main/docs/spec.md)
- [VoltAgent/awesome-design-md](https://github.com/VoltAgent/awesome-design-md):
  community collection of example `DESIGN.md` files
- [Google Stitch](https://stitch.withgoogle.com/): where the format originated
- Our worked example: [`experiment/design-spec.md`](../experiment/design-spec/)

**Skills**

- [anthropics/skills](https://github.com/anthropics/skills): Anthropic's skills
  repository
- [`frontend-design` skill](https://github.com/anthropics/skills/tree/main/skills/frontend-design)
- [Agent Skills overview (Anthropic docs)](https://docs.claude.com/en/docs/agents-and-tools/agent-skills/overview)
- [Skills in Claude Code](https://docs.claude.com/en/docs/claude-code/skills)
- [Agent Skills open format](https://agentskills.io)

**Design tokens**

- [Design Tokens Community Group (W3C)](https://www.designtokens.org/): the
  format specification

**Model Context Protocol**

- [modelcontextprotocol.io](https://modelcontextprotocol.io/)

## Documentation and monorepo setup

(Session section [08](../session/ux-docs-in-a-project/))

- [froko/nx-dotnet-monorepo](https://github.com/froko/nx-dotnet-monorepo): the
  monorepo template with arc42 docs and skills
- [arc42](https://arc42.org/): architecture documentation template (chapter 8
  includes UX concepts)
- [Astro Starlight](https://starlight.astro.build/): the docs site framework
  used by the template
- [AGENTS.md convention](https://agents.md)
- [Nx](https://nx.dev/)
- [`@google/design.md` linter](https://github.com/google-labs-code/design.md):
  `npx @google/design.md lint DESIGN.md`
- Our drop-in [`kit/`](../kit/)

## Tools

**Design**

- [Figma](https://www.figma.com/)
- [Figma MCP server: developer docs](https://developers.figma.com/docs/figma-mcp-server/)
- [Figma Help: Guide to the Dev Mode MCP server](https://help.figma.com/hc/en-us/articles/32132100833559-Guide-to-the-Dev-Mode-MCP-Server)

**Component libraries and design systems**

- [shadcn/ui](https://ui.shadcn.com/)
- [Radix UI](https://www.radix-ui.com/) and
  [React Aria](https://react-spectrum.adobe.com/react-aria/)
- [Material Design 3](https://m3.material.io/)
- [IBM Carbon](https://carbondesignsystem.com/)
- [Microsoft Fluent 2](https://fluent2.microsoft.design/)
- [Tailwind CSS](https://tailwindcss.com/)
- [Storybook](https://storybook.js.org/)

**Verification**

- [Playwright](https://playwright.dev/): browser automation and screenshots,
  also usable by agents
- [axe-core](https://github.com/dequelabs/axe-core) and
  [axe DevTools](https://www.deque.com/axe/devtools/): automated accessibility,
  see [Accessibility](#accessibility)
- [Lighthouse](https://developer.chrome.com/docs/lighthouse/overview):
  performance, accessibility, SEO, best practices

## This repository

| Resource                                                                       | What for                                |
| ------------------------------------------------------------------------------ | --------------------------------------- |
| [README](../)                                                                  | Overview                                |
| [Agenda](../session/agenda/)                                                   | Session flow                            |
| [Best-practice checklist](../session/best-practices/#7-review-like-a-designer) | Critique AI-generated UI                |
| [Design spec example](../experiment/design-spec/)                              | Template to adapt                       |
| [Experiment protocol](../session/the-experiment/)                              | Repeat or extend the experiment         |
| [UX docs in a project](../session/ux-docs-in-a-project/)                       | Where documentation lives in a monorepo |
| [Starter kit](../kit/)                                                         | Drop-in files for a project             |

## How to keep this list useful

- Add a link only with a one-line reason why it's worth reading.
- Prefer primary sources (standards, vendor docs, the repositories) over
  summaries.
- When a tool's page changes or disappears, fix it here. Don't leave dead links.
