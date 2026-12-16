## MODIFIED Requirements

### Requirement: One log per layer

Every run of either kind SHALL add one line per case to the layer's committed `evals.jsonl`, at its root, with the date, kind, skill, case, model, effort, passes, runs, cost and a hash of the skill's folder and the test file. The date MUST be the UTC time of the run, such as `2026-12-13T04:22:31Z`. Readers MUST accept older lines that hold only the day. A change test's case is its timestamp. Each run MUST leave the lines sorted by skill, then by date.

#### Scenario: Two checkouts run tests

- GIVEN two branches that each ran tests of different skills
- WHEN one merges the other, even with merge drivers ignored, as GitHub does
- THEN Git keeps both sets of lines without a conflict

#### Scenario: Two runs on one day

- GIVEN two lines for the same case on the same day, at different times
- WHEN `scripts/skill-test.sh check` or `matrix` picks the latest
- THEN it picks the later time, and a date-only line counts as earlier than any time of its day

#### Scenario: Lines keep their bytes

- GIVEN a log with lines in any order
- WHEN a run sorts it
- THEN every line it held is still there, byte for byte, and only the order changed
