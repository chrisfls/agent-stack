## Purpose

How `autonomous-mode` lets an agent finish a task without the user, and when the run ends.

## ADDED Requirements

### Requirement: A brief before the first step

The `autonomous-mode` skill SHALL have the agent write the run's brief before its first step: what done means, covering every part the user asked for, such as each phase of a plan; the sensitive steps allowed in advance; and what not to do. It SHALL tell the agent that no code is sacred, and that it may delete what the end state does not need.

#### Scenario: A plan of eight phases

- GIVEN autonomous mode is on
- WHEN the user asks the agent to carry out a plan of eight phases
- THEN the agent writes a brief whose done covers all eight phases before its first step

### Requirement: Work until done

The `autonomous-mode` skill SHALL have the agent work until the brief's done holds, and stop earlier only when every step left waits on the user, or the run hits a limit, such as one the user set. The end of a phase SHALL NOT be a stop.

#### Scenario: The first phase is finished

- GIVEN autonomous mode is on
- AND the agent has finished phase 0 of a plan of eight phases
- WHEN it decides what to do next
- THEN it starts phase 1, without a report to the user or a question
