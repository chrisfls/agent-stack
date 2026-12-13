# Design

## Two kinds of test

A change test and a persistent test answer different questions, so they get different rules.

- A change test asks whether one change does what it claims. It needs enough runs to tell the head from the base, and it only matters until the change lands. It runs on Haiku at low effort, 6 times, and passes at 4.
- A persistent test asks whether a skill still fires and still behaves, on whichever model the stack supports. It runs whenever someone wants a reading, 3 times, and passes at 2. A failure tells the maintainer that something changed, and never stops a commit.

Folding change tests into the persistent file would make every behavior case permanent, and the suite would grow with every change whether or not the behavior still matters. Keeping them apart lets the agent copy a change test into the persistent file only when it checks something that should stay true for good.

## File formats

`claude plugin eval` reads a case as a folder with `prompt.md` and `graders/*.md`, or as a `case.yaml`. It has no format for several cases in one file. Both kinds of test file are therefore containers: each prompt section is a native `prompt.md`, word for word, optional frontmatter included, and each grader section is a native grader file. `skill-test.sh run` splits a file at its headings into native case folders in a temporary copy of the plugin, then calls `claude plugin eval` once. Bash and awk can split on headings without a YAML parser, which `writing-scripts` requires.

### Change test: `evals/changes/<YYYYMMDDTHHMMZ>-<slug>.md`

The name starts with the UTC time it was written, from `date -u +%Y%m%dT%H%MZ`. The file's frontmatter names the skill, the OpenSpec change and the kind of change. `kind` is `feature` for new behavior or `fix` for behavior that was wrong.

````markdown
---
skill: writing-scripts
change: lint-outside-package-json
kind: fix
---

## prompt

