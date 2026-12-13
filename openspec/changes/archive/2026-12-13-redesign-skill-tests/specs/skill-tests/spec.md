## ADDED Requirements

### Requirement: Change tests

A change to a skill's behavior SHALL add a change test, one file `evals/changes/<YYYYMMDDTHHMMZ>-<slug>.md` named with the UTC time it was written. The file MUST name the skill, the OpenSpec change it belongs to, and whether the change is a feature or a fix. It holds a `## prompt` section, a native `claude plugin eval` prompt with its optional frontmatter, and one `## grader: <name>` section per native grader. The change's `tasks.md` SHALL list the test.

#### Scenario: An agent changes a skill

- GIVEN an OpenSpec change that alters what a skill makes the agent do
- WHEN the agent writes its test
- THEN it adds `evals/changes/<timestamp>-<slug>.md` with `skill`, `change` and `kind` in its frontmatter
- AND the change's `tasks.md` lists that file

### Requirement: Change test pass rule

A change test SHALL run on Haiku at low effort, 6 times, and pass when at least 4 runs pass every grader. A change test of a fix MUST also run against the skill as it is at the merge base with the default branch, and the head MUST pass more runs than the base.

#### Scenario: A feature passes

- GIVEN a change test of a feature
- WHEN `scripts/skill-test.sh run` runs it
- THEN it runs 6 times on Haiku at low effort
- AND it passes when 4 or more runs pass

#### Scenario: A fix that does not beat the base

- GIVEN a change test of a fix that passes 5 runs on the head and 5 on the base
- WHEN `scripts/skill-test.sh check` reads the log
- THEN the skill fails the check

### Requirement: Change tests are records

A change test SHALL NOT run again after it lands on the default branch, and SHALL NOT be deleted. When it checks something that should stay true for good, the agent MAY copy it into the skill's persistent file as a behavior case.

#### Scenario: An old change test

- GIVEN a change test that is on the default branch
- WHEN an agent asks `scripts/skill-test.sh run` to run it
- THEN the script refuses
- AND the test does not count for a later change to the same skill

### Requirement: A changed skill needs a passing change test

`scripts/skill-test.sh check`, run by `scripts/check-sync.sh`, MUST fail for each skill in `skills/` or `.agents/skills/` whose content changed in the range, unless a change test of that skill that has not landed has a passing line in `evals/log.jsonl` at the skill's current content hash. Every commit in the range that touches the skill MAY instead carry the trailer `Skill-test: skip (<reason>)`.

#### Scenario: A skill change without a test

- GIVEN an unpushed commit that changes a skill, with no trailer and no passing change test at the current hash
- WHEN `scripts/check-sync.sh` runs
- THEN it reports the skill and fails

#### Scenario: The skill changes after its test passed

- GIVEN a change test that passed, then a commit that edits the skill again
- WHEN `scripts/skill-test.sh check` runs
- THEN the old log line no longer matches the hash, and the check fails until the test passes again

#### Scenario: A rename

- GIVEN a commit that only renames a skill and carries `Skill-test: skip (rename)`
- WHEN `scripts/skill-test.sh check` runs
- THEN the skill passes

### Requirement: Persistent behavior tests

Each tested skill SHALL have one file `evals/<skill>.md` with `## trigger`, `## skip` and `## behavior: <slug>` sections, a behavior section followed by `### grader: <name>` subsections. Its cases MUST NOT be deleted while the skill exists. `scripts/skill-test.sh run` SHALL run them on any model and effort, given with `--model` and `--effort`, 3 times each, and a case passes at 2. A failing persistent case MUST NOT block a commit.

#### Scenario: A run on a new model

- WHEN `scripts/skill-test.sh run --model <model> --effort <effort>` runs
- THEN each persistent case runs 3 times on that model
- AND a trigger or behavior case passes when 2 runs pass, and a skip case when the skill stays unloaded in 2 runs
- AND the results go to the log, and no check reads them

### Requirement: One log per layer

Every run of either kind SHALL append one line per case to the layer's committed `evals/log.jsonl`, with the date, kind, skill, case, model, effort, passes, runs, cost and a hash of the skill's folder and the test file. `.gitattributes` MUST give the log `merge=union`.

#### Scenario: Two checkouts run tests

- GIVEN two checkouts that each appended lines to `evals/log.jsonl`
- WHEN one merges the other's commits
- THEN Git keeps both sets of lines without a conflict

### Requirement: Skill and model matrix

`scripts/skill-test.sh matrix` SHALL print a table from the logs, one row per skill and one column per model and effort, from the latest persistent result of each case. A result whose hash is no longer current MUST be marked old.

#### Scenario: Comparing models

- GIVEN persistent runs on two models in the log
- WHEN `scripts/skill-test.sh matrix` runs
- THEN each skill's row shows, for each model, the cases that passed, the date, and the failing cases by name

### Requirement: No skill-test results in pull requests

Pull requests SHALL carry no skill-test results, neither in the body nor in a comment, and no CI check SHALL read skill-test results.

#### Scenario: A pull request changes a skill

- WHEN its author opens the pull request
- THEN its body follows the template with no test results, and no workflow looks for them

## MODIFIED Requirements

### Requirement: Trigger and skip cases

Every skill in `skills/` and `.agents/skills/` SHALL have a trigger case, a request it should fire on, and a skip case, a request where it would most likely fire by mistake, in `evals/<skill>.md`. `scripts/skill-test.sh check` MUST fail for a changed skill whose file lacks either, unless only the user can invoke the skill and no index lists it.

#### Scenario: Trigger cases run

- WHEN `scripts/skill-test.sh run --kind trigger` or `--kind skip` runs
- THEN a trigger case passes when the skill fires in at least 2 of 3 runs
- AND a skip case passes when it fires in at most 1 of 3

#### Scenario: A changed skill without a skip case

- GIVEN a commit that changes a skill whose `evals/<skill>.md` has a trigger case and no skip case
- WHEN `scripts/skill-test.sh check` runs
- THEN it fails

## REMOVED Requirements

### Requirement: Change cases

**Reason**: Replaced by "Change tests" and "A changed skill needs a passing change test". Results live in one log per layer with a content hash, in place of a `history.jsonl` per case folder, and the trailer becomes `Skill-test: skip (<reason>)`.

**Migration**: Each change-case folder becomes `evals/changes/<timestamp>-<slug>.md`, its timestamp cut to the minute, and its history lines move to `evals/log.jsonl` with no hash.

### Requirement: Results go in a comment

**Reason**: Pull requests no longer carry skill-test results. `scripts/check-sync.sh` enforces the rule from the committed log, which also covers commits pushed straight to `master`.

**Migration**: `scripts/skill-test.sh comment`, `scripts/check-skill-tests.sh` and `.github/workflows/skill-tests.yml` are deleted. Existing comments on old pull requests stay as they are.
