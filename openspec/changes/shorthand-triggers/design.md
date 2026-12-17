# Decisions

Runs are on 2026-12-16 and 2026-12-17 and recorded in `evals.jsonl`. Haiku at low effort is the standard. A rate is passes over runs.

| Skill | Case | Haiku low | Haiku low, 5 runs | Haiku medium | Sonnet low | Decision |
| --- | --- | --- | --- | --- | --- | --- |
| `resume-work` | trigger: shorthand | 1/3, 1/3 | 2/5 | 4/5 | 5/5 | Fix the index trigger. |
| `ship-task` | trigger | 1/3 | 5/5 | not run | not run | Accept. It passes on every rerun. |

The other new cases passed on their first run: `ship-task`, `safe-delete` and `stay-in-your-lane` at 3/3, `blast-radius` at 2/3.

## `resume-work` shorthand: fix the index trigger

The prompt is one word, "continue". In the misses Haiku tries `git`, which the test denies, then finds `docs/plans/invoice-export.md` with a search and goes on with its next step. It never calls the Skill tool, so it never reads the `engineering` index. It resumes the right work, but without the skill's checks. In the run that passes, its first call is the `engineering` index. Haiku at medium effort loads the skill in 4 of 5 runs, and Sonnet at low effort in 5 of 5.

`resume-work` is hidden, so Haiku sees only the index's description. That description said "resuming earlier work", which shares no word with "continue". The index trigger now says "resuming or continuing earlier work, such as a bare continue", and the case passes 6 of 6 on Haiku at low effort, against 4 of 11 before.

The fix is a change test of `engineering`, because the index description is what changed. `resume-work` changed only in the trigger line that `skill-index.sh` copies into it. A change test of `resume-work` cannot beat its base, which keeps the new index, so its commit says why it carries none. The test beats its base 6 of 6 to 2 of 6.

## `ship-task` trigger: accept

The existing case ran again with the new one beside it. Its miss loaded `stay-in-your-lane` and the index, and not `ship-task`. On the reruns it passes at 5 of 5 and 3 of 3, so the miss was noise at 3 runs.
