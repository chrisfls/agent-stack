# Research for blast-radius

The reasoning behind `skills/blast-radius`, and where its ideas come from. No skill names this file, so agents do not load it.

## Sources

- pstack's `blast-radius` skill, by poteto, at commit b5e70a6cd5086d029e369b7c46c1852b396912a5: https://github.com/cursor/plugins/blob/b5e70a6cd5086d029e369b7c46c1852b396912a5/pstack/skills/blast-radius/SKILL.md
  - Vendored unchanged at first, then rewritten in the stack's words on 2026-12-11, to drop its last step, which runs the question as an `arena` across several models. This plugin has no `arena` skill, and the index had to tell agents to skip that step.
  - The rewrite also names the framework lifecycle in general terms, and writes the report through `know-your-audience` instead of `unslop`.
  - `skills/blast-radius/LICENSE` keeps pstack's MIT license, and the skill names its source in a comment.
