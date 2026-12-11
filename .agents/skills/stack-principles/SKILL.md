---
name: stack-principles
description: Use when deciding what to add to, change in or remove from the agent stack, or where a change belongs, such as a rule, skill, script, hook or line of AGENTS.md.
---

# Stack principles

## Pareto

This stack follows the Pareto principle, also called the 80/20 rule: about 20% of the effort often reaches 80% of the results. The goal is that sweet spot, low complexity with high yield.

- Choose the simplest change that delivers most of the value.
- Stop when more work adds complexity faster than it adds results.

## Skills first

- A skill is the default unit for knowledge, workflows, principles and conventions.
- Add a rule, an always-loaded instruction, a custom agent, a hook or plugin code only when a skill cannot provide the behavior. Say why in the commit message.
- Keep the always-loaded bootstrap to a few lines that tell the agent which skill to load first.
- Behavior that must always happen belongs in a script, a hook or a permission, not in prose. Prose is guidance, not enforcement.
- Before adding a rule or skill, look for one that already covers the subject, and change it instead.

## Single source of truth

Each fact lives in one place, and everything else points at it. A copy drifts from its source without anyone noticing.

- Give each skill one concern, and keep that concern out of every other skill, so that each skill has a clear distinction from the rest.
- A skill builds on another by naming it at the step that needs it, and leaves that skill's details to it.
  - `address-reviews` runs `address-code-reviews` for each pull request, and says nothing about how to read pull requests or their comments.
- When two skills need the same rule, keep it in the skill whose concern it is, and have the other name that skill.
- When a project documents a fact, such as its branch names, review rules or setup, a skill names the project's file instead of restating it.
- An add-on names the skill or file of this plugin that holds a fact, instead of copying it. When it changes a convention, it names the source it overrides and states only the difference.

## What stays in AGENTS.md

`AGENTS.md` loads in every session, and repositories that vendor this one import it. Keep a rule there only when it passes one of these tests. Move every other rule to a repository skill.

- It guards against harm that no later step undoes, such as a leaked secret or published private content.
- The agent would break it before it knew to load a skill, such as the branch to work on.
- A one-line pointer to the repository skill for a kind of change is fine.
- Write each line so that it reads correctly from every repository that imports the file.
