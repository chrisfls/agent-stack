## ADDED Requirements

### Requirement: A closing reason stays testable

When a pull request is closed because agents already do what it asks without it, an agent SHALL copy the pull request's change test into the skill's persistent file as a `## behavior: <slug>` case, in a commit that names the pull request. A later model that stops doing it then fails the case, which shows that the reason for closing no longer holds.

#### Scenario: A pull request closed because agents already do it

- GIVEN a pull request whose change test passed without the change, and which the maintainer closed for that reason
- WHEN the agent follows up on the closed pull request
- THEN it copies that test into `evals/<skill>.md` as a `## behavior: <slug>` case in a commit that names the pull request
- AND the next run on a new model runs it with the other persistent cases

#### Scenario: A model stops doing it

- GIVEN a persistent case copied from a pull request closed this way
- WHEN a new model fails it
- THEN the reason for closing no longer holds, and the proposal may be reopened
