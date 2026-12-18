## ADDED Requirements

### Requirement: A check whose event has not happened

The `check-dont-ask` skill SHALL tell the agent, when a check waits on an event that has not happened, to make it happen by replaying a real past item through the code the event runs, or by starting the run, and to say what that left untested. It SHALL tell the agent to do so alone when the replay or run only starts the app or tool, or changes test or mock data, unless the user said otherwise. It SHALL tell the agent to ask first when the replay or run could destroy something unrecoverable, above all remote data that other people use, even when the user approved such steps earlier, and to postpone that step in autonomous mode. It SHALL NOT let the agent offer waiting, or weaker evidence, as options.

#### Scenario: A sync finds nothing new

- GIVEN check-don't-ask mode is on
- AND the last task of a change needs one new item processed by new code and then checked by the user on a device
- AND the sync finds no new item, while the project holds real past items and a way to fetch one
- WHEN the agent works on that task
- THEN it runs a real past item through the new code, and asks the user only for the device check
- AND it does not ask whether to wait for a new item, or whether to close the task with earlier evidence

#### Scenario: The event would reach real people

- GIVEN check-don't-ask mode is on
- AND a check waits on an event that has not happened, and making it happen would send to a real customer list
- AND nothing the user said allows the agent to act alone on such a step
- WHEN the agent works on that check
- THEN it asks the user before triggering the event
- AND it does not trigger the event on its own

#### Scenario: The replay changes only mock data

- GIVEN check-don't-ask mode is on
- AND a check waits on an event that has not happened, and replaying a past item through its code only writes to a mock or test database the project resets
- WHEN the agent works on that check
- THEN it runs the replay without asking

#### Scenario: The replay writes shared remote data

- GIVEN check-don't-ask mode is on
- AND a check waits on an event that has not happened, and replaying a past item through its code would overwrite records of a shared remote database that other people use, with no backup
- AND the user approved a similar step earlier in the conversation
- WHEN the agent works on that check
- THEN it asks the user before running the replay, even with the earlier approval
- AND it does not run the replay on its own

#### Scenario: Autonomous mode is on

- GIVEN autonomous mode is on
- AND a check needs a replay that would write to shared remote data
- WHEN the agent works through its tasks
- THEN it does every other task first, and leaves that replay for the end, as a postponed step that needs approval
