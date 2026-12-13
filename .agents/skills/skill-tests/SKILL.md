---
name: skill-tests
description: Use when a change adds or changes a skill, when writing or running a skill's trigger or change test, or after a model update.
---

# Skill tests

`scripts/skill-test.sh` runs the cases with `claude plugin eval` on Haiku at low effort, graded by code only. It sets `CLAUDE_CODE_EFFORT_LEVEL`, which reaches the eval's child. A layer loads only its own plugin. Run it in Claude Code, never in Amp.

## Layout

Each plugin root keeps its cases in `evals/<skill>/`. Results go to `evals/results/`, which `.gitignore` lists.

- `trigger/prompt.md`: the most common request the skill should fire on.
- `skip/prompt.md`: the request where the skill would most likely fire by mistake.
- `change-<slug>/`: `prompt.md` and `graders/*.md`, for a change to the skill.
- `history.jsonl` in each case folder, committed.

Rules for every case:

- The prompt is a typical user request that never names the skill. The script refuses one that does.
- Graders are code graders only (`regex`, `tool_used`, `tool_order`, `file_exists`), never `llm`.
- The prompt needs no Git, and the case allows only the tools it needs, so the macOS sandbox's broken `git` never matters.
- A trigger or skip folder holds only `prompt.md`. The script writes the grader: a hidden skill fires when the agent reads its `SKILL.md`, a listed skill when it calls the Skill tool for it. An index skill counts only for itself.

## Trigger tests

- Every skill has a trigger and a skip case.
- Run `skill-test.sh triggers [--skill NAME]` only on demand: a model update, new model support, or a compression or description change. Never routinely.
- A trigger case passes at 2 of 3 runs. A skip case passes when the skill fires in at most 1 of 3.

## Change tests

A pull request that changes a skill's behavior adds a small `change-<slug>` case, runs it on its head, and pastes the printed `skill-test` block into the pull request body.

- `skill-test.sh change <case> --mode feature`: for a feature or fix. The head passes at least 4 of 6 runs.
- `skill-test.sh change <case> --mode improvement`: for an optimization. The head passes at least 5 of 6 runs, and no fewer than the latest earlier run with the same model and effort.
- The recorded history is the baseline, compared by lines with the same model and effort. Never rerun the base.
- A case with no earlier run is new, and the feature rule gates it.
- With 6 runs, 6 to 5 is likely noise. Rerun an improvement once, and the better run counts. A third run on one commit is refused.
- Commit `history.jsonl` after the run. Each run adds a line: date, commit, model, effort, passes, runs, cost, ref, mode.

## Exemptions

- A rename or a docs-only change carries the trailer `Skill-test: exempt (rename)` or `Skill-test: exempt (docs)` in its commit message.
- A skill that only the user can invoke and no index lists needs no trigger test. A commit that changes only such skills carries `Skill-test: exempt (no trigger)`. The skill has `disable-model-invocation: true`, no `metadata.index` and no row in `vendor/index.tsv`. A skill that joins an index, or that a model can invoke, never qualifies.
- A compression or description change runs the skill's trigger pair as a regression check, which `history.jsonl` of the trigger and skip case records.

## Enforcement

`scripts/check-skill-tests.sh RANGE [--root DIR] [--pr-body FILE]` checks that each skill changed in the range, a `skills/` folder with a `SKILL.md`, references included, has its test recorded. `check-sync.sh` runs it on each repository's unpushed commits, and `.github/workflows/skill-tests.yml` runs it on each pull request, with the body. It starts no model and reads no secret.

A changed skill passes when one of these holds:

- Every commit that changed it has the trailer `Skill-test: exempt (rename)` or `Skill-test: exempt (docs)`, or `Skill-test: exempt (no trigger)`, which counts only for a skill that meets the rule under Exemptions, as of the end of the range.
- The range adds or changes a `change-<slug>` case of the skill, or gives an existing one a new `history.jsonl` line, as an improvement rerun does. The committed `history.jsonl` of the case has a run in the range that meets its mode's rule. A case with only older lines does not count. With a pull request body, that body also holds the case's `skill-test` block, with a verdict that is not `FAIL`.
- A compression or description change: the committed `history.jsonl` of the trigger and the skip case each hold a passing run from `skill-test.sh triggers`.

A recorded commit counts when it is in the range and neither the skill nor the case changed after it, so commit the case and the skill change before the run, and `history.jsonl` after it. A `+dirty` commit never counts. The check also refuses a case prompt that names the skill and a model-judged grader, by the rules `skill-test.sh` uses.

- The check verifies structure and consistency only. It cannot prove that a run happened, because a history line and a pasted block are text. Review still decides whether a case tests the change, and whether a change is a compression or a description change.
