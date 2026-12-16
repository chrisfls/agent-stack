# Sort skills into four types, and ship as a process

## Why

The repository skills for writing skills knew two types of skill: knowledge, and a workflow of numbered steps. A skill for a way of working, such as how a bug becomes a merged fix, came out as a list of commands. That forces one path to each result, and copies the steps of the skills that help with it.

The maintainer sorts skills into knowledge, workflows and processes. A workflow is a procedure: the steps of one task, for when the agent must be told how. A process describes the bureaucracy of a way of working: what it must deliver, in which order, and its rules, with hints and the skills available to help, but not how to do the core of the work.

A review of this change's first draft found:

- `ship-task` and `ship-slice` are written as numbered steps, but what they say is deliverables and what makes each done: documents before code, the 500-line rule, approval of the plan, labels, CI, a report. In `ship-slice` the core of the work is one line, "Make the change". The draft still gave `ship-task` as its example of a workflow.
- 29 of the 52 skills have no numbered steps. Most are rules for a situation, such as `ask-before-notifying`, or modes. None of the three types fits them.
- A process that names every helper skill as optional would make a skill of rules, such as `ask-before-notifying`, optional too.

## What changes

- `writing-skills` sorts each skill into one of four types: knowledge, rules, workflow and process. An index skill has none.
  - A workflow teaches one task the agent must be told how to do, with its fixed steps in a script. A process describes the bureaucracy around work it does not teach. A task in which no step takes judgment is a script.
  - A process names a skill that can help as available, and a skill whose way is required as binding, such as a rules skill that applies.
- `stack-principles` gains the principle "Describe processes, not how to act within them".
- `ship-task` and `ship-slice` become processes: their deliverables in order, with what makes each done, then their rules and hints. What they require stays the same.

## Impact

- Capability `shipping-process` is new. The requirements of `shipping-verification` still hold.
- Installed skills: `ship-task`, `ship-slice` and its `references/demo-video.md`.
- Repository skills, which no spec covers: `writing-skills`, `stack-principles`. The README's intro says the same.
