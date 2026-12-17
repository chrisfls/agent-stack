## Purpose

How an agent shapes the title and body of a pull request in the projects its users work on.

## ADDED Requirements

### Requirement: A fallback shape when the project has no template

The `know-your-audience` skill SHALL shape a pull request by the project's template and guide. When the project has neither and the user owns or maintains it, the skill SHALL shape it by its `references/pull-requests.md`: what changes and why in at most five lines, then what merging risks and whether a revert undoes it, then how it was checked, then any longer detail in a `<details>` block at the end.

#### Scenario: A migration in a project without a template

- GIVEN a project with no pull request template or guide
- AND a branch that adds an export and a migration that drops a table
- WHEN the agent writes the pull request's body
- THEN the body opens with a short summary, says that a revert does not bring the table back, and puts any long detail in `<details>`

#### Scenario: Someone else's project without a template

- GIVEN a project the user does not own or maintain, with no pull request template or guide
- AND recent merged pull requests that share a style of their own
- WHEN the agent writes the pull request's body
- THEN the body matches the style of those pull requests, and does not use the fallback shape

#### Scenario: A project with a template

- GIVEN a project whose pull request template has its own sections
- WHEN the agent writes the pull request's body
- THEN the body follows the template, not the fallback shape
