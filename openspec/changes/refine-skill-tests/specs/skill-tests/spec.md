## MODIFIED Requirements

### Requirement: Change tests

A change to a skill's behavior SHALL add a change test, one file `evals/<skill>/<YYYYMMDDTHHMMZ>.md` named with the UTC time it was written, with seconds when two tests of the skill fall in one minute. Its frontmatter MUST give `kind`, `feature` or `fix`, and `change`, the folder of the OpenSpec change or `none`. After it come a `# title`, the prompt and a `## Passes when` list of one-line graders. The change's `tasks.md` SHALL list the test.

#### Scenario: An agent changes a skill

- GIVEN an OpenSpec change that alters what a skill makes the agent do
- WHEN the agent writes its test
- THEN it adds `evals/<skill>/<timestamp>.md` with `kind` and `change` in its frontmatter, a title, the prompt and its graders
- AND the change's `tasks.md` lists that file

#### Scenario: Writing the graders

- GIVEN a change test
- WHEN the agent writes its `## Passes when` list
- THEN each line is `says: /regex/flags` on the last message, `trace: /regex/flags` on the session, `reads: <regex>` on the path of a Read, `uses: <Tool> [regex]` on a tool call, or `judge: <question>` for a model's yes
- AND `not` before `says:` or `trace:` passes when the regex does not match
- AND the test has at most one `judge:`
- AND it runs with at most 10 turns and only Read, Glob, Grep and Skill, unless its frontmatter sets `max_turns`, `tools` or `disallowed_tools`

#### Scenario: A change that narrows when a skill loads

- GIVEN a change test whose frontmatter says `expect: skip`
- WHEN `scripts/skill-test.sh run` runs it
- THEN a run passes the generated `loaded` grader only when the skill stays unloaded, as in a skip case

#### Scenario: A change that alters no requirement

- GIVEN a change with no OpenSpec folder, such as a fix to a skill's wording
- WHEN the agent writes its change test
- THEN the test says `change: none`
- AND `scripts/skill-test.sh check` fails for any other value that names no folder in `openspec/changes/` or its archive

### Requirement: A changed skill needs a passing change test

`scripts/skill-test.sh check`, run by `scripts/check-sync.sh`, MUST fail for each skill in `skills/` or `.agents/skills/` whose content changed in the range, unless a change test of that skill that has not landed has a passing line in `evals.jsonl` at the skill's current content hash. Every commit in the range that touches the skill MAY instead carry the trailer `Skill-test: skip (<reason>)`.

#### Scenario: A skill change without a test

- GIVEN an unpushed commit that changes a skill, with no trailer and no passing change test at the current hash
- WHEN `scripts/check-sync.sh` runs
- THEN it reports the skill and fails

#### Scenario: The skill changes after its test passed

- GIVEN a change test that passed, then a commit that edits the skill again
- WHEN `scripts/skill-test.sh check` runs
- THEN the old result line no longer matches the hash, and the check fails until the test passes again

#### Scenario: A rename

- GIVEN a commit that only renames a skill and carries `Skill-test: skip (rename)`
- WHEN `scripts/skill-test.sh check` runs
- THEN the skill passes

#### Scenario: A branch from before the move

- GIVEN a branch that still adds lines to `evals/log.jsonl` or a test in `evals/changes/`
- WHEN `scripts/skill-test.sh check` runs on it
- THEN it fails, names each old path and says where its content goes

### Requirement: Persistent behavior tests

Each tested skill SHALL have one file `evals/<skill>.md` with `## trigger`, `## skip` and `## behavior: <slug>` sections, a behavior section followed by `### Passes when` and the one-line graders of a change test. Its cases MUST NOT be deleted while the skill exists. `scripts/skill-test.sh run` SHALL run them on any model and effort, given with `--model` and `--effort`, 3 times each, and a case passes at 2. A failing persistent case MUST NOT block a commit.

#### Scenario: A run on a new model

- WHEN `scripts/skill-test.sh run --model <model> --effort <effort>` runs
- THEN each persistent case runs 3 times on that model
- AND a trigger or behavior case passes when 2 runs pass, and a skip case when the skill stays unloaded in 2 runs
- AND the results go to the log, and no check reads them

#### Scenario: Settings for every behavior case

- GIVEN `evals/<skill>.md` with a frontmatter at its top that sets `max_turns`, `tools` or `disallowed_tools`
- WHEN its behavior cases run
- THEN each runs with those settings

### Requirement: One log per layer

Every run of either kind SHALL append one line per case to the layer's committed `evals.jsonl`, at its root, with the date, kind, skill, case, model, effort, passes, runs, cost and a hash of the skill's folder and the test file. The date MUST be the UTC time of the run, such as `2026-12-13T04:22:31Z`. Every reader MUST accept the older lines that hold only the day, without rewriting them. A change test's case is its timestamp. `.gitattributes` MUST give the log `merge=union`.

#### Scenario: Two checkouts run tests

- GIVEN two checkouts that each appended lines to `evals.jsonl`
- WHEN one merges the other's commits
- THEN Git keeps both sets of lines without a conflict

#### Scenario: Two runs on one day

- GIVEN two lines for the same case on the same day, at different times
- WHEN `scripts/skill-test.sh check` or `matrix` picks the latest
- THEN it picks the later time, and a date-only line counts as earlier than any time of its day

### Requirement: Skill and model matrix

`scripts/skill-test.sh matrix` SHALL print a table from the logs, one row per skill and one column per model and effort, from the latest persistent result of each case by time. A result whose hash is no longer current MUST be marked old. `--at` MUST accept a day, which includes all of that day, or a UTC time.

#### Scenario: Comparing models

- GIVEN persistent runs on two models in the log
- WHEN `scripts/skill-test.sh matrix` runs
- THEN each skill's row shows, for each model, the cases that passed, the date, and the failing cases by name

#### Scenario: The matrix as it was

- WHEN `scripts/skill-test.sh matrix --at 2026-12-13` runs
- THEN it reads only lines up to the end of that day
