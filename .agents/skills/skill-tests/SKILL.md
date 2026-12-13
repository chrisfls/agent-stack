---
name: skill-tests
description: Use when a change adds or changes a skill, when writing or running a skill's trigger or change test, or after a model update.
---

# Skill tests

`scripts/skill-test.sh` runs tests with `claude plugin eval`, in Claude Code only, never in Amp. Its header gives the full formats. Each layer keeps its tests in `evals/` and its results in `evals.jsonl`.

## Two kinds of test

- Persistent, `evals/<skill>.md`: `## trigger`, a request the skill should load for; `## skip`, the nearby request where it would most likely load by mistake; and `## behavior: <slug>`, a request and its `### Passes when` list, for what must stay true for good. Every skill has a trigger and a skip, except one only the user can invoke that no index lists. Runs 3 times and passes at 2.
- Change, `evals/<skill>/<YYYYMMDDTHHMMZ>.md`, from `date -u +%Y%m%dT%H%MZ`. `<skill>` is the skill's bare name, never its path: `evals/restack/`, even though restack lives in `skills/engineering/restack/`. Runs 6 times on Haiku at low effort and passes at 4. A fix must also beat the skill at the merge base, which `run` tests too. List it in the change's `tasks.md`.

```markdown
---
kind: fix          # or feature
change: <name>     # its folder in openspec/changes/, or none
expect: skip       # when the skill must not load
---

# Rebase onto the parent branch

<the prompt>

## Passes when

- says: /git rebase --onto/
- reads: restack/references/.*\.md
```

Graders: `says: /re/flags` on the last message, `trace: /re/flags` on the session, `reads: <regex>` on a Read's path, `uses: <Tool> [regex]` on a call, `judge: <question>` for a model's yes. Put `not ` before `says:` or `trace:` to pass when it does not match.

## Rules for every test

- The prompt is a typical request that never names the skill.
- The script adds a `loaded` grader to every case, except one whose prompt starts with the skill's own command. Add graders only for what the skill makes the agent do. Prefer code graders over `judge:`, at most one per case.
- A test gets Read, Glob, Grep, Skill and 10 turns. Set `tools`, `disallowed_tools` or `max_turns` only when the prompt needs it.
- A test starts in the fixture repository: `evals/fixtures/repo.sh` builds a small made-up app there, with a Git history and branches. Write prompts about what it holds, and add to it only what a realistic prompt needs. A test about this plugin itself, such as one of a repository skill, sets `fixture: none` in its frontmatter to start in an empty folder.
- Once the change lands, copy its test into `## behavior:` if what it checks should stay true for good.

## When to run what

- Each skill change: its change test, `skill-test.sh run evals/<skill>/<file>.md`. Rerun after every edit to the skill or the test: a result counts only for the files it ran on.
- A description change: every trigger and skip of the layer, `skill-test.sh run --kind trigger` then `--kind skip`.
- Monthly, and before a batch of skill changes lands: `skill-test.sh run`.
- A model release, or a new model or effort the stack supports: `skill-test.sh run --model <full id> --effort <e> --max-cost <usd>`, then `skill-test.sh matrix`.

Commit `evals.jsonl` with the change. A pull request carries no results.

## The check

`check-sync.sh` runs `skill-test.sh check`, which needs a passing change test for each changed skill. A commit that changes a skill without changing what it does, such as a rename or a typo fix, carries `Skill-test: skip (<reason>)`.
