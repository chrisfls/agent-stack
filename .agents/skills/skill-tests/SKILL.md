---
name: skill-tests
description: Use when a change adds or changes a skill, when writing or running a skill's trigger or change test, or after a model update.
---

# Skill tests

`scripts/skill-test.sh` runs tests with `claude plugin eval`, in Claude Code only, never in Amp. Its header gives the file formats. Each layer keeps its tests in `evals/` and its results in `evals/log.jsonl`.

## Two kinds of test

- Persistent, `evals/<skill>.md`: `## trigger`, a request the skill should load for; `## skip`, the nearby request where it would most likely load by mistake; and `## behavior: <slug>` with `### grader:` sections, for what must stay true for good. Every skill has a trigger and a skip, except one only the user can invoke that no index lists. Runs 3 times and passes at 2.
- Change, `evals/changes/<YYYYMMDDTHHMMZ>-<slug>.md`, from `date -u +%Y%m%dT%H%MZ`: frontmatter `skill`, `change` (the OpenSpec change) and `kind` (`feature` or `fix`), one `## prompt` and its `## grader:` sections. Runs 6 times on Haiku at low effort and passes at 4. A fix must also beat the skill at the merge base, which `run` tests too. List it in the change's `tasks.md`.

## Rules for every test

- The prompt is a typical request that never names the skill.
- The script adds a `loaded` grader to every case, except one whose prompt starts with the skill's own command. Add graders only for what the skill makes the agent do. Prefer code graders. An `llm` grader goes only in a behavior case or a change test, at most one, with PASS and FAIL conditions.
- Allow only the tools the prompt needs, and need no Git.
- Once the change lands, copy its test into `## behavior:` if it checks something that should stay true for good. Leave it out otherwise.

## When to run what

- Each skill change: its change test, `skill-test.sh run evals/changes/<file>.md`. Rerun after every edit to the skill or the test, since a result counts only for the files it ran on.
- A description change: every trigger and skip of the layer, `skill-test.sh run --kind trigger` then `--kind skip`.
- Monthly, and before a batch of skill changes lands: `skill-test.sh run`.
- A model release, or a new model or effort the stack supports: `skill-test.sh run --model <full id> --effort <e> --max-cost <usd>`, then `skill-test.sh matrix`.

Commit `evals/log.jsonl` with the change. A pull request carries no results.

## The check

`check-sync.sh` runs `skill-test.sh check`, which needs a passing change test for each changed skill. A commit that changes a skill without changing what it does, such as a rename or a typo fix, carries `Skill-test: skip (<reason>)`.
