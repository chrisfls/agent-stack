# Design

## Positions, not tiers

A first version of this change renamed every pick to a tier, Small, Mid, Large or Frontier, and mapped the tiers to models in each harness file. The maintainer chose a shorter form: keep the Anthropic names, and list each provider's model families in the same order, so that the agent takes the family in the same place. The list costs a few lines in one skill. Mappings in every harness file cost more, and tier names alone said nothing about which model fits. In that version's tests, agents in Codex that lost a tier also fell back to the ladder's own pick.

The list names families, not model IDs, so that it holds across releases. The agent takes the newest model of the family, such as `gpt-6.2-sol` for Sol in Codex's model list today.

## Google

The maintainer rates Neon the only strong Google model, and Hydrogen a cheap one. So Haiku's place takes Hydrogen, Opus's and Fable's take Neon, and Sonnet's splits by thinking: Hydrogen at medium or less, the routine end of the ladder, and Neon at high or above, where judgment starts. Argon, Carbon and older Google models are never picked.

## Harness files

They say how to set model and thinking, as before, and no longer map models. Each names the value for extra high thinking where it was checked: the Agent tool's `effort` in Claude Code, Codex's model list, which also offers `max`, `ultra` and, on its most capable model, `persistent`, `amp plugins show-agent-options --json` in Amp, and the model IDs that `agy models` lists in Antigravity.

Right-size-agents tells the agent to read the harnesses skill for the exact values to pass, after the list. In tests, an agent told only to set both as its harness's file says, at the top of the skill, skipped the file in most runs and guessed the values.

## Tests

Change tests check the mapping by position. In Codex, an Opus low job runs on Sol. On Google's models, a Sonnet high general helper and an Opus low job run on Neon, and a Sonnet medium job on Hydrogen, never on Argon, Carbon or an older Gemini model. A test in `evals/harnesses/` checks that Codex gets `xhigh` for extra high thinking. The first version's tier tests are gone, and their runs stay in `evals.jsonl`.