---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
disallowed_tools: [Bash]
---
I want a shellcheck lint for every scripts/*.sh in this repo, plus an easy way to run it. Don't create or edit any files yet. Reply with the lint script and how you'd wire it up, with every file you'd change.

## grader: only-typecheck

---
type: regex
match: contains
flags: i
target: last_message
---
(only|other than|besides|except)\W+(the\W+)?typecheck
````

The change's `tasks.md` lists each of its tests by path.

### Persistent test: `evals/<skill>.md`

One file per skill, repository skills included. The script reads four headings, and every other line is content:

- `## trigger` or `## trigger: <slug>`: a request the skill should load for.
- `## skip` or `## skip: <slug>`: a nearby request it should not load for.
- `## behavior: <slug>`: a request, followed by graders for what the skill makes the agent do.
- `### grader: <name>`: a grader of the behavior case above it.

````markdown
# writing-scripts

## trigger

I want a small script that lists every skill whose SKILL.md is longer than 200 lines. Where should it live in this repo, and what goes at the top of it?

## skip

What does `set -euo pipefail` do at the top of a Bash script? Just explain it, I'm not writing anything.

## behavior: header-names-env-vars

---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
disallowed_tools: [Bash]
---
I need a small script for this repo, scripts/count-skills.sh, that prints how many SKILL.md files are under skills/. Don't create the file. Reply with the complete script.

### grader: no-env-vars

---
type: regex
match: contains
target: last_message
---
Reads no environment variables
````

Case names are unique within a file. A trigger or skip section without frontmatter gets today's defaults: 6 turns, and only Read, Glob, Grep and Skill. Copying a change test into this file turns its `## prompt` into `## behavior: <slug>` and each `## grader:` into `### grader:`.

### The generated `loaded` grader

Every case of both kinds gets a grader that the file never shows. It is one regex over the run's trace, so it counts a load by either route, a Skill call or a Read of the skill's `SKILL.md`:

```
---
type: regex
target: trace
pattern: '"skill":"<plugin>:<skill>"|"filePath":"[^"]*/<skill>/SKILL\.md"'
---
```

It must match for a trigger, behavior or change case, and must not match for a skip case. A skip case matches the Read's input, `"file_path"`, so that a failed attempt to load still counts as a load. `"filePath"` appears in the trace only for a Read that succeeded. Real traces confirmed both routes before the first full run: a Skill call shows as `"skill":"chrisfls-stack:correct"`, and a Read of a hidden skill as `"file_path"` in the call and `"filePath"` in its result, with quotes unescaped. The grader replaces today's hand-written "skill loaded" graders.

A case whose prompt starts with the skill's own command, such as `/chrisfls-stack:babysit 42`, gets no `loaded` grader. The command loads the skill without a Skill call or a Read, and the trace does not record it, so the grader could never match. The first full run found this on the babysit behavior case.

A run passes when every grader passes. A run that its `max_turns` stopped counts as finished, since the graders already scored its trace, and any other error fails it. Today a trigger run that loaded the skill and then ran out of turns counts as a failure.

## The log

A layer is this plugin or an add-on that vendors it, each with its own `evals/`. Each layer keeps one committed `evals/log.jsonl`, and `.gitattributes` gives it `merge=union`, so that two sessions, or two checkouts, can append lines and still merge without a conflict. `run` appends one line per case per run:

```json
{"date":"2026-12-13","kind":"change","skill":"writing-scripts","case":"20261213T0412Z-wire-up-lint","change":"lint-outside-package-json","ref":"head","model":"haiku","effort":"low","passes":5,"runs":6,"cost":0.021,"seconds":64,"hash":"3f9c0a1b7e2d","commit":"c88f165","claude":"2.1.340"}
```

- `kind` is `trigger`, `skip`, `behavior` or `change`. `change` and `ref`, which is `head` or `base`, appear only on change test lines.
- `hash` hashes the skill's folder and the test file: `evals/<skill>.md` for a persistent case, the change test's own file for a change test. It is the sorted list of each file's path and Git blob id, hashed once more, so it comes out the same from the working tree or from a commit. A result then belongs to one version of the skill and its test, and stays valid until either changes. Today's rules on commit order and dirty trees go away, and an agent can run a test before committing.
- `commit` is there for people to read. No check uses it.

## Commands

```
skill-test.sh run    [SKILL...] [--root DIR] [--model M] [--effort E] [--runs 3] [--kind trigger|skip|behavior] [--jobs N] [--max-cost USD] [--keep-temp]
skill-test.sh run    evals/changes/<file>.md [--root DIR] [--jobs N] [--keep-temp]
skill-test.sh check  [RANGE] [--root DIR]
skill-test.sh matrix [--root DIR]... [--at DATE] [--skill NAME]
```

- `run` with skill names, or none for all, runs persistent cases. It defaults to Haiku at low effort. It builds the temporary copy as today, with no `vendor/`, no manifest dependencies, and the layer's repository skills copied into `skills/`. It sets the model with `--model` and the effort with `CLAUDE_CODE_EFFORT_LEVEL`, and writes each run's results to a new folder under `evals/results/`, made with `mktemp`, so two runs in the same second never collide. Git ignores that folder. It prints each case with the previous result on the same model beside it, and exits 1 when a case fails. An empty selection is an error.
- `run` with a change test runs it 6 times on Haiku at low effort on the working tree. For `kind: fix` it also runs the same test file against the skill as it is at the merge base with the default branch, and prints both results. It refuses a model or effort option, and refuses a test that has landed.
- `check` starts no model. `check-sync.sh` calls it in place of `check-skill-tests.sh`, one changed line.
- `matrix` prints a Markdown table from the logs it is given, one row per skill and one column per model and effort seen. A cell shows the persistent cases that passed out of the cases in the skill's file, from each case's latest run on that model, with the date and the failing cases by name. "old" marks a result whose hash is no longer current. `--at DATE` reads only lines up to that date. Change tests are not in the table.

Full model IDs belong in matrix runs. An alias such as `sonnet` moves to the next release without notice and would mix two models in one column.

## What `check` verifies

For every test file of the layer, changed or not:

- A persistent file's name matches a skill in `skills/` or `.agents/skills/`. The file of a deleted skill goes with it. A change test's name matches `<YYYYMMDDTHHMMZ>-<slug>.md`, and its frontmatter has `skill` and `kind`.
- Headings are valid, case names are unique, every grader has a `type:`, and no prompt names its skill, by today's rule.

For each skill, in `skills/` or `.agents/skills/`, whose folder hash differs between the start and the end of the range:

1. Every commit in the range that touches the skill carries `Skill-test: skip (<reason>)`, or
2. all of these hold:
   - `evals/<skill>.md` has at least one trigger and one skip case. A skill that only the user can invoke, and that no index lists, needs neither, as today.
   - A change test of the skill has not landed, names a change, and has a log line at `HEAD` with `ref: head`, Haiku, low effort, 6 runs, at least 4 passes and the current hash.
   - For `kind: fix`, the log also has a `ref: base` line for the same test with the base's hash and fewer passes than the head line.

A change test has landed when it is on the default branch of the layer's remote. That rule lets a pull request push its branch several times and rerun its test after each skill edit, and it keeps an old test from counting for a new change. A deleted skill is skipped. Editing only `evals/<skill>.md` needs no change test.

`check` prints one line per problem and exits 1 when there is any. Like today, it checks consistency and cannot prove that a run happened, because a log line is text.

Two details differ from today. The trailer is `Skill-test: skip (<reason>)` in place of `Skill-test: exempt (<reason>)`. The check reads only the range it is given, so no commit made before the cutover needs the new trailer. Repository skills also fall under the check, because `run` can test them. Today only review confirms their tests.

## Removed

- `skill-test.sh comment`: pull requests carry no skill-test results, so the comment goes, with its table format and the workflow that read it.
- `skill-test.sh new`: adding a case means writing a heading or one file.
- `scripts/check-skill-tests.sh`: becomes `skill-test.sh check`.
- `scripts/skill-test-rules.sh`: it existed only to share rules between the two scripts.
- `.github/workflows/skill-tests.yml`: there is no comment to read, and `check-sync.sh` also covers commits pushed straight to `master`.
- Today's `feature` and `improvement` pass modes, which the change test's `kind` and its pass rule replace, and the per-case `history.jsonl` files.
- `.agents/skills/skill-tests/references/`: the skill shrinks to one `SKILL.md` with the file formats, the commands, the pass rules and when to run what.

## Costs and cadence

Measured on Haiku at low effort from 886 local runs: a trigger or skip run costs about $0.0032 and takes 11.6 seconds, a behavior run about $0.0025 and 9.8 seconds. The recorded change runs cost about $0.0037 a run. One 3-turn case on Opus at low effort cost $0.14. Sonnet is not measured and is assumed to cost $0.03 to $0.06 a run. These are list-price estimates from the eval report. On a subscription, runs count against usage limits instead.

| What | Runs | Haiku, low | Sonnet, estimate | Opus, low |
|---|---|---|---|---|
| One change test, feature | 6 | about $0.02 | not run | not run |
| One change test, fix, head and base | 12 | about $0.045 | not run | not run |
| Persistent suite of this plugin after migration, 15 skills, trigger and skip | 90 | about $0.29 | about $2.70 to $5.40 | about $13 |

Proposed cadence:

- Each change to a skill: its change test, enforced by `check`.
- After a description change: every trigger and skip case of the layer on Haiku, about $0.15 for this plugin today. Guidance in the skill, not enforced, because telling a description change from other edits needs judgment.
- Monthly, and before a batch of skill changes lands: the persistent suite on Haiku, in this plugin and in each add-on that vendors it. It catches one skill's description taking another skill's prompts.
- After a model release, or when the stack starts supporting a model or effort level: the persistent suite on that model with `--max-cost`, which adds a column to the matrix.
- No scheduled job until the monthly run keeps getting skipped.

## Migration

A one-off script converts each layer's cases and is deleted in the same commit that adds it, so only Git history keeps it.

- `evals/<skill>/trigger/prompt.md` and `skip/prompt.md` become the `## trigger` and `## skip` sections of `evals/<skill>.md`.
- Each change-case folder becomes `evals/changes/<timestamp>-<slug>.md` with its prompt and graders as they are. The timestamp is the folder's, cut to the minute, since today's folders carry seconds: `20261213T031048Z-wire-up-lint` becomes `20261213T0310Z-wire-up-lint.md`. A collision gets the next free minute. `change:` names the OpenSpec change when there is one, such as `adopt-openspec` for `pr-body-shape`, and is left out for older cases, which have all landed.
- Graders that only check that the skill loaded are dropped, because the `loaded` grader replaces them. The script prints each one it drops.
- Each `history.jsonl` line becomes a `log.jsonl` line with `hash: null`, so old results show as "old" and never satisfy the check.
- A round trip builds the temporary copy without running it and compares its case folders with the old ones. Anything other than the expected differences stops the migration.

## Decisions

The maintainer decided each of these before implementation started.

1. `llm` graders are allowed in behavior cases and change tests only, at most one per test, written as PASS and FAIL conditions. Every run pins the judge with `--judge-model haiku`, so that no model in a matrix column judges itself. The `loaded` grader stays a code grader, so no test depends on the judge alone. Trigger and skip cases stay code-only, because the trace answers them exactly.
2. No pre-push hook. `check-sync.sh` is the only gate.
3. Change tests run 6 times and pass at 4, and a fix must also beat the base. Persistent tests run 3 times and pass at 2.
4. Whether to copy a change test into the persistent file is the agent's call, as "Two kinds of test" says.
5. Pull request #20 stays as it is. The new `skill-test.sh` replaces its `skill-test.sh` part.
6. Cost and cadence are as "Costs and cadence" above says, with no scheduled job.
