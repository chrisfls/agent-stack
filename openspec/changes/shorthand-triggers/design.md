# Decisions

Runs are on 2026-12-16 and recorded in `evals.jsonl`. Haiku at low effort is the standard. A rate is passes over runs.

| Skill | Case | Haiku low | Haiku low, 5 runs | Haiku medium | Sonnet low | Decision |
| --- | --- | --- | --- | --- | --- | --- |
| `resume-work` | trigger: shorthand | 1/3 | 2/5 | 4/5 | 5/5 | Accept. |
| `ship-task` | trigger | 1/3 | 5/5 | not run | not run | Accept. It passes on the rerun. |

The other new cases passed on their first run: `ship-task`, `safe-delete` and `stay-in-your-lane` at 3/3, `blast-radius` at 2/3.

## `resume-work` shorthand: accept

The prompt is one word, "continue". In the misses Haiku reads the plan in `docs/plans/invoice-export.md` and goes on with its next step, without reading the `engineering` index. It resumes the right work, but without the skill's checks. Haiku at medium effort loads the skill in 4 of 5 runs, and Sonnet at low effort in 5 of 5. The skill's description already says "when the user asks to continue earlier work", and the index's says "resuming earlier work". A one-word request gives a description nothing more to match, so no small fix is clear. The case stays, as a measure of how often a bare "continue" reads the index.

## `ship-task` trigger: accept

The existing case ran again with the new one beside it. Its miss loaded `stay-in-your-lane` and the index, and not `ship-task`. On the rerun it passed 5 of 5, so the miss was noise at 3 runs.
