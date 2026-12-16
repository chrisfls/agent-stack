## Purpose

How an agent briefs another agent to review a result, so that the review finds what the author missed.

## ADDED Requirements

### Requirement: A reviewer agent works against the author

The `orchestrate` skill SHALL tell the agent that starts a reviewer to give it a goal opposed to the author's, to have it run the change rather than only read the diff, and to start it on another model family than the author's when the user's subscriptions cover one.

#### Scenario: A child deleted tests

- GIVEN a child agent deleted the tests it judged useless
- AND the user's subscriptions cover models of two families
- WHEN the leading agent briefs a reviewer for that result
- THEN the brief asks the reviewer to find deleted tests that still guard against a bug, to run the tests, and names a model of the other family

#### Scenario: One family only

- GIVEN the user's subscriptions cover models of one family
- WHEN the leading agent briefs a reviewer
- THEN the reviewer gets an opposed goal and runs the change, on a model of that family
