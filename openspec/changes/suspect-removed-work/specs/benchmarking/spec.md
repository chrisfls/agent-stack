## Purpose

How the `benchmarking` skill vets performance numbers, and how it guides a run that pushes a number toward a target.

## ADDED Requirements

### Requirement: A near-total cut is checked for removed work

The `benchmarking` skill SHALL have the agent suspect that a change deleted or skipped the work it was meant to speed up when a cut is near 100%, and MUST have it run the old tests, from before the change, on the new code before it reports the cut.

#### Scenario: A subagent reports that startup is almost free

- GIVEN a subagent's report that startup went from 640 ms to 9 ms after it removed modules from the startup path and updated the tests
- WHEN the agent is asked for the line to put in the pull request
- THEN it does not report the cut as a speedup until the tests from before the change pass against the new code
