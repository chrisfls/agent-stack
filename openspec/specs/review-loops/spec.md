# review-loops Specification

## Purpose

How the plugin's review loops end, so that a loop that addresses review feedback in rounds stops on its own instead of running until someone notices.

## Requirements

### Requirement: A review loop has a cap, five rounds unless the user sets another

The `babysit` skill SHALL take its cap from the user's request, as a number of rounds, a deadline or time window, both, or none, and SHALL use five rounds when the request sets none. When the request sets both a number of rounds and a window, it SHALL pace the rounds across the window at its own judgment, batch findings that arrive close together into one round, start no more rounds than asked, and stop at the deadline. A round counts when it pushed fixes for findings of review bots. At the cap it SHALL stop and report as the skill for its scope says.

#### Scenario: A bot keeps finding something new

- GIVEN `babysit` runs on a pull request, and the request sets no cap
- AND five rounds have each pushed a fix for a bot's finding
- WHEN the bot posts a new finding after the fifth push
- THEN the agent stops and reports, and pushes no sixth round of fixes

#### Scenario: Fewer rounds

- GIVEN `babysit` runs on a pull request, and the request sets no cap
- AND two rounds have pushed fixes for a bot's findings
- WHEN the bot posts a new finding
- THEN the agent addresses it as the skill for the scope says

#### Scenario: The user sets the number of rounds

- GIVEN the user asks to babysit with at most eight rounds
- AND five rounds have pushed bot fixes
- WHEN the bot posts a new finding
- THEN the agent addresses it, and stops only after the eighth round

#### Scenario: The user sets a deadline

- GIVEN the user asks to babysit for two hours, and the time is up
- WHEN the bot posts a new finding
- THEN the agent stops and reports, however few rounds have run

#### Scenario: Rounds and time together

- GIVEN the user asks for five reviews over five hours
- WHEN the first round has pushed fixes and the bot posts a new finding ten minutes later
- THEN the agent waits, and starts the second round an hour after the first

#### Scenario: The deadline ends spaced rounds

- GIVEN the user asks for five reviews over five hours, and the five hours are up
- WHEN the bot posts a new finding
- THEN the agent stops and reports, however few rounds have run

#### Scenario: No cap

- GIVEN the user asks to babysit with no cap
- AND ten rounds have pushed bot fixes
- WHEN the bot posts a new finding
- THEN the agent addresses it, and the other stops still apply

### Requirement: A review loop stops when a finding undoes an earlier fix

The `babysit` skill SHALL stop, and report as the skill for its scope says, when a finding asks to undo what an earlier round fixed.

#### Scenario: Two findings pull opposite ways

- GIVEN a round of `babysit` added a null check that a bot asked for
- WHEN a later finding asks to remove that null check
- THEN the agent stops and reports both findings, and pushes neither change

### Requirement: A review loop pauses bot reviews while fixing

The `babysit` skill SHALL, when possible, pause a review bot's automatic reviews while it fixes the bot's findings, and resume them after the round's push, including when the loop stops. It SHALL pause with the bot's own commands or its per-pull-request switch, never change a repository-wide setting without the user's approval, and push all of a round's fixes together when the bot cannot be paused.

#### Scenario: A bot with a pause command

- GIVEN a bot that pauses and resumes its reviews with comment commands
- WHEN the agent fixes the bot's findings
- THEN it pauses the bot, pushes the round's fixes, and resumes the bot

#### Scenario: A bot that cannot be paused

- GIVEN a bot with no pause command or per-pull-request switch
- WHEN the agent fixes several of its findings
- THEN it pushes all of the round's fixes in one push

#### Scenario: Only a repository setting pauses it

- GIVEN a bot that only a repository-wide setting can pause
- WHEN the agent fixes the bot's findings
- THEN it changes no setting without the user's approval, and pushes the round's fixes together
