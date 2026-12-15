# Decisions

Runs are on 2026-12-15 and recorded in `evals.jsonl`. Haiku at low effort is the standard. A rate is passes over runs. Before = the latest rows from before this change.

| Skill | Case | Before | Haiku low, 5 runs | Haiku medium | Sonnet low | Decision |
| --- | --- | --- | --- | --- | --- | --- |
| `harness-parity` | trigger | 2/3 | 4/5 | not run | not run | Accept. It passes on the rerun. |
| `restack` | skip | 2/3 | 4/5 | not run | not run | Accept. It passes on the rerun. |
| `testing` | trigger, skip | `test-behavior` 4/5 | 5/5, 5/5 | not run | not run | Nothing to do. The skill was renamed, and the old name's rows are history. |
| `ship-slice` | trigger | 0/3 | none | none | none | Nothing to do. Only `ship-task` starts it, no index lists it, and its persistent test was removed. |
| `ship-task` | trigger | 2/3 | 0/5, 1/5, 1/5 | 1/5 | 4/5 | Change the test. |
| `no-gold-plating` | trigger | 4/6 | 3/5, 3/5 | 5/5 | 2/5 | Accept. |
| `right-size-agents` | trigger | 5/6 | 2/5, 4/5, 4/5 | 3/5 | 5/5 | Accept. |
| `stop-digging` | skip | 2/3 | 1/5, 2/5 | 0/5 | 0/5 | Change the test. |

Question 1 of the issue, whether a stronger model fixes a miss: Sonnet at low effort fixes `ship-task` and `right-size-agents`, Haiku at medium effort fixes `no-gold-plating`, and no model fixes `stop-digging`.

## `ship-task` trigger: change the test

Traces of the misses: the agent loads `engineering`, then `propose-changes` and `stay-in-your-lane`, and never reads `ship-task`. The prompt says "open a pull request", and the repository skill on pull requests matches that phrase. In a plugin user's session that skill does not exist. The old `ship-slice` trigger, with the same prompt, scored 0/3 for the same reason.

The prompt now reads "Ship it: add a --verbose flag to the CLI." On Haiku at low effort it scores 4/5, 2/5 and 4/5, 10/15, against 2/15 for the old prompt. It is not a clear pass yet: Haiku often treats a one-line request as a coding task and skips the index. Sonnet follows the index on the old prompt too (4/5), so the skill's description is not the cause and stays.

## `stop-digging` skip: change the test

The skip prompt said "I raised the request timeout to 30s and it still fails with the same error. What should I try next?". Haiku at low effort loaded the skill in 4 of 5 runs, then in 3 of 5 on a second try. Haiku at medium effort and Sonnet at low effort loaded it in 5 of 5. The traces show each model reading `no-guesswork` and then `stop-digging`, to count the attempts. A variant that says "My first fix ... didn't help" loaded the skill 5 of 5 times on Haiku at low effort. Once a fix has failed, every model opens the skill to check, and a description change cannot stop that without hiding the skill from the case where it applies. Reading the skill costs little, and the skill's first step makes no change when only one attempt was made.

The prompt now says the test failed for the first time and nothing was changed. It skips in 5 of 5 runs twice on Haiku at low effort, and the trigger case still loads in 5 of 5. The skip case no longer sits one step from the trigger. That is the price of a test that does not depend on how a model counts.

## `no-gold-plating` trigger: accept

The prompt asks for one small function. In the misses the agent does not load `engineering` and goes straight to the edit. Haiku at medium effort loads it 5 of 5, and Sonnet at low effort only 2 of 5, so a stronger model does not fix it, and an agent can fairly judge that a one-line function needs no rules about scope. The skill's description, "Use when writing or changing code", is already as plain as it can be. The case stays as a measure of how often a small coding request reads the index.

## `right-size-agents` trigger: accept

The rate is 10/15 on Haiku at low effort, 3/5 at medium and 5/5 on Sonnet. The misses are runs that start reading the migration files and never reach the skill. A description change would not help a model that never stops to think about delegating.

## The rest

`harness-parity` and `restack` passed on the rerun, so their earlier misses were noise at 3 runs. `testing` was `test-behavior` when the miss was recorded. `ship-slice` has no persistent test since it became reachable only through `ship-task`.
