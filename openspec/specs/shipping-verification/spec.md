# shipping-verification Specification

## Purpose

How a slice of work is verified and reported, so that the reader sees what was proven, what was not, and what the change did beyond what shows on screen.

## Requirements

### Requirement: Verification ends with what it did not check

The `ship-slice` skill MUST make an agent end its verification with a short "Not verified" list of the flows and cases it left unchecked, and report that list before the closing line of a slice.

#### Scenario: A slice with an unchecked flow

- GIVEN a change whose agent tested the main flow and never tried a failure path
- WHEN the agent reports the slice as done
- THEN the report names the failure path under "Not verified"

### Requirement: Side effects are checked

The `ship-slice` skill SHALL make an agent check a change's side effects as well as what it shows on screen: the saved record, the email or message sent, and the audit or log row.

#### Scenario: A change that sends an email

- GIVEN a change that sends an email when an export fails
- WHEN the agent verifies it
- THEN it checks that the email was sent, not only that the screen shows a success message

### Requirement: Easy checks are rerun for real

The `ship-slice` skill SHALL make an agent rerun, in the real environment, a check that was too easy, such as one that ran in an emulator or against a mock, before it calls the work done, unless the user is in a hurry. A rerun skipped in a hurry MUST appear in the "Not verified" list.

#### Scenario: A check that ran against a mock

- GIVEN a change whose payment call was tested only against a mock
- WHEN the agent verifies it and the user is not in a hurry
- THEN the agent reruns the check against the real service before calling the work done

#### Scenario: A rerun skipped in a hurry

- GIVEN the same change and a user in a hurry
- WHEN the agent skips the rerun
- THEN the report lists the unrun check under "Not verified"
