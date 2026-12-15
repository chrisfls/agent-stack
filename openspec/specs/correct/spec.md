# correct Specification

## Purpose

How the `correct` skill answers a mistake that agents repeat, and which fix it prefers for each kind of mistake.

## Requirements

### Requirement: Ratchet a pattern that already exists

When a repeated mistake is a pattern that the project's code already contains, the `correct` skill SHALL have the agent propose a ratchet in that project instead of a prose rule: a lint rule in CI that bans the pattern, a checked-in ignore list of the existing hits that may only shrink, and a throwaway migration skill with the before, the after and how to move between them. The skill MUST say to delete the migration skill once the list is empty.

#### Scenario: Agents keep writing a pattern the code already has

- GIVEN an agent corrected for using a deprecated helper that 40 files already call
- WHEN it runs the `correct` skill
- THEN it proposes a lint rule banning the helper, an ignore list of the 40 existing hits, and a migration skill with the before, the after and the steps

#### Scenario: The ignore list is empty

- GIVEN a ratchet whose ignore list has no entries left
- WHEN the agent applies the `correct` skill
- THEN it deletes the migration skill and keeps the lint rule

#### Scenario: The pattern is new

- GIVEN a mistake whose pattern the code does not contain yet
- WHEN the agent runs the `correct` skill
- THEN it proposes a plain lint rule or test, with no ignore list or migration skill
