## Purpose

What a text for other people may cite, so that every reader can follow each citation and none exposes something more private than the text.

## ADDED Requirements

### Requirement: Cite only what is shared as widely as the text

The `know-your-audience` skill SHALL make an agent cite a file, note or repository in a text for other people only when it is shared as widely as the text, or more widely. A work text MAY cite another work repository. It MUST NOT cite a personal repository or note, even one with a public link. A text MUST NOT cite rule files, skills or local paths.

#### Scenario: A file in a personal repository

- GIVEN a work repository, and a change whose approach the user took from a script in their personal repository
- WHEN the agent writes the pull request body
- THEN the body states the reason on its own, and neither names nor links the personal repository

#### Scenario: A file in another work repository

- GIVEN a work repository, and a change that follows a format defined in another repository of the same team
- WHEN the agent writes the pull request body
- THEN the body may link that file
