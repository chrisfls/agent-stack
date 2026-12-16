# Skill types

Each skill is one of three types. Split a draft that mixes them, so that each use loads only what it needs.

## Knowledge

How something works, or why it was made as it is, such as a convention or the history of a design.

- One subject, and no steps.

## Workflow

A procedure: the steps of one task, which the agent carries out in order with its tools, such as rotating a key.

- Write a workflow instead of a script only when the task needs an agent, because a script costs nothing to load and does the same thing every time. A task needs one when:
  - finishing it takes judgment, such as deciding what a failure means;
  - it varies so much that a script would keep breaking;
  - or a step needs a tool only the agent can reach, such as an MCP server.
- Number the steps, and write each as the action to take.

## Process

The deliverables a way of working must produce, and the rules they must meet, such as a pull request with the plan before one with the code. It describes the process to respect, not how to act within it, and leaves the core of the work to the agent.

- List the deliverables. Say which come in order, which can run in parallel and which have no order.
- For each, state what makes it done, such as an approval or a passing check, not how to produce it.
- Give a way to get there only as a hint the agent may take or leave.
- Name a skill that can help with a deliverable as available, never as a step to run, such as "`[[skill:<name>]]` has the template for the body". The agent loads it when it needs it.
- Prescribe an action only when just one way works, or agents have shown a way that fails.

## Every type

- Where a skill needs what another skill or file holds, it names that skill or file instead of repeating it.
- A workflow or a process is hidden or a command, as `visibility-and-names.md` says, so it costs no context until the user starts it or a skill names it.
