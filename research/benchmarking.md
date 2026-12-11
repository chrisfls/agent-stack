# Research for benchmarking

The reasoning behind `skills/benchmarking`, and where its ideas come from. No skill names this file, so agents do not load it.

## Sources

- pstack's `benchmark-checklist` skill, by poteto, at commit b5e70a6cd5086d029e369b7c46c1852b396912a5: https://github.com/cursor/plugins/blob/b5e70a6cd5086d029e369b7c46c1852b396912a5/pstack/skills/benchmark-checklist/SKILL.md
  - Vendored as `benchmark-checklist`, then renamed `benchmarking` and rewritten in the stack's words at the maintainer's request on 2026-12-11, so that a refetch cannot bring back the old name.
  - Dropped its section on pstack's Perf issue and Hillclimb playbooks, which this stack does not have, and added the macOS core count.
  - `skills/benchmarking/LICENSE` keeps pstack's MIT license, and the skill names its source in a comment.
