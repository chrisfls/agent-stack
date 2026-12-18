# pull-request-bodies Specification

## Purpose

How an agent shapes the title and body of a pull request in the projects its users work on.

## Requirements

### Requirement: Pull requests follow the project's own

Before writing a pull request's title and body, in any repository, the `know-your-audience` skill SHALL have the agent read the repository's newest merged pull requests, from several authors, and its pull request template and contributing guide, and match their title, length, sections and tone. It SHALL use the shape of its `references/pull-requests.md` only when that search finds nothing to follow: what changes and why in at most five lines, then what merging risks and whether a revert undoes it, then how it was checked, then any longer detail in a `<details>` block at the end.

#### Scenario: Merged pull requests with a style of their own

- GIVEN a repository, owned by the user or not, with merged pull requests from several authors that share a style
- WHEN the agent writes a pull request's body
- THEN it has first read those pull requests, and the body matches their style, not the fallback shape

#### Scenario: A new repository

- GIVEN a repository with no merged pull requests, no template and no guide
- AND a branch that adds an export and a migration that drops a table
- WHEN the agent writes the pull request's body
- THEN the body opens with a short summary, says that a revert does not bring the table back, and puts any long detail in `<details>`

#### Scenario: A project with a template

- GIVEN a project whose pull request template has its own sections
- WHEN the agent writes the pull request's body
- THEN the body follows the template, not the fallback shape
