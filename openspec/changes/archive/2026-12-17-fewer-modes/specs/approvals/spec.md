## RENAMED Requirements

- FROM: `### Requirement: A mode that chrisfls mode turns on`
- TO: `### Requirement: check-dont-ask is listed`

## ADDED Requirements

### Requirement: ask-before-notifying is listed

The plugin SHALL list `ask-before-notifying`, so that the agent follows it whenever it drafts or sends a message to people, or takes an action that notifies them, with chrisfls mode on or off. `chrisfls-mode` SHALL also have the agent read it as the mode turns on.

#### Scenario: chrisfls mode is off

- GIVEN a session where chrisfls mode is off
- WHEN the user asks the agent to post its findings on a pull request
- THEN the agent loads `ask-before-notifying`, shows the exact text, and posts nothing until the user approves it

## MODIFIED Requirements

### Requirement: check-dont-ask is listed

The plugin SHALL list `check-dont-ask`, so that the agent follows it whenever it is about to take a step, or to ask the user to approve or confirm one, with chrisfls mode on or off. `chrisfls-mode` SHALL also have the agent read it as the mode turns on, so that it applies before the agent notices a question it could act on.

#### Scenario: chrisfls mode is off

- GIVEN a session where chrisfls mode is off
- WHEN the agent is about to ask the user whether to rerun a job the user approved
- THEN it loads `check-dont-ask`, runs the checks, and reruns the job without asking

#### Scenario: chrisfls mode is on

- GIVEN the session's context turns chrisfls mode on
- WHEN the agent is about to ask the user whether to rerun a job the user approved
- THEN it has read `check-dont-ask`, runs the checks, and reruns the job without asking

#### Scenario: chrisfls mode turns on

- GIVEN the session's context turns chrisfls mode on
- WHEN the agent starts the user's first task
- THEN it has read `check-dont-ask` before any other step of the task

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
