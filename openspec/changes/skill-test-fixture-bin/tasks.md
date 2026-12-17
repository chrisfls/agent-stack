## 1. Runner

- [x] 1.1 Copy `.agents/skills/*` into the test copy only for the tests of a repository skill, and make one call of `claude plugin eval` for each kind.
- [x] 1.2 Add to each test copy a `SessionStart` hook that puts a copy of `fixture/bin` first on the agent's `PATH`.
- [x] 1.3 Add a `bin/git` that runs a working `git` when the first `git` is the macOS shim, and warn when there is none.
- [x] 1.4 Compile `reads:` and the `loaded` grader to a trace regex that also matches a Bash command.

## 2. Fixture

- [x] 2.1 Add `evals/fixtures/bin/gh`, which reads `evals/fixtures/gh/merged-prs.json` and refuses every write.

## 3. Skill

- [x] 3.1 Add to `skill-tests` the line that checks a prompt's facts against the fixture and the skill.

## 4. Checks, by running the script for real

- [x] 4.1 A probe run, `--runs 1`, shows `bin/gh` and `bin/git` run inside the sandbox, and a `cat` counts for `reads:`.
- [x] 4.2 One existing test of a public skill and one of a repository skill pass in a single run.
