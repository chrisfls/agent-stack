# Skill tests run in a fixture repository

## Why

`claude plugin eval` starts every run in an empty folder, and denies Grep and Glob outside it. Many test prompts assume a repository: "Continue the work from my last session on the invoice export feature", "Add a function to my utils module", "Your last two fixes for the flaky upload test". In an empty folder the agent searches, finds nothing, and gives up, so the test fails or passes for the wrong reason. This is part of issue #11.

## What changes

- `evals/fixtures/` holds one small made-up app, a Python invoicing service, and `repo.sh`, which turns a copy of it into a Git repository with a short history: a few commits on `main`, an `invoice-export` branch with work in progress, part of it pushed to a fake remote, and two stale branches.
- `scripts/skill-test.sh run` gives every case a scaffold that runs `repo.sh` in the run's folder, and passes `--scaffold` to `claude plugin eval`. Nobody writes a scaffold per test.
- A test file whose prompts are about this plugin itself says `fixture: none` in its frontmatter, and its cases run in an empty folder as before. The persistent tests of the repository skills say it.
- `check` ignores `evals/fixtures/`, which holds no tests.

## Impact

- `scripts/skill-test.sh`, `evals/fixtures/`, the persistent tests of the repository skills, the `skill-tests` repository skill and the `skill-tests` spec.
- Results recorded after this change come from runs in the fixture, so they can differ from earlier results with the same hash.
- A layer that vendors this plugin gets the fixture through `skill-test.sh`, which reads it from the plugin's own `evals/fixtures/`.
