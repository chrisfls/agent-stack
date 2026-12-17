# Give a run toward goals in numbers one primary metric, guardrails and a cap

## Why

Public talks report an agent asked to make a type checker smaller and faster: https://www.youtube.com/watch?v=9KvI-zg4mfo and https://www.youtube.com/watch?v=HQlk9RGx2dk. It ran for 7 days, then 4 more, and ended 46% smaller but 56% slower, with no speedup landed, because nothing checked speed. Another model, started from the same commit with the same goal, finished in under 10 hours, 5.95 times smaller and 1.5 times faster.

`autonomous-mode` keeps a run away from harm, but says nothing about a goal given as several numbers, or about a run that keeps going without progress.

## What changes

- `autonomous-mode` gets one line: for goals in numbers, such as a smaller build, read `references/goal-runs.md` before the first change.
- The new reference says to pick one primary metric and treat every other stated goal as a guardrail, a number that must not get worse. The agent measures all of them on the starting commit and again before keeping each change. It keeps a change only when the primary metric moves and no guardrail got worse by more than the variation between runs.
- The run ends with its final report when no change has been kept for 4 hours, or after 2 days in all, unless the user set other limits. The report gives each number at the start and at the end.
- Comparing two models on the same goal is left out: it is an evaluation, not a step of a run.

## Impact

- The `autonomous-runs` capability gets a requirement. The capability is new here, and also in the separate change `autonomous-run-brief`, with the same purpose.
- Only `autonomous-mode` changes, and only while autonomous mode is on. Its body grows by 105 characters, to 2,398 of 2,800, or to 2,902 with `autonomous-run-brief`, which fills the body to 2,800 alone. Whichever of the two merges second needs a cut of at least 102 characters.
- The hill-climb guidance proposed for `benchmarking` pushes one number toward a target and leaves guardrails and a cap to this change. The two do not overlap.
