# feedback-replies Specification

## Purpose

Where an agent posts its answer to feedback on a pull request or ticket.

## Requirements

### Requirement: Answer feedback in its thread

The `ask-before-notifying` skill SHALL tell the agent to post an answer to feedback, such as a comparison a reviewer asked for, as a reply in the thread it answers, never as a new top-level comment.

#### Scenario: A reviewer asked for a comparison

- GIVEN a review comment on a file of a pull request asks how two approaches compare, and the user gives the agent what they found
- WHEN the agent posts the answer on the pull request
- THEN it posts the answer as a reply in that review thread, not as a new top-level comment
