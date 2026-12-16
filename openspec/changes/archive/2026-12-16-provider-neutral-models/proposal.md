# Map right-size-agents' picks to other providers by position

## Why

`right-size-agents` picks every model by an Anthropic name: Haiku, Sonnet, Opus and Fable, in its exceptions, score ladder and escalation rules. The plugin also installs into Codex and Antigravity, where those names mean nothing, so an agent there guesses a mapping or ignores the skill. Issue #48 asks for picks that work with every provider.

## What changes

- `right-size-agents` keeps its picks in Anthropic's names, which its tests already grade, and gains a short list of each provider's model families, fastest first:
  - Anthropic: Haiku, Sonnet, Opus, Fable.
  - OpenAI: Luna, Terra, Sol, Astra.
  - Google: only Hydrogen and Neon. Hydrogen for Haiku, and for Sonnet at medium thinking or less; Neon for the rest. Never Argon, Carbon or an older Google model.
- On another provider, the agent takes the newest model of the family in the same place, at the thinking it picked.
- Some of the skill's wording gets shorter, so that it stays within 2,800 characters. No rule is dropped.
- The harness files of Claude Code, Codex, Amp and Antigravity say which value sets extra high thinking, `xhigh`. Codex's also names the values above it, and Antigravity's says that its model IDs end in their thinking level.

## Impact

- New capability `agent-sizing`. See the delta.
- In Claude Code and Amp, every pick lands on the same model as before.
- A new model family or provider needs its line in the list updated.
- `audit-skill-size-exceptions` keeps its Anthropic names, which the list maps for other providers.
- Left as they are, because they name a Claude-only tool or state a fact: skill tests running on Haiku, `claude -p --model haiku` in the canary check, and the models of Amp's built-in agents.
