# Redesign the skill tests

## Why

Skill tests answer two different questions, and today one set of folders and rules tries to answer both.

- Does this change work? An agent that changes a skill should show that the skill now does the new thing.
- Do the skills still work? A skill that fired last month can stop firing after a model update, or after another skill's description changes.

Today a skill can have a trigger case, a skip case and change cases, each in its own folder with its own `history.jsonl`. Change cases run once, on Haiku, and nothing runs them again. Results go to a pull request comment, which a GitHub workflow reads, and two scripts share the rules through a third. That is 7 files and 922 lines of tooling, and still no way to see how the skills do on another model.

## What changes

There will be two kinds of test, each with one job.

A change test checks that one change works.

- It is one file, `evals/changes/<YYYYMMDDTHHMMZ>-<slug>.md`, such as `evals/changes/20261213T0412Z-wire-up-lint.md`. The UTC timestamp keeps the files in the order they were written.
- It names its skill and its OpenSpec change, and the change's `tasks.md` lists it.
- It runs on Haiku at low effort, 6 times, and passes at 4. A fix must also beat the old version of the skill: the same test runs on the base, and the head must pass more often.
- After the change lands, the test never runs again. It stays as a record of what the change was meant to do. When it checks something that should stay true for good, the agent copies it into the skill's persistent file.

A persistent behavior test checks that a skill keeps working, on any model.

- Each skill has one file, `evals/<skill>.md`, with trigger, skip and behavior cases.
- Its cases are never deleted. They run on any model and effort, 3 times each, and pass at 2.
- They feed a table of skills against models. They never block a commit.

Both kinds write their results to one `evals/log.jsonl` per layer, which is this plugin or any add-on that vendors it. Each line carries a hash of the skill's content, so a result stays valid until the skill or its test changes. One script, `scripts/skill-test.sh`, has three commands: `run`, `check` and `matrix`.

Before, a changed skill needed a change case with a run recorded in its folder, and a pull request comment with the results. After, it needs a change test with a passing line in the log at its current content hash, or a commit trailer `Skill-test: skip (<reason>)`. `check-sync.sh` checks this, as it checks the old rule today. Pull requests carry no skill-test results at all.

These go away: `skill-test.sh comment` and `new`, `scripts/check-skill-tests.sh`, `scripts/skill-test-rules.sh`, `.github/workflows/skill-tests.yml`, and the requirement that results go in a comment.

## Impact

- Capability `skill-tests`: its requirements are rewritten. See the delta.
- `propose-changes` and `.github/pull_request_template.md`, from the unmerged `adopt-openspec` change, still say results go in a comment. This change fixes both lines.
- Today's cases move into the new files. Change cases keep their timestamps, cut to the minute.
- Any add-on that vendors this plugin needs a change of the same name, proposed after this one: it moves its submodule pointer, migrates its own cases and updates the skill-test step of its commit skill.
- No plugin skill changes, and no new dependency.
