# Research for benchmarking

The reasoning behind `skills/engineering-rules-of-thumb/benchmarking`, and where its ideas come from. No skill names this file, so agents do not load it.

## Sources

- pstack's `benchmark-checklist` skill, by poteto, at commit b5e70a6cd5086d029e369b7c46c1852b396912a5: https://github.com/cursor/plugins/blob/b5e70a6cd5086d029e369b7c46c1852b396912a5/pstack/skills/benchmark-checklist/SKILL.md
  - Vendored as `benchmark-checklist`, then renamed `benchmarking` and rewritten in the stack's words at the maintainer's request on 2026-12-11, so that a refetch cannot bring back the old name.
  - Dropped its section on pstack's Perf issue and Hillclimb playbooks, which this stack does not have, and added the macOS core count.
  - `skills/engineering-rules-of-thumb/benchmarking/LICENSE` keeps pstack's MIT license, and the skill names its source in a comment.

## Size exception rejected (2026-12-11)

- The body of `skills/engineering-rules-of-thumb/benchmarking/SKILL.md` is 1,710 characters, under the 2,800 limit, so it needs no size exception and none is granted. Its questions were in `references/questions.md` until the move below.
- A whole-body exception would fail on its own terms. With the questions inlined the body would be about 4,370 characters, and not every use needs all of it. There are two uses, both named in `SKILL.md`:
  - A, a full vetting (a pull request's before and after, a regression, a choice between options), reads all seven questions.
  - B, a rough figure from one run, answers only questions 4 and 7 (`SKILL.md:16`).
  Questions 1, 2, 3, 5 and 6, about 2,090 characters, are needed only by A.
- The skill is loaded only through the `engineering-rules-of-thumb` index (`skills/engineering-rules-of-thumb/SKILL.md:17`), so the two uses above are the whole picture.
- Moved on 2026-12-11: questions 4 and 7 are now the two checks under "Every number" in `SKILL.md`, and `references/questions.md` holds the other five, renumbered 1 to 5. A rough figure no longer reads the reference file, and a full vetting reads the same text as before.
