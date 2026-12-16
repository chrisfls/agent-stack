## Purpose

How the plugin's review loops end, so that a loop that addresses review feedback in rounds stops on its own instead of running until someone notices.

## ADDED Requirements

### Requirement: A review loop stops after five rounds of bot fixes

The `babysit` skill SHALL stop, and report as the skill for its scope says, once five rounds have pushed fixes for findings of review bots.

#### Scenario: A bot keeps finding something new

- GIVEN `babysit` runs on a pull request
- AND five rounds have each pushed a fix for a bot's finding
- WHEN the bot posts a new finding after the fifth push
- THEN the agent stops and reports, and pushes no sixth round of fixes

#### Scenario: Fewer rounds

- GIVEN `babysit` runs on a pull request
- AND two rounds have pushed fixes for a bot's findings
- WHEN the bot posts a new finding
- THEN the agent addresses it as the skill for the scope says

### Requirement: A review loop stops when a finding undoes an earlier fix

The `babysit` skill SHALL stop, and report as the skill for its scope says, when a finding asks to undo what an earlier round fixed.

#### Scenario: Two findings pull opposite ways

- GIVEN a round of `babysit` added a null check that a bot asked for
- WHEN a later finding asks to remove that null check
- THEN the agent stops and reports both findings, and pushes neither change
