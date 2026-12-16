# Runs toward goals in numbers

For a run whose goals are numbers, such as a smaller and faster build.

## Before the first change

- Pick one primary metric: the number the run works to move. Treat every other goal the user stated as a guardrail, a number that must not get worse.
- Measure the primary metric and every guardrail on the starting commit, as [[skill:benchmarking]] says.

## Each change

- Before keeping a change, measure the primary metric and every guardrail again.
- Keep the change only when it moves the primary metric and no guardrail got worse by more than the variation between runs.

## When to stop

- End the run with its final report when no change has been kept for 4 hours, or after 2 days in all, unless the user set other limits.
- In the report, give each number at the start and at the end.
