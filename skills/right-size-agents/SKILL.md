---
name: right-size-agents
description: Use when starting a subagent or handing work to another agent.
---

# Right-size agents

Pick each subagent's model and thinking for the job. When unsure, use Sonnet.

- Sonnet: the general subagent, and the default for most jobs.
- Haiku: research only, when the work is high volume or unbounded and needs little thinking. Start at the lowest thinking.
- Opus: small volume, or work that needs more certainty.
- Fable: low volume with the highest stakes, or when creativity is essential. Start at low thinking, and raise it only while the volume of work stays low.
- When a result comes back thin, stops early or fails a check, rerun it with more thinking, then with a larger model.
- Set the model and thinking on each call where the harness allows it.
  - Claude Code: the Agent tool's `model` and `effort`.
  - T3 Code: the model and options in `delegate_task`'s target.
  - Amp runs Task subagents on the thread's model.
