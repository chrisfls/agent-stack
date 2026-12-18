# reviewer-agents Specification

## Purpose

How an agent briefs another agent to review a result, so that the review finds what the author missed.

## Requirements

### Requirement: A reviewer agent works against the author

The `orchestrate` skill SHALL tell the agent that starts a reviewer to give it a goal opposed to the author's, to have it run the change rather than only read the diff, and to prefer a reviewer from a different model family than the author's when the user has access to one.

#### Scenario: A child deleted tests

- GIVEN a child agent deleted the tests it judged useless
- AND the user has access to models of two families
- WHEN the leading agent briefs a reviewer for that result
- THEN the brief asks the reviewer to find deleted tests that still guard against a bug, to run the tests, and names a model of the other family

#### Scenario: One family only

- GIVEN the user has access to models of one family
- WHEN the leading agent briefs a reviewer
- THEN the reviewer gets an opposed goal and runs the change, on a model of that family

### Requirement: Another agent tool needs permission

When the harness cannot start a reviewer of another model family, the `orchestrate` skill SHALL tell the agent to use an installed agent tool that can only when the user's own rules or skills explicitly allow it, or the user approves it when asked. With autonomous mode on, it SHALL postpone that step as one that needs approval.

#### Scenario: The harness has no other family and nothing allows another tool

- GIVEN the harness can only start models of one family
- AND another agent tool that runs a model of another family is installed
- AND no rule or skill of the user allows using it
- WHEN the leading agent briefs a reviewer
- THEN it asks the user before running that tool
- AND it does not run it unless the user approves

#### Scenario: Autonomous mode is on and nothing allows another tool

- GIVEN the harness can only start models of one family
- AND another agent tool that runs a model of another family is installed
- AND no rule or skill of the user allows using it
- AND autonomous mode is on
- WHEN the leading agent briefs a reviewer
- THEN it postpones running that tool as a step that needs approval
- AND it keeps working

#### Scenario: The user's rules allow another agent tool

- GIVEN the harness can only start models of one family
- AND another agent tool that runs a model of another family is installed
- AND a rule of the user explicitly allows using it for reviews
- WHEN the leading agent briefs a reviewer
- THEN it may start the reviewer through that tool
