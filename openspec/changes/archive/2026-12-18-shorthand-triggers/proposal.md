# Test the short requests users type

## Why

Every trigger case is a full sentence, such as "Continue the work from my last session on the invoice export feature." Users often type much less: "continue", "ship it". A skill can load for the sentence and not for the short request, and no case shows it. The maintainer also asked whether skills trigger alike on each model and in each harness.

## What changes

- Five skills get a `## trigger: shorthand` case, a request as short as users type it: `resume-work`, `ship-task`, `safe-delete`, `stay-in-your-lane` and `blast-radius`.
- The `skill-tests` spec allows such a case.
- `design.md` settles the cases that missed on Haiku at low effort.
- The `resume-work` trigger in the `engineering` index now says "resuming or continuing earlier work, such as a bare continue", because a bare "continue" missed the index on Haiku at low effort in 7 of 11 runs. No other skill changes.
- Models and harnesses stay as they are. `scripts/skill-test.sh matrix` already shows each case per model and effort, and the `skill-tests` repository skill already says to run every case when a model is released. Tests run only in Claude Code, as the `harness-parity` repository skill says, and its canary check covers whether skills load in the other harnesses.

## Impact

- `skills/resume-work/SKILL.md`, `skills/engineering/SKILL.md` and `evals/engineering/20261217T0809Z.md`.
- `evals/resume-work.md`, `evals/ship-task.md`, `evals/safe-delete.md`, `evals/stay-in-your-lane.md`, `evals/blast-radius.md` and `evals.jsonl`.
- The `skill-tests` spec.
