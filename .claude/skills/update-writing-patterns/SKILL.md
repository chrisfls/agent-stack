---
name: update-writing-patterns
description: Use when adding, changing or removing a pattern of skills/ai-writing-patterns, or when checking its sources for new patterns.
disable-model-invocation: true
---

# Update writing patterns

`skills/ai-writing-patterns` is a catalogue that this repository maintains, written in its own words from the sources in `research/ai-writing-patterns.md`.

- Add a pattern only after it shows up in real model output.
- Before adding a pattern, look for one that covers it, and widen that one instead.
- Give each pattern its own file, `references/patterns/<number>-<name>.md`, with its signs, its fix and when to keep it, so that agents load only the patterns they find.
- Give each pattern one line in the Patterns list of `skills/ai-writing-patterns/SKILL.md`, with its number, which its file name starts with. Make that line specific enough to spot the pattern without opening the file.
- Keep a pattern's number. A removed pattern leaves a gap, and a new one takes the next number.
- Remove a pattern when models stop producing it, or when its fixes keep damaging good text.
- Never paste text from a source. Rewrite each idea, with new examples.
- Take patterns from a source, not its rewriting style. Humanizing rewrites make text look and sound strange.
- `hard-unslop` corrects text with `unslop` and this catalogue, and `know-your-audience` says which text other people read gets it. Keep the patterns and their rules in `ai-writing-patterns`, the correcting steps in `hard-unslop`, and what each destination needs in `know-your-audience`.
- To find new patterns, read what changed in each source since the commit recorded in `research/ai-writing-patterns.md`. Then update that commit, or add the source with its commit.
