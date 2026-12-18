# debugging Specification

## Purpose

How the `no-guesswork` skill has an agent find the cause of a failure.

## Requirements

### Requirement: A reproduction shows the reported signal

The `no-guesswork` skill SHALL count a reproduction only when it shows the same signal as the reports, such as the same error or packet sequence, and not only the same symptom.

#### Scenario: A reproduction matches the symptom only

- GIVEN reported hangs with a given packet sequence, and a reproduction that hangs with a different one
- WHEN the agent decides whether it has reproduced the failure
- THEN it says the reproduction shows a different bug, and keeps looking

### Requirement: Causes are told apart against a control

The `no-guesswork` skill SHALL have the agent prefer a fact that only one candidate cause explains, and compare with a control, such as the same requests with the new flag off, keeping only the facts that differ from it.

#### Scenario: Timeouts started with a new flag

- GIVEN upload timeouts that started when a flag was turned on, three candidate causes, and a p99 that rose
- WHEN the agent plans how to find the cause
- THEN it compares the same uploads with the flag off, and looks for a fact that only one cause explains, instead of the p99
