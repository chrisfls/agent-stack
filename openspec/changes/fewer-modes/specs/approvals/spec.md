## RENAMED Requirements

- FROM: `### Requirement: A mode that chrisfls mode turns on`
- TO: `### Requirement: chrisfls mode turns on check-dont-ask`

## MODIFIED Requirements

### Requirement: chrisfls mode turns on check-dont-ask

The plugin SHALL deliver `check-dont-ask` only through `chrisfls-mode`, and through a workflow that names it, with no mode of its own. While chrisfls mode is on, the agent SHALL follow `check-dont-ask` whenever it is about to take a step, or to ask the user to approve or confirm one.

#### Scenario: chrisfls mode is on

- GIVEN the session's context turns chrisfls mode on
- WHEN the agent is about to ask the user whether to rerun a job the user approved
- THEN it has read `check-dont-ask`, runs the checks, and reruns the job without asking

### Requirement: No question about a choice already made

The `tldr-digest` skill SHALL have the agent write its reason to recommend an option before it asks the user to choose, and SHALL ask the user to choose only between options that nothing the user said, no rule, no doc and no design of the project decides. When the agent's reason to recommend an option would be one of those, the skill SHALL tell the agent to take that option, say so in one line, and ask no question about it. The skill's example SHALL show a question that nothing settles.

#### Scenario: The user's design covers the case

- GIVEN chrisfls mode is on
- AND the user says that a companion carrying an item back can join a fight before it delivers the item, and that dropping the item when a fight starts is wrong
- WHEN the agent writes down the companion's states and asks about what the design leaves open
- THEN the companion keeps the item through a fight, and no option the agent recommends rests on what the user said or designed

#### Scenario: A choice that needs the user

- GIVEN chrisfls mode is on
- AND neither the user, the docs nor the design says whether two old clients must keep working
- WHEN a change would break them
- THEN the agent asks, with its recommendation and the trade-off behind it
