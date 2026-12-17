## ADDED Requirements

### Requirement: Plain-sentence subjects and titles

Each commit subject and pull request title SHALL be a plain sentence, such as "Add a budget for the idle context", and SHALL NOT start with a Conventional Commits type and scope, such as "feat(budget): ". `scripts/check-sync.sh` SHALL fail on each unpushed commit whose subject does, and, with `--fetch`, on the current branch's open pull request when its title does. It SHALL NOT flag a commit that a remote already holds.

#### Scenario: An unpushed commit uses a type

- GIVEN a commit that no remote holds, with the subject "feat(budget): add a budget"
- WHEN `check-sync.sh` runs
- THEN it reports the commit and says to reword it as a plain sentence

#### Scenario: An open pull request uses a type

- GIVEN the current branch has an open pull request titled "fix: handle empty input"
- WHEN `check-sync.sh --fetch` runs
- THEN it reports the pull request and says to retitle it

#### Scenario: A pushed commit uses a type

- GIVEN a commit with the subject "chore: bump version" that the remote already holds
- WHEN `check-sync.sh` runs
- THEN it does not report the commit

#### Scenario: Subjects are plain sentences

- GIVEN unpushed commits and an open pull request whose subjects and title are plain sentences
- WHEN `check-sync.sh --fetch` runs
- THEN it reports no subject or title
