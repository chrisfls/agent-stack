## RENAMED Requirements

- FROM: `### Requirement: Skill-test runs in one pull request comment`
- TO: `### Requirement: Skill-test runs in pull request comments`

## MODIFIED Requirements

### Requirement: Skill-test runs in pull request comments

A pull request body SHALL carry no skill-test results. The author SHALL post the runs that the branch adds to `evals.jsonl` as a pull request comment that MUST start with `<!-- skill-test -->`, and after a rerun SHALL post a new one, never edit an earlier one. `scripts/skill-test.sh comment <PR>` SHALL build it from the pull request's base and head and post it, and with `--print` only print it. No CI check SHALL read skill-test results.

#### Scenario: A pull request changes a skill

- GIVEN a branch whose change test ran and whose `evals.jsonl` lines are committed and pushed
- WHEN its author opens the pull request
- THEN its body follows the template with no test results
- AND the author runs `scripts/skill-test.sh comment <PR>`, which posts a comment that starts with `<!-- skill-test -->` and lists the runs the branch adds, by case

#### Scenario: What the comment shows

- GIVEN a branch whose `evals.jsonl` lines hold change tests and persistent runs
- WHEN `scripts/skill-test.sh comment <PR>` builds the comment
- THEN it counts only the latest run of each case, and shows no detail of single runs
- AND its headline is `## 🧪 Skill tests: ✅ pass`, or `## 🧪 Skill tests: ❌ fail` when any row is ❌
- AND its table has the columns status, skill, case, kind, result, needed and before, where needed is 2/3 of the runs, rounded up
- AND it has a row for each change test, whose case is its `# title` and whose kind is `fix` when the branch has a run of it at the base and `feature` otherwise, with that base run as before for a fix
- AND it has a row for each persistent case new to the branch, and for each persistent case that is not ✅, with before the latest run of the same case, model and effort on the default branch at the merge base
- AND a row is ✅ when it passes, ⚠️ when it passes but fails more than one run beyond what before's rate predicts, that is when (runs − passes) − (before's runs − before's passes) × runs / before's runs > 1, so that 2/3 and 4/5 against 3/3 are ✅, ❌ when it falls under needed or is a fix that does not beat its base, and ➖ when it is a persistent case that fails on the default branch too
- AND a last line gives the model, effort and day, the count of the other persistent cases, which passed as on the default branch, and what ➖ means when a row has it

#### Scenario: The author reruns a test

- GIVEN a pull request that already has a `<!-- skill-test -->` comment
- WHEN the author pushes new `evals.jsonl` lines and runs `scripts/skill-test.sh comment <PR>` again
- THEN the script posts a new comment, and the earlier one stays as it was
- AND for each case the new comment shows only the runs of its latest version

#### Scenario: Checking the comment before posting it

- WHEN the author runs `scripts/skill-test.sh comment <PR> --print`
- THEN the script prints the comment and posts nothing

#### Scenario: CI runs on the pull request

- GIVEN a pull request with or without a `<!-- skill-test -->` comment
- WHEN its checks run
- THEN no check reads the comment or `evals.jsonl`
