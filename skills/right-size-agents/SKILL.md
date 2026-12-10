---
name: right-size-agents
description: Use when starting a subagent or handing work to another agent.
---

# Right-size agents

Pick each subagent's model and thinking from the volume and the stakes of its job. When unsure, use Sonnet at medium thinking.

## Volume

- Small: a few files or pages you can name.
- Large: a whole repository or more, or open-ended logs, notes or web results.
- Medium: anything between.

## Models

| Model | Use | Start at |
|---|---|---|
| Haiku | Large-volume research that needs little judgment | the lowest thinking |
| Sonnet | Anything else | medium |
| Opus | Small volume, or work that needs certainty | medium |
| Fable | Small volume with the highest stakes, or creative work | low |

## Step up

Step up one level when a result:

- fails a check;
- is incomplete or stopped early;
- repeats a step with no progress;
- says it cannot decide.

Raise thinking first. From the highest thinking, move to the next model: Haiku, Sonnet, Opus, Fable.

## Harnesses

- Claude Code: the Agent tool's `model` and `effort`.
- T3 Code: the model and its options in `delegate_task`'s target.
- Amp: Task runs on the thread's model and thinking. Where Amp's official plugins are installed, use their tools instead:
  - `finder` searches the workspace, and `librarian` reads other repositories. Set both to Haiku at the lowest thinking.
  - `oracle` reviews code and advises on hard decisions. Set it to Opus at medium thinking.
  - Install each with `amp plugins add @amp/<name>`, without `--auto-update`, and set `MODEL` and `REASONING_EFFORT` at the top of its file. `amp plugins show-agent-options --json` lists the values.
