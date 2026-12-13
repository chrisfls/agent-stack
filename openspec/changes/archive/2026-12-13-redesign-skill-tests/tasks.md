# Tasks

The test of this change: `evals/changes/20261213T0422Z-test-a-fix.md`.

## 0. Before implementation

- [x] 0.1 The maintainer decides the open decisions in `design.md`
- [x] 0.2 Settle pull request #20 as decided

## 1. Script

- [x] 1.1 Rewrite `scripts/skill-test.sh` with `run`, `check` and `matrix`, as `design.md` says, under the `writing-scripts` rules
- [x] 1.2 Split test files at their headings into native case folders, and add the generated `loaded` grader
- [x] 1.3 Compute the content hash from Git blob ids, the same from the working tree or a commit
- [x] 1.4 Append to `evals/log.jsonl`, and add `evals/log.jsonl merge=union` to `.gitattributes`
- [x] 1.5 For a change test of `kind: fix`, run it against the skill at the merge base with the default branch too
- [x] 1.6 Make `check` verify the file rules and the changed-skill rule, including the `Skill-test: skip (<reason>)` trailer and the landed rule
- [x] 1.7 Have `scripts/check-sync.sh` call `skill-test.sh check` in place of `check-skill-tests.sh`
- [x] 1.8 Delete `scripts/check-skill-tests.sh`, `scripts/skill-test-rules.sh` and `.github/workflows/skill-tests.yml`

## 2. Skills and template

- [x] 2.1 Rewrite `.agents/skills/skill-tests/SKILL.md` for the two kinds of test, the three commands, the pass rules and the cadence, and delete its `references/`
- [x] 2.2 In `.agents/skills/propose-changes/SKILL.md`, replace the line "Skill-test results go in the comment from `scripts/skill-test.sh comment`, never in the body" with one that says pull requests carry no skill-test results, and that `tasks.md` lists the change's tests
- [x] 2.3 Remove the skill-test line from the comment at the top of `.github/pull_request_template.md`
- [x] 2.4 Update the mentions of `skill-test.sh` in `.agents/skills/writing-scripts/SKILL.md` and `.agents/skills/harness-parity/SKILL.md` if they no longer read correctly
- [x] 2.5 Once `adopt-openspec` is archived, change its requirement "Skill-test results stay out of the body" in the `change-proposals` spec, which still names the comment

## 3. Migration of today's cases

- [x] 3.1 Write the one-off migration script, and delete it in the same commit
- [x] 3.2 Convert each `trigger/` and `skip/` folder into the sections of `evals/<skill>.md`
- [x] 3.3 Convert each timestamped change-case folder into `evals/changes/<timestamp>-<slug>.md`, keeping its timestamp cut to the minute: `babysit`, `harnesses`, `propose-changes`, `writing-scripts` (2) and `writing-skills` (2)
- [x] 3.4 Drop the graders that only check a load, and list them in the commit message
- [x] 3.5 Convert each `history.jsonl` line into a `log.jsonl` line with `hash: null`
- [x] 3.6 Run the round trip and compare the case folders with the old ones
- [x] 3.7 For each converted change test, decide whether it checks something that should stay true for good, and copy those into the skill's persistent file
- [x] 3.8 Delete the old case folders

## 4. First full run

- [x] 4.1 Run every persistent case of this plugin on Haiku at low effort with `--keep-temp`
- [x] 4.2 Read one trace of a listed skill and one of a hidden skill, and confirm the `loaded` pattern sees a Skill call and a Read
- [x] 4.3 Commit the log, and check that `skill-test.sh matrix` shows the Haiku column

## 5. Checks

- [x] 5.1 `OPENSPEC_TELEMETRY=0 npx -y @fission-ai/openspec@2.3.0 validate --all --strict`
- [x] 5.2 `claude plugin validate .`
- [x] 5.3 `scripts/check-sync.sh --fetch .`

## 6. After merge

- [x] 6.1 Archive this change on `master`, and update the `skill-tests` purpose, which still speaks of a reviewer
- [x] 6.2 Each add-on tracks this in its own repository. In any add-on that vendors this plugin, propose a change named `redesign-skill-tests` that links this change and its pull request. It moves the submodule pointer, migrates the add-on's own cases with the same script, runs its first full Haiku run, and updates the skill-test step of its commit skill. Its pointer moves together with its migrated cases, because `check-sync.sh` runs the new check as soon as the pointer moves.
