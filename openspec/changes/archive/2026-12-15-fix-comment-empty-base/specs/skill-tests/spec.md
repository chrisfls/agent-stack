## ADDED Requirements

### Requirement: The comment works when the base has no results

`scripts/skill-test.sh comment <PR>` SHALL treat every line of the head's `evals.jsonl` as added when the pull request's merge base has no `evals.jsonl` or an empty one. It MUST NOT stop with "adds no line" in that case.

#### Scenario: The base has no results file

- GIVEN a pull request whose base branch has no `evals.jsonl`
- AND whose head has two lines in it
- WHEN `scripts/skill-test.sh comment <PR>` builds the comment
- THEN both lines count as added by the branch

#### Scenario: The branch adds nothing

- GIVEN a pull request whose base and head have the same `evals.jsonl`
- WHEN `scripts/skill-test.sh comment <PR>` builds the comment
- THEN no line counts as added, and the script says so
