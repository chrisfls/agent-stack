## MODIFIED Requirements

### Requirement: Change tests are records

A change test SHALL NOT run again after it lands on the default branch, and SHALL NOT be deleted. Once a fix lands, the agent SHALL copy its change test into the skill's persistent file as a behavior case, so that each run on a new model replays the failure it fixed. When a feature's change test checks something that should stay true for good, the agent MAY copy it too.

#### Scenario: An old change test

- GIVEN a change test that is on the default branch
- WHEN an agent asks `scripts/skill-test.sh run` to run it
- THEN the script refuses
- AND the test does not count for a later change to the same skill

#### Scenario: A fix lands

- GIVEN a fix whose change test failed on the merge base and passes on the fix
- WHEN the fix lands on the default branch
- THEN the agent copies that test into `evals/<skill>.md` as a `## behavior: <slug>` case
- AND the next run on a new model runs it with the other persistent cases
