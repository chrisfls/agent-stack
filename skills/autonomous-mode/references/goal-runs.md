# Runs toward goals in numbers

Use this when the user's goals are numbers, such as a smaller and faster build.

## Before the first change

- Pick one goal as the primary metric. This is the number the run works to move.
- Treat every other goal as a guardrail. A guardrail is a number that must not get worse.
- Measure the primary metric and every guardrail on the starting commit, as [[skill:benchmarking]] says.

## Each change

- Before you keep a change, measure the primary metric and every guardrail again.
- Keep the change only if the primary metric improved.
- Drop it if a guardrail got worse by more than the usual variation between runs.

## When to stop

- Unless the user set other limits, end the run with its final report after 4 hours without a kept change, or after 2 days in all.
- In the report, give each number at the start and at the end.
