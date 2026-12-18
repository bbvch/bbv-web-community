---
title: Design sources
description: Which design artefacts exist outside this repository, where they are, who owns
  them and which one is authoritative.
---

Design artefacts that are not plain text live outside git. This page says where,
and what wins if they disagree.

## Customer situation

<Pick one and delete the others.>

- **A. The customer has UX specialists.** Their design files are the source of
  truth. We implement them and give engineering feedback early.
- **B. The customer has a design system.** Their system is the source of truth.
  We follow it and flag gaps rather than inventing patterns.
- **C. The customer has a component library only.** `DESIGN.md` adds the usage
  rules on top. We do not invent a look.
- **D. The customer has nothing.** `DESIGN.md` is the source of truth. It was
  decided with the customer on <date>.

## Register

| Artefact                         | Location         | Owner  | Authoritative for             | Last synced with `DESIGN.md` |
| :------------------------------- | :--------------- | :----- | :---------------------------- | :--------------------------- |
| <Figma file / design system>     | <link>           | <name> | <tokens, components, screens> | <date>                       |
| <Customer brand guide>           | <link>           | <name> | <logo, brand colours>         | <date>                       |
| <Research findings (anonymised)> | <link or folder> | <name> | <what we know about users>    | <date>                       |

## Rules

- If an artefact and `DESIGN.md` disagree, the one marked authoritative wins and
  the other is fixed.
- Research recordings and transcripts contain personal data. They stay out of
  this repository. Only anonymised findings are summarised here.
- Add a link only together with its owner and what it is authoritative for.
