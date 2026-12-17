## Purpose

Where and how an agent answers review feedback on a pull request.

## ADDED Requirements

### Requirement: Answer review feedback in its thread

The `know-your-audience` skill SHALL treat any answer to review feedback, such as a comparison the reviewer asked for, as a review reply, and SHALL tell the agent to post it as a reply in the review thread it answers, never as a new top-level comment.

#### Scenario: A reviewer asked for a comparison

- GIVEN a review comment on a file of a pull request asks for a comparison of two approaches, and the user gives the agent the measurements
- WHEN the agent writes the answer for the pull request
- THEN it posts the answer as a reply in that review thread, not as a new top-level comment
