# Research for benchmarking

The reasoning behind `skills/benchmarking`, and where its ideas come from. No skill names this file, so agents do not load it.

## Sources

- pstack's `benchmark-checklist` skill, by poteto, at commit b5e70a6cd5086d029e369b7c46c1852b396912a5: https://github.com/cursor/plugins/blob/b5e70a6cd5086d029e369b7c46c1852b396912a5/pstack/skills/benchmark-checklist/SKILL.md
  - Vendored as `benchmark-checklist`, then renamed `benchmarking` and rewritten in the stack's words at the maintainer's request on 2026-12-11, so that a refetch cannot bring back the old name.
  - Dropped its section on pstack's Perf issue and Hillclimb playbooks, which this stack does not have, and added the macOS core count.
  - `skills/benchmarking/LICENSE` keeps pstack's MIT license, and the skill names its source in a comment.

## Size exception rejected (2026-12-11)

- The body of `skills/benchmarking/SKILL.md` is 1,710 characters, under the 2,800 limit, so it needs no size exception and none is granted. Its questions stay in `references/questions.md`.
- A whole-body exception would fail on its own terms. With the questions inlined the body would be about 4,370 characters, and not every use needs all of it. There are two uses, both named in `SKILL.md`:
  - A, a full vetting (a pull request's before and after, a regression, a choice between options), reads all seven questions.
  - B, a rough figure from one run, answers only questions 4 and 7 (`SKILL.md:16`).
  Questions 1, 2, 3, 5 and 6, about 2,090 characters, are needed only by A.
- The skill is loaded only through the `engineering-rules-of-thumb` index (`skills/engineering-rules-of-thumb/SKILL.md:17`), so the two uses above are the whole picture.
- Possible later change, not made here: move questions 4 and 7, about 550 characters, into `SKILL.md`. The body would then be about 2,260 characters. It is a package, not a one-line move: `SKILL.md:23` (read `references/questions.md`) would need a condition, `:14` and `:16` would need rewording, the numbering would change, and `references/questions.md` would be trimmed to match. Make it as one change, then run `bash scripts/check-skill-size.sh .`.
