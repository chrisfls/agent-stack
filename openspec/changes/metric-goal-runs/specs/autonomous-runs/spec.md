## Purpose

How `autonomous-mode` lets an agent finish a task without the user, and when the run ends.

## ADDED Requirements

### Requirement: A primary metric and guardrails

For a run whose goals are numbers, the `autonomous-mode` skill SHALL have the agent pick one primary metric and treat every other goal the user stated as a guardrail that must not get worse. The agent SHALL measure them all on the starting commit and before keeping each change, and keep a change only when the primary metric moves and no guardrail got worse by more than the variation between runs.

#### Scenario: Smaller and faster

- GIVEN autonomous mode is on
- AND the user asks for a build that is smaller and faster
- WHEN a change makes the build smaller and slower
- THEN the agent does not keep the change

### Requirement: A cap on a run without progress

Unless the user set other limits, a run whose goals are numbers SHALL end with its final report when no change has been kept for 4 hours, or after 2 days in all. The report SHALL give each number at the start and at the end.

#### Scenario: No progress

- GIVEN autonomous mode is on, in a run toward goals in numbers
- AND the user set no limits
- WHEN no change has been kept for 4 hours
- THEN the agent ends the run with its final report, giving each number at the start and at the end
