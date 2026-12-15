## ADDED Requirements

### Requirement: A persistent miss gets one decision

A persistent trigger or skip case that fails on Haiku at low effort SHALL be rerun 5 times on that model and effort. When it still fails, it SHALL also run 5 times on a stronger model or at a higher effort. It SHALL then get one decision, fix the skill, change the test or accept the miss, recorded with its runs in the `design.md` of an OpenSpec change. A test MUST change only to remove a cause that is not the skill's, never only to make the skill load more often.

#### Scenario: A stronger model fixes the miss

- GIVEN a trigger case that passes 2 of 5 runs on Haiku at low effort and 5 of 5 on Sonnet at low effort
- WHEN the agent settles it
- THEN the decision records both rates
- AND the case is accepted, unless a small fix to the skill's description is clear

#### Scenario: Every model misses

- GIVEN a skip case that every model fails
- WHEN the agent reads the traces
- THEN the decision names what the models read and why
- AND the test changes only when its prompt is not on the skip side
