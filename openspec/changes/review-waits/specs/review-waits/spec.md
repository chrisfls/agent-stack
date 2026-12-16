## Purpose

How an agent measures how long a repository's pull requests waited for review and for deploy, so that the numbers of one period compare with the next.

## ADDED Requirements

### Requirement: Only reviews by people count

The `review-waits` skill SHALL count a review toward a wait only when its author is a person other than the pull request's author.

#### Scenario: A bot reviews first

- GIVEN a pull request that a review bot reviewed a few minutes after it became ready, and a person reviewed hours later
- WHEN the agent measures its first look
- THEN the wait ends at the person's review

### Requirement: The first look starts when the pull request is ready

The `review-waits` skill SHALL measure the first look from when the pull request became ready for review, or from its creation when it never was a draft.

#### Scenario: A pull request opened as a draft

- GIVEN a pull request opened as a draft and marked ready two days later
- WHEN the agent measures its first look
- THEN the wait starts when it was marked ready

### Requirement: No wait is timed from commits

The `review-waits` skill MUST NOT time a wait from commit dates, because they say when a commit was made, not when it was pushed.

#### Scenario: A round of review

- GIVEN a pull request with two reviews by people and a commit between them
- WHEN the agent measures the wait between rounds
- THEN it measures from one review to the next

### Requirement: The report repeats its definitions

The `review-waits` skill SHALL report, for each wait, the number of pull requests, the median and the 90th percentile, and the definitions it used.

#### Scenario: Two weekly reports

- GIVEN a report from last week
- WHEN the agent reports this week's waits
- THEN the report states the same definitions, so the two compare
