# Tasks

The test of this change: `evals/skill-tests/20261213T0757Z.md`, which checks that a test about the plugin itself says `fixture: none`.

## 1. Fixture

- [x] 1.1 Write the made-up app in `evals/fixtures/app/` and the `invoice-export` branch's files in `evals/fixtures/invoice-export/`
- [x] 1.2 Write `evals/fixtures/repo.sh`, which builds the repository and its history in the current folder

## 2. Script

- [x] 2.1 Give every staged case a `case.yaml` and `scaffold.sh` that run `repo.sh`, and pass `--scaffold`
- [x] 2.2 Accept `fixture: none` in the frontmatter of a persistent or change test, and stage no scaffold for its cases
- [x] 2.3 Make `check` skip `evals/fixtures/`
- [x] 2.4 Document the fixture and the key in the script's header

## 3. Tests and docs

- [x] 3.1 Say `fixture: none` in the persistent tests of the repository skills
- [x] 3.2 Update the `skill-tests` repository skill
- [x] 3.3 Write and run this change's test
- [x] 3.4 Rerun the persistent cases that assumed a repository, and compare them with `master`
