## ADDED Requirements

### Requirement: A check whose event has not happened

The `check-dont-ask` skill SHALL tell the agent, when a check waits on an event that has not happened, to make the event happen with real inputs, by running a real past item through the code the event runs or by starting the run itself, then to run the check and say what it left untested. It SHALL tell the agent not to offer waiting for the event, or closing the check on weaker evidence, as options, and to ask the user only for what the user alone can do.

#### Scenario: A sync finds nothing new

- GIVEN check-don't-ask mode is on
- AND the last task of a change needs one new item processed by new code and then checked by the user on a device
- AND the sync finds no new item, while the project holds real past items and a way to fetch one
- WHEN the agent works on that task
- THEN it runs a real past item through the new code, and asks the user only for the device check
- AND it does not ask whether to wait for a new item, or whether to close the task with earlier evidence
