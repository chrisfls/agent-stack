## ADDED Requirements

### Requirement: Tests run in a fixture repository

Every case that `scripts/skill-test.sh run` runs SHALL start in a copy of the fixture in `evals/fixtures/`: a small made-up app, made into a Git repository with commits, branches and earlier work in progress, so that prompts that assume a repository find one. No test SHALL need a scaffold of its own. A test file whose frontmatter says `fixture: none` MUST run its cases in an empty folder instead.

#### Scenario: A prompt that assumes a repository

- GIVEN a trigger case "Continue the work from my last session on the invoice export feature."
- WHEN `scripts/skill-test.sh run` runs it
- THEN the run starts in a Git repository with an `invoice-export` branch that holds work in progress
- AND the agent can read its files with Read, Glob and Grep

#### Scenario: A test about the plugin itself

- GIVEN `evals/<skill>.md` whose frontmatter says `fixture: none`
- WHEN its cases run
- THEN each starts in an empty folder

#### Scenario: The check reads tests only

- GIVEN `evals/fixtures/`
- WHEN `scripts/skill-test.sh check` runs
- THEN it reports nothing about the files in it
