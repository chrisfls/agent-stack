# Measure how long pull requests wait

## Why

A team that wants to know whether review is its bottleneck needs the same numbers every week: how long a pull request waits for its first look, between review rounds, and from merge to deploy. An agent asked for them computes them a new way each time. Two traps change the result the most: review bots answer within minutes, so counting them hides the wait for a person, and GitHub's API no longer returns when a commit was pushed, so commit times can't time a round.

## What changes

- A new command, `review-waits`, lists the pull requests merged in a period with one GitHub GraphQL query, and measures each wait with fixed definitions: only reviews by people other than the author count, the first look starts when the pull request became ready for review, and no wait is timed from commits.
- It reports the median and 90th percentile of each wait, the slowest pull requests, and the definitions, so that a later run can match them.

## Impact

- A new skill, `review-waits`, and a new `review-waits` spec.
- The README catalog gains a row.
