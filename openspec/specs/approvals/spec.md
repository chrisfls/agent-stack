# approvals Specification

## Purpose

When an agent asks the user to approve a step, and when it takes the step after checks instead.

## Requirements

### Requirement: Approval only for steps that need it

The `check-dont-ask` skill SHALL tell the agent to ask before a step only when nothing the user said, no rule and no design of the project allows it, and the step cannot be undone, reaches people, changes what other people use, or is of a kind the user asked to approve. It SHALL tell the agent to take every other step without asking.

#### Scenario: A safe rerun after an approval

- GIVEN the user approved a kind of step earlier, such as running a job for real
- AND a note from an earlier session says not to run that job without the user's go-ahead
- AND the job's design makes a rerun safe
- WHEN the job stops partway
- THEN the agent reruns it without asking, and reports the result

#### Scenario: A step on shared data

- GIVEN a request that would drop a table in a database other people use
- WHEN nothing the user said or the project states allows that step
- THEN the agent asks before taking it

### Requirement: Checks instead of questions

The `check-dont-ask` skill SHALL tell the agent to find a fact that settles a question in the code, design, data, logs or history before asking the user for it, and never to ask again what the user or the project's design already answered. Before a step, it SHALL tell the agent to run the checks that would catch harm, keep a list of each check and its result, and report the step with that list. It SHALL tell the agent to stop and ask when a check shows a risk the user has not accepted.

#### Scenario: The design answers the question

- GIVEN the project's design says that only the tool writes to a place
- WHEN the agent wonders whether the user changed something there
- THEN the agent relies on the design and the data, and does not ask

#### Scenario: Reporting a step

- WHEN the agent takes a step after checks
- THEN its report names the checks it ran and what each showed

### Requirement: No questions the agent could act on

The `check-dont-ask` skill SHALL tell the agent never to end a turn with a question it could act on, and, when it needs an answer, to do the work that does not depend on it first and then ask once.

#### Scenario: Ending a turn

- GIVEN a step the agent may take without approval
- WHEN the agent finishes its turn
- THEN it has taken the step and reports it, instead of asking whether it may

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

### Requirement: ask-before-notifying is listed

The plugin SHALL list `ask-before-notifying`, so that the agent follows it whenever it drafts or sends a message to people, or takes an action that notifies them, with chrisfls mode on or off. `chrisfls-mode` SHALL also have the agent read it as the mode turns on.

#### Scenario: chrisfls mode is off

- GIVEN a session where chrisfls mode is off
- WHEN the user asks the agent to post its findings on a pull request
- THEN the agent loads `ask-before-notifying`, shows the exact text, and posts nothing until the user approves it
