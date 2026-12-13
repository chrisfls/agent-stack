# skill-tests Specification

## Purpose

How a change to a skill is tested, and where the results go, so that a reviewer can see whether the skill still fires and still works.

## Requirements

### Requirement: Trigger and skip cases

Every skill in `skills/` SHALL have a trigger case, a request it should fire on, and a skip case, a request where it would most likely fire by mistake, in `evals/<skill>/`.

#### Scenario: Trigger cases run

- WHEN `scripts/skill-test.sh triggers` runs
- THEN a trigger case passes when the skill fires in at least 2 of 3 runs
- AND a skip case passes when it fires in at most 1 of 3

### Requirement: Change cases

A pull request that changes a skill's behavior SHALL add a change case and record its runs in the case's `history.jsonl`, unless its commit carries a `Skill-test: exempt` trailer.

#### Scenario: A skill change without a test

- GIVEN a commit that changes a skill in `skills/` with no recorded run and no exemption
- WHEN `scripts/check-skill-tests.sh` runs
- THEN it fails

### Requirement: Results go in a comment

Skill-test results SHALL be posted as a pull request comment by `scripts/skill-test.sh comment`, and a CI check SHALL read that comment. They are never part of the pull request body.

#### Scenario: Results are posted

- WHEN `scripts/skill-test.sh comment <PR>` runs on a pushed head
- THEN the pull request has one skill-test comment with a table of the cases it changed
