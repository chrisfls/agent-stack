---
name: right-size-agents
description: Use when starting a subagent or handing work to another agent.
user-invocable: false
---

# Right-size agents

Pick each agent's model and thinking from its job, for the best accuracy at the speed the job needs. Each model has its strength:

- Haiku: speed, for high volume, and deep checks of a few facts.
- Sonnet: precision, for edits and other exact work.
- Opus: attention and creativity, for new code, planning, review, insight and work the user must trust.
- Fable: the widest knowledge, for the deepest insight and creativity, high-risk plans and crises.

## Juggling

<!-- provisional name -->
Juggling is how many facts, sources or constraints an agent must hold at once and check against each other, apart from how hard each is and how much it reads. More thinking does not make up for weak juggling.

- Low, such as checking a few properties of one thing: Haiku at high or extra high thinking.
- Moderate, such as comparing two sources: Sonnet, never Haiku. For a lot of it, split it into low-juggling pieces, or use Opus.
- High, such as cross-checking three or more sources, files or claims: Opus or Fable.

## By job

- Large-volume research or reading needing little judgment: Haiku, the lowest thinking
  - Large volume: a whole repository or more, or open-ended logs, notes or web results.
- Editing existing code: Sonnet high, or extra high when accuracy matters over speed
- Writing new code: Opus medium
- Code review: Opus medium
- Reviewing a draft message: Sonnet high
- Orchestrating threads, or leading a long session: Opus low or medium. Start each agent on the model its job calls for, cheaper or stronger than yours, and lead them as [[skill:orchestrate]] says.
- Validation, such as checking a change or a claim: Haiku high or extra high when each check juggles little, or else Opus low
- Planning and architecture: Opus high, or Fable low for the hardest or riskiest designs
- Verifying a high-risk plan, or a fix during a crisis such as an outage: Fable low or medium
- Deciding in the user's place, when they are not to be asked: Opus high, or Fable low, medium or high as the decision gets more critical
  - A decision gets more critical as its complexity, blast radius and risk grow, such as a risk to data or money.
- Insight or creative work across many fields, such as the cause of a hard problem: Fable medium
- Anything else: Sonnet medium

Keep Opus off high volume, except code review. For low juggling, Haiku extra high beats Sonnet low.

## Step up

When a result fails, is incomplete, loops or cannot decide, read `references/step-up.md`.

## Never max

Never pick max thinking, the level above extra high, unless the user asks for it by name. It costs many times as much for about a point of accuracy, and can stall for hours. Use a stronger model instead.

## Harnesses

Set each agent's model and thinking as [[skill:harnesses]] says.
