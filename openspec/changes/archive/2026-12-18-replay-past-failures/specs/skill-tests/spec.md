## MODIFIED Requirements

### Requirement: Change tests are records

A change test SHALL NOT run again after it lands on the default branch, and SHALL NOT be deleted. The pull request or commit that lands a fix SHALL also copy its change test into the skill's persistent file as a behavior case, once the test passes, so that each run on a new model replays the failure it fixed. When a feature's change test checks something that should stay true for good, the agent MAY copy it there after the feature lands.

#### Scenario: An old change test

- GIVEN a change test that is on the default branch
- WHEN an agent asks `scripts/skill-test.sh run` to run it
- THEN the script refuses
- AND the test does not count for a later change to the same skill

#### Scenario: A fix's test passes

- GIVEN a pull request with a fix whose change test failed on the merge base and passes on the fix
- WHEN the agent gets the pull request ready
- THEN it copies that test into `evals/<skill>.md` as a `## behavior: <slug>` case in the same pull request

#### Scenario: A fix committed without a pull request

- GIVEN a maintainer's agent that commits a fix straight to the default branch, with a change test that passes
- WHEN it commits the fix
- THEN the same commit copies that test into `evals/<skill>.md` as a `## behavior: <slug>` case
- AND once it lands, the next run on a new model runs it with the other persistent cases
