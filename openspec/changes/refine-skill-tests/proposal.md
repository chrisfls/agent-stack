# Refine skill tests

## Why

The first weeks of change tests showed four rough edges:

- A change that narrows a skill's description needs a test that the skill no longer loads, and change tests could only expect a load.
- A day is too coarse to tell which of two runs on the same day came last.
- The results log sits inside `evals/` beside the tests, and the change tests sit apart from the skill's other tests, in `evals/changes/`.
- A change test is mostly YAML: three frontmatter blocks and a block per grader, for what is usually a prompt and two checks.

Two open pull requests also wrote change tests for changes that alter no requirement in two different ways, one with an empty OpenSpec folder and one with `change: none`.

## What changes

- A change test may say `expect: skip`. The generated `loaded` grader then passes only when the skill stays unloaded, as in a skip case.
- A change test lives in `evals/<skill>/<YYYYMMDDTHHMMZ>.md`, with seconds when two tests of a skill fall in one minute. The folder names the skill, so `skill:` leaves the frontmatter.
- A change test is one frontmatter block, a `# title`, the prompt, and a `## Passes when` list of one-line graders: `says:`, `trace:`, `reads:`, `uses:` and `judge:`, and `not says:` or `not trace:` for a pattern that must be absent. Behavior cases in `evals/<skill>.md` use the same list under `### Passes when`. Tools and turns have defaults.
- `change:` names a folder of `openspec/changes/`, active or archived, or says `none` for a change that alters no requirement. `check` verifies it.
- Results go to `evals.jsonl` at the layer root, and each line's `date` is a full UTC time. Readers take the older date-only lines as they are, and pick the latest run by time.
- Every existing change test and behavior case is converted. Nothing reads the old format.

## Impact

- `scripts/skill-test.sh`, `.gitattributes`, `evals/`, `evals.jsonl`, the `skill-tests` and `propose-changes` repository skills, and the `skill-tests` spec.
- An open pull request that still has `evals/changes/*.md` or `evals/log.jsonl` converts its files and moves its log lines to `evals.jsonl` when it rebases.
- A layer that vendors this plugin converts its own `evals/` the same way.
