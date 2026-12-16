---
name: stack-principles
description: Use when deciding what to add to, change in or remove from the agent stack, or where a change belongs, such as a rule, skill, script, hook or line of AGENTS.md.
---

# Stack principles

## Pareto

This stack follows the Pareto principle: about 20% of the effort often reaches 80% of the results. Aim for low complexity, high yield.

- Choose the simplest change that delivers most of the value.
- Stop when more work adds complexity faster than it adds results.

## Skills first

- A skill is the default unit for knowledge, workflows, processes, principles and conventions.
- Add a rule, an always-loaded instruction, a custom agent, a hook or plugin code only when a skill cannot provide the behavior. Say why in the commit message.
- Make a behavior a mode, a `-mode` toggle that owns its skill, when not every user wants it or it applies at almost any step, such as before asking for approval, where triggers misfire. Put one tied to a rarer situation in an index. Say why in the commit message.
- Keep the session context, which loads in every session, to a few lines for behavior that must hold from the first turn, such as a mode that starts on or which skill to load first.
- Behavior that must always happen belongs in a script, a hook or a permission, not in prose, which only guides.
- Before adding a rule or skill, look for one that already covers the subject, and change it instead.

## Single source of truth

Each fact lives in one place, and everything else points at it, because a copy drifts unnoticed.

- Keep each concern in one skill and out of every other, so that no two skills overlap.
- A skill builds on another by naming it at the step that needs it, and leaves that skill's details to it.
- When two skills need the same rule, keep it in the skill whose concern it is, and have the other name that skill.
- When a project documents a fact, such as its branch names, review rules or setup, a skill names the project's file instead of restating it.

## Processes, not procedures

The stack teaches the processes work must respect and leaves the work to the agent's reasoning, because a fixed script breaks in cases nobody foresaw.

- Describe a way of working as a process: its deliverables, their order and their rules, leaving how to make each to the agent.
- Write steps for the agent to carry out only in a workflow, for one task whose steps are known but need an agent.
- `writing-skills` defines each type of skill.

## Which plugin

- Put a change generic to any project or person in this plugin. Put one specific to an employer, client, product or person in an add-on that builds on it, because this plugin is public, as `AGENTS.md` says.
- An add-on names the skill or file of this plugin that holds a fact, instead of copying it. It changes a skill of this plugin only through an override, as the `override-skills` repository skill says.

## What stays in AGENTS.md

Before changing `AGENTS.md`, read `references/agents-md.md`.
