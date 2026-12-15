# Settle the borderline persistent cases

## Why

Issue #11 tracked persistent trigger and skip cases that missed on Haiku at low effort: `harness-parity`, `ship-task`, `no-gold-plating`, `right-size-agents`, `testing` (then named `test-behavior`), `ship-slice`, `restack` and `stop-digging`. The fixture repository and the `engineering` index fixes closed the rest. Nobody had yet said, for each of these, whether the skill is wrong, the test is wrong, or the miss is acceptable. A miss with no decision gets rerun and argued over again.

## What changes

- Each borderline case was rerun 5 times on Haiku at low effort. Each case that still missed ran 5 times on Haiku at medium effort and on Sonnet at low effort, to see whether a stronger model fixes it.
- Two persistent prompts change, both to remove a cause that has nothing to do with the skill:
  - `ship-task` trigger drops "and open a pull request", which sent the agent to the repository skill about pull requests.
  - `stop-digging` skip no longer says a fix was tried, because every model read the skill once one had failed.
- No skill changes.
- `design.md` holds the decision and the runs behind it for each skill.
- The `skill-tests` spec gains a requirement for how a persistent miss is settled.

## Impact

- `evals/ship-task.md`, `evals/stop-digging.md` and `evals.jsonl`.
- The `skill-tests` spec.
- Persistent results recorded for those two cases before this change were for other prompts, so the comment shows them as new cases.
