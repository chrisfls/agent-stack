---
name: right-size-agents
description: Use when starting a subagent or handing work to another agent.
user-invocable: false
---

# Right-size agents

Pick each agent's model and thinking from its job, for the best accuracy at the speed the job needs. Each model has its strength:

- Haiku: speed, for high volume that needs little judgment.
- Sonnet: precision, for coding and other exact work.
- Opus: attention and creativity, for planning, work the user must be able to trust, and insight.
- Fable: the widest knowledge, for the deepest insight and creativity.

## By job

- Large-volume research or reading that needs little judgment: Haiku, the lowest thinking
- Coding: Sonnet high
- Reviewing a draft message: Sonnet high
- Orchestrating other threads, or leading a long session: Opus low or medium. An orchestrator starts each agent it needs on the model that agent's job calls for, cheaper or stronger than its own, and leads them as [[skill:orchestrate]] says.
- Validation, such as checking a change or a claim: Opus low, or Haiku extra high for many simple, mechanical checks
- Planning and architecture: Opus high, or Fable low for the hardest designs
- Deciding in the user's place, when they are not to be asked: Opus high, or Fable low, medium or high as the decision gets more critical
- Insight or creative work that draws on many fields, such as a new approach or the cause of a hard problem: Fable medium
- Anything else: Sonnet medium

- Large volume: a whole repository or more, or open-ended logs, notes or web results.
- A decision gets more critical as its complexity, blast radius and risk grow, such as a risk to data, money or sensitive data.

## Step up

Step up one level when a result:

- fails a check;
- is incomplete or stopped early;
- repeats a step with no progress;
- says it cannot decide.

Raise thinking first. From extra high thinking, move to the next model: Haiku, Sonnet, Opus, Fable.

## Never max

Never pick max thinking, the level above extra high, unless the user asks for it by name. It costs many times as much for about one point of accuracy, and can stall for hours on work that high finishes in minutes. Move to a stronger model instead.

## Harnesses

Set each agent's model and thinking as [[skill:harnesses]] says.
