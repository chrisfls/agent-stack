# Design

## One shared fixture, built by a script

`claude plugin eval` has no field that copies files into a run's folder. A case can name a `context.scaffold_script` in a `case.yaml`, which runs in the empty folder before Claude starts, only with `--scaffold`, with only `PATH`, `HOME` and `TMPDIR`, and within 120 seconds. `skill-test.sh` writes a `case.yaml` and a two-line `scaffold.sh` into each staged case. The scaffold runs `evals/fixtures/repo.sh` on a copy of the fixture that the script makes once per run.

`context.add_dirs` would give read-only access to a folder in place, but a folder is not a Git repository with branches, and its path is not the working folder that prompts mean by "here" or "my repo". A per-test scaffold would let each test build exactly what it needs, but every test author would write and maintain one. One shared fixture covers the prompts that exist today.

## What the fixture holds

Only what makes an existing prompt realistic:

- `src/` and `tests/`: a config loader that reads `timeout` from the environment and from `config.ini` (the file wins, which is the bug one test describes), a utils module, a slugify helper with no test, a due-date parser, an upload client with retries and a flaky test, a CSV exporter, a CLI, a pagination helper with an off-by-one, and small auth, db and cache modules.
- `migrations/` with the users, orders and invoices tables, and a README with a typo.
- History on `main`, including two commits that each lengthened the wait in the flaky upload test.
- An `invoice-export` branch, checked out, with three work-in-progress commits and a plan in `docs/plans/invoice-export.md`. The first two are pushed: `refs/remotes/origin/invoice-export` points at the second, and `origin` points at an `example.com` URL that nothing fetches.
- Stale branches `feature/old-login` and `fix-typo`, and an ignored `build/` folder.

Tests get Read, Glob, Grep and Skill, and never Bash, so the agent sees Git state only through files: the working tree, `.git/HEAD`, `.git/refs/` and the reflogs in `.git/logs/`, which hold each commit's subject. That is why the branch is checked out and the plan sits in the working tree.

Commit dates count back from the time of the run, so the work looks recent on any day. The author is a made-up name at `example.com`.

## Faking earlier sessions

Personal and project `CLAUDE.md`, `.claude/` and memory never load in an eval run, even when a scaffold writes them, so the fixture cannot fake an agent's memory. Repository state, branches, commits, a pushed branch and a plan file, is what can show earlier work. `context.history_file` resumes a recorded transcript, but that tests continuing a session, not finding one, so the fixture does not use it.

## Opting out

The prompts of the repository skills' tests mean this plugin when they say "this repo" or "this plugin". In the fixture, the agent would read the made-up app instead. A test file says `fixture: none` in its frontmatter, for all of its cases, and they run in an empty folder as before. The key is explicit rather than a rule keyed on where the skill lives, so that a reader of the test sees where it runs. Landed change tests stay as they are, because they never run again.

Running those tests in a copy of the plugin itself would be more realistic, and is left for later.

## Hashes

A result line's hash covers the skill's folder and the test file, not the fixture or the script. Adding the fixture to every hash would mark every recorded result old at once and make each fixture edit invalidate every change test in flight. A line's `commit` still shows which fixture a run used.
