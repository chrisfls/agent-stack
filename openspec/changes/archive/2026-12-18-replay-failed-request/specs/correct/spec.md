## ADDED Requirements

### Requirement: Quote the request that led to the mistake

The issue that the `correct` skill has the agent open for a class of mistakes SHALL quote the request that led to the mistake, in the words of the session where it happened, so that the change test of the fix can replay it.

#### Scenario: A correction that follows a request

- GIVEN a user who asked an agent "fix the date format on the invoices page and ship it", and the agent pushed to the default branch instead of opening a pull request
- WHEN the user corrects it and the agent runs the `correct` skill
- THEN the issue it drafts quotes "fix the date format on the invoices page and ship it" as the request that led to the mistake
