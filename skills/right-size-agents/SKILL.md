---
name: right-size-agents
description: Use when starting a subagent or handing work to another agent.
user-invocable: false
---

# Right-size agents

Pick each agent's model and thinking from its job. Aim for the most value from the subscription and a pleasant experience: accept a little waste to avoid trouble with models, and do not ration for weekly usage limits.

## By job

| Job | Model and thinking |
|---|---|
| Orchestrating other threads, or leading a long session | Opus, medium |
| Architecture | Opus high, or Fable low for the hardest designs |
| Most coding | Opus low, or Sonnet high |
| Validation, such as checking a change or a claim | Haiku extra high when simple, Sonnet medium, or Opus low when complex |
| Reviewing a draft message | Sonnet high |
| Deciding in the user's place, when they are not to be asked | Opus high, or Fable low, medium or high as the decision gets more critical |
| Large-volume research that needs little judgment | Haiku, the lowest thinking |
| Anything else | Sonnet, medium |

- Opus suits small to medium volume, and complex work that needs judgment across a long session.
- Large volume: a whole repository or more, or open-ended logs, notes or web results.
- A decision gets more critical as its complexity, blast radius and risk grow, such as a risk to data, money or sensitive data.

## Step up

Step up one level when a result:

- fails a check;
- is incomplete or stopped early;
- repeats a step with no progress;
- says it cannot decide.

Raise thinking first. From the highest thinking, move to the next model: Haiku, Sonnet, Opus, Fable.

## Harnesses

Set each agent's model and thinking as `agent-stack:harnesses` says.
