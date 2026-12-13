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
- `<YYYYMMDDTHHMMSSZ>-<slug>/`: a change case, with `prompt.md` and `graders/*.md`, made by `skill-test.sh new <skill> <slug>`. The scripts refuse a slug alone.
- `history.jsonl` in each case folder, committed.

Rules for every case:

- The prompt is a typical user request that never names the skill. The script refuses one that does, and a stub that `new` left.
- Graders are code graders only (`regex`, `tool_used`, `tool_order`, `file_exists`), never `llm`.
- The prompt needs no Git, and the case allows only the tools it needs, so the macOS sandbox's broken `git` never matters.
- A trigger or skip folder holds only `prompt.md`. The script writes the grader: a hidden skill fires when the agent reads its `SKILL.md`, a listed skill when it calls the Skill tool for it. An index skill counts only for itself.

## Trigger tests

- Every skill has a trigger and a skip case.
- Run `skill-test.sh triggers [--skill NAME]` only on demand: a model update, new model support, or a compression or description change. Never routinely.
- A trigger case passes at 2 of 3 runs. A skip case passes when the skill fires in at most 1 of 3.

## Change tests

A pull request that changes a skill's behavior adds a small change case, runs it on its head, commits `history.jsonl`, and posts the results with `skill-test.sh comment <PR>`. Read `references/change-tests.md` before writing or running one.

## Exemptions

- A rename or a docs-only change carries the trailer `Skill-test: exempt (rename)` or `Skill-test: exempt (docs)` in its commit message.
- A skill that only the user can invoke and no index lists needs no trigger test. A commit that changes only such skills carries `Skill-test: exempt (no trigger)`. The skill has `disable-model-invocation: true`, no `metadata.index` and no row in `vendor/index.tsv`. A skill that joins an index, or that a model can invoke, never qualifies.
- A compression or description change runs the skill's trigger pair as a regression check, which `history.jsonl` of the trigger and skip case records.

## Enforcement

`scripts/check-skill-tests.sh` checks that each changed skill has its test recorded. `check-sync.sh` and CI run it. Read `references/enforcement.md` when it fails or when changing it.
