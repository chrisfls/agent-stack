## ADDED Requirements

### Requirement: Repository skills load only for their own tests

`scripts/skill-test.sh run` SHALL copy the repository skills of `.agents/skills/` into the test copy of the plugin only for the tests of a repository skill. A run that holds both kinds MUST make one call of `claude plugin eval` for each.

#### Scenario: A plain prompt about a public skill

- GIVEN a test of a skill in `skills/`
- WHEN it runs
- THEN its copy of the plugin holds no repository skill, so that `propose-changes` cannot take over its prompt

#### Scenario: Both kinds in one run

- WHEN `scripts/skill-test.sh run` names a public skill and a repository skill
- THEN each runs in the copy of its kind, and the results of both are logged

### Requirement: The fixture's commands come first on PATH

The run SHALL put the fixture's `bin/` first on the `PATH` of the agent's Bash tool, through a `SessionStart` hook in the test copy of the plugin, since the `PATH` of the process that starts the run never reaches it. `evals/fixtures/bin/gh` MUST answer `auth status`, `pr list` and `pr view` from `evals/fixtures/gh/merged-prs.json`, with no network, and exit 1 for every other command.

#### Scenario: A test that lists merged pull requests

- GIVEN a test that allows Bash
- WHEN the agent runs `gh pr list --state merged`
- THEN it gets the made-up pull requests of the fixture

#### Scenario: A write

- WHEN the agent runs `gh pr create`
- THEN the stub exits 1 and changes nothing

### Requirement: A working git in the sandbox on macOS

When the first `git` on `PATH` is `/usr/bin/git` on macOS, the run SHALL add to the fixture's `bin/` a `git` that runs the next `git` on `PATH`, and MUST warn when there is none.

#### Scenario: The Xcode shim comes first

- GIVEN a Mac whose `PATH` lists `/usr/bin` before `/opt/homebrew/bin`
- WHEN a test allows Bash and its agent runs `git log`
- THEN the Homebrew `git` runs, and the Xcode shim's exit 72 does not occur

### Requirement: Reads through Bash count

`reads: <regex>` and the generated `loaded` grader MUST match a Bash command that names a matching file, such as `cat`, as well as a Read of it.

#### Scenario: An agent reads a reference with cat

- GIVEN a case with `reads: know-your-audience/references/pull-requests\.md`
- WHEN the agent runs `cat` on that file and never uses Read
- THEN the grader passes
