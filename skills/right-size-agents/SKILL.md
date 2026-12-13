---
name: right-size-agents
description: Use when starting a subagent or handing work to another agent.
user-invocable: false
---

# Right-size agents

Pick each agent's model and thinking from its job, for the best accuracy at the speed the job needs.

## Interdependence and depth

Interdependence is how many facts, sources or constraints of a job depend on each other, so that the agent must cross-check them at once:

- None: each item can be checked on its own, such as three fields of one file.
- Two-way: each check compares two things, such as code against its spec.
- Many-way: a check depends on three or more things, or on how other results relate, such as an endpoint across its docs, schema and handler.

Depth is how hard the reasoning about each item is: shallow to look up, match or compare, deep to reason through cases, causes or edge conditions.

| Interdependence | Shallow | Deep |
|---|---|---|
| None | Haiku low | Haiku high or extra high |
| Two-way | Sonnet low or medium | Sonnet high or extra high |
| Many-way | Opus low | Opus medium or high |

Opus low suits work that is wide but shallow, such as orchestrating agents, leading a long session, triaging review findings, checking a change stays consistent across files, or a quick call that weighs several constraints.

More thinking moves a pick right, and never makes up for interdependence. When a result misses how things relate, move down a row.

## Then adjust

- Large volume, a whole repository or more, or open-ended logs, notes or web results: split it into pieces with no interdependence, for Haiku. Keep Opus off it, except code review.
- Validation, such as checking a change, a claim or a config: the Deep column, since a missed error costs more than the thinking.
- Writing new code: Opus medium. Editing existing code: Sonnet high, or extra high when accuracy matters over speed.
- Code review: Opus medium. Reviewing a draft message: Sonnet high.
- Planning and architecture: Opus high, or Fable low for the hardest or riskiest designs.
- Verifying a high-risk plan, or a fix during a crisis such as an outage: Fable low or medium.
- Deciding in the user's place, when they are not to be asked: Opus high, or Fable low to high as complexity, blast radius and risk to data or money grow.
- Insight or creative work across many fields, such as the cause of a hard problem: Fable medium.

Start each agent on the model its job calls for, cheaper or stronger than yours, and lead them as [[skill:orchestrate]] says.

## Step up

When a result fails, is incomplete, loops or cannot decide, read `references/step-up.md`.

## Never max

Never pick max thinking, the level above extra high, unless the user asks for it by name. It costs many times as much for about a point of accuracy, and can stall for hours. Use a stronger model instead.

## Harnesses

Set each agent's model and thinking as [[skill:harnesses]] says.
