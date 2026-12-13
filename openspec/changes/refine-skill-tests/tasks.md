# Tasks

The tests of this change: `evals/skill-tests/20261213T0526Z.md`, and `evals/propose-changes/20261213T0530Z.md` for `change: none`.

## 1. Script

- [x] 1.1 Give a change test `expect: skip`, which flips the generated `loaded` grader, in `run`, `check` and the fix-must-beat-base rule
- [x] 1.2 Write the date of each result line as a full UTC time, take date-only lines as they are, and order by time where the latest run wins
- [x] 1.3 Move the log to `evals.jsonl` with `git mv`, give it `merge=union`, and flag a leftover `evals/log.jsonl`
- [x] 1.4 Read change tests from `evals/<skill>/<timestamp>.md`, and flag a leftover `evals/changes/`
- [x] 1.5 Parse the new format: one frontmatter, `# title`, prompt, `## Passes when` with `says:`, `trace:`, `reads:`, `uses:` and `judge:`, and default tools and turns
- [x] 1.6 Accept `change: none`, and check that any other value names a folder of `openspec/changes/`, active or archived

## 2. Tests

- [x] 2.1 Convert every change test and behavior case to the new format
- [x] 2.2 Run each converted test once on Haiku at low effort
- [x] 2.3 Write and run this change's tests

## 3. Skills

- [x] 3.1 Rewrite the `skill-tests` skill for the new layout and format
- [x] 3.2 Say in `propose-changes` that a change with no requirement change gives its tests `change: none`
