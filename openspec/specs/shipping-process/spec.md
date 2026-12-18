# shipping-process Specification

## Purpose

How the shipping skills describe the way from a ticket or request to pushed branches and pull requests: what each stage must deliver and the rules it respects, with how to build the change left to the agent.

## Requirements

### Requirement: Shipping states deliverables, not steps

The `ship-task` and `ship-slice` skills SHALL state what each stage of shipping must deliver, in which order, and what makes each deliverable done, each written as a to-do, and SHALL leave how to produce the change to the agent. They MUST name a skill whose way is required, such as `ask-before-notifying`, as binding.

#### Scenario: Reading a shipping skill

- GIVEN `ship-task` or `ship-slice`
- WHEN a reader lists what it asks for
- THEN each item is a to-do that opens with a verb and says what makes it done, in a stated order
- AND a command appears only as an example, or where only one form works, such as the line another thread reads

#### Scenario: A large ticket

- GIVEN a ticket whose change is estimated at 800 changed lines
- WHEN the agent plans it with `ship-task`
- THEN the plan puts a documents branch before the code branches
- AND the agent waits for the user's approval of the plan before it starts an agent per branch

#### Scenario: A slice that opens a pull request

- GIVEN `ship-slice` with the `pr` flag
- WHEN the agent opens the slice's pull request
- THEN it opens it as `ask-before-notifying` says, as a draft that notifies no one the user did not ask for
