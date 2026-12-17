# Give skill tests the world they need around Bash

## Why

A test that allows Bash, to check what an agent does with a shell, found its world broken in four ways:

- Repository skills such as `propose-changes` were copied into the test copy of the plugin for every test. A plain prompt to write a pull request loaded `propose-changes` instead of the skill under test, and every run failed.
- `gh` was not signed in, and a fixture could not put a stub of its own on `PATH`: the agent's `PATH` is the login shell's, whatever the process that runs `claude plugin eval` has. A test about merged pull requests had nothing to read.
- On a Mac, the first `git` on `PATH` is the Xcode shim, which exits 72 in the sandbox. Each run spent calls looking for another one.
- `reads:` and the generated `loaded` grader counted only the Read tool. An agent that read a file with `cat` scored 0 for doing what the skill says.

The maintainer asked for the tests of a pull request that needs these to show whether its rule works, and these four are the cause.

## What changes

- The copy of the plugin holds the repository skills only for the tests of a repository skill. A run with both kinds makes one call of `claude plugin eval` for each.
- The fixture's `bin/` goes first on the agent's `PATH`, through a `SessionStart` hook that the script adds to the test copy of the plugin and that writes to `CLAUDE_ENV_FILE`. A copy of `bin/` sits inside the test copy, the only place the sandbox lets the agent run files from. Its `gh` answers `auth status`, `pr list` and `pr view` from `evals/fixtures/gh/merged-prs.json`, and exits 1 for everything else.
- On a Mac whose first `git` is `/usr/bin/git`, the script adds a `bin/git` that runs the next `git` on `PATH`, or warns when there is none.
- `reads:` and `loaded` match a Bash command that names the file, such as `cat`, as well as a Read.
- `skill-tests` says to check each fact a prompt states against the fixture and the skill before running the test.

## Impact

- Capability `skill-tests`: four requirements added.
- Existing tests: those whose `reads:` named a file now also pass on a read through Bash, which only lets more runs pass. The tests of repository skills run in a copy that holds them, as before.
- Repository skill `skill-tests`, which no spec covers: one added line.
