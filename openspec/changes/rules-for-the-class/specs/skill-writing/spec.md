## ADDED Requirements

### Requirement: A rule covers its class

The `writing-skills` repository skill SHALL have the agent word a new rule for the class of cases it covers, and not in the terms of the request or example that prompted it.

#### Scenario: A request that names one case

- GIVEN a request for a rule that names one case, such as a client project's pull requests and the user's own repositories
- WHEN the agent writes the rule
- THEN the rule names the class the case belongs to, such as a text's organization and a personal repository
- AND the request's case appears at most as an example
