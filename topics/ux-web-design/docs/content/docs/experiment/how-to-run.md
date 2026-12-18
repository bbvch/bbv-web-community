---
title: 'How to run the experiment'
description: 'Materials, setup and steps for running conditions A and B.'
sidebar:
  label: 'How to run'
  order: 0
---

Question: **how much does a design spec and a design skill change the UI an AI
agent produces for the same one-sentence request?**

Full protocol, hypotheses and threats to validity:
[The experiment](../../session/the-experiment/) (session section 07).

| File                                          | Purpose                                              |
| --------------------------------------------- | ---------------------------------------------------- |
| [`prompt-a-baseline.md`](../prompt-a/)        | Condition A: the pure prompt                         |
| [`prompt-b-guided.md`](../prompt-b/)          | Condition B: the same prompt plus spec and skill     |
| [`design-spec.md`](../design-spec/)           | The design spec given to condition B (`DESIGN.md`)   |
| [`rubric.md`](../rubric/)                     | How outputs are measured and rated                   |
| [`results-template.md`](../results-template/) | Template to record results                           |
| [`results.md`](../results/)                   | Results so far (first round: A1 and B1)              |
| `new-run.sh`                                  | Creates a clean project for a run                    |
| `starter/`                                    | Blank Vite+ TypeScript app every run starts from     |
| `runs/`                                       | Screenshots and notes per run (created when running) |

## How to run

```sh
# 1. Create a clean project per run. Runs are created OUTSIDE this repo
#    (../ux-web-design-runs) so the agent can't read the meeting material.
experiment/new-run.sh A 1
experiment/new-run.sh B 1
#    (B clones anthropics/skills, records the commit; pin it with SKILL_REF=<hash> for later runs)

# 2. For each run:
cd ../ux-web-design-runs/A1
pnpm install
# start a fresh agent session in this directory, paste the prompt, let it finish, no follow-ups

# 3. Capture: transcript, screenshots at 1440 / 768 / 360 px plus detail view, measurements from rubric.md
#    Copy screenshots and notes into experiment/runs/<run-id>/ in this repo.
```

Repeat for runs 1 to 3 in each condition. Use the same model, version and
settings throughout.
