# Skill types

Each skill is one of four types, so that each use loads only what it needs. An index skill, which only points to other skills, has none. Split a draft that mixes two types, unless every use needs both parts.

## Knowledge

How something works, or why it was made as it is, such as how each harness starts an agent or opens a pull request, in `harnesses`.

- One subject, with no steps.

## Rules

What to do or avoid when a situation comes up, such as before a message reaches people, in `ask-before-notifying`. A mode is a set of rules the user turns on, such as `hurry-mode`.

- One concern, with no steps or deliverables.

## Workflow

A procedure: the ordered steps of one task, which the agent carries out with its tools, such as rebuilding a stack of branches, in `restack`. The steps are the point: the agent needs to be told how.

- Write a workflow instead of a script only when the task needs an agent, because a script costs nothing to load and does the same thing every time. A task needs one when:
  - finishing it takes judgment, such as deciding what a failure means;
  - it varies so much that a script would keep breaking;
  - or a step needs a tool only the agent can reach, such as an MCP server.
- Number the steps, and write each as the action to take.

## Process

The deliverables of a way of working and the rules it must respect, such as shipping a ticket, in `ship-task`. It describes the bureaucracy, not how to do the core of the work, which it leaves to the agent.

- List the deliverables. Say which come in order, which can run in parallel and which have no order.
- For each, state what makes it done, such as an approval or a passing check, not how to produce it.
- Give a way to get there only as a hint the agent may take or leave.
- Name a skill that can help as available, such as "`[[skill:<name>]]` has the template for the body". The agent loads it when it needs it.
- Name a skill as binding when its way is required, such as "opened as `[[skill:ask-before-notifying]]` says": a rules skill that applies, or a skill whose way alone works, such as how the harness opens a pull request.
- Prescribe an action only when just one way works, or agents have shown a way that fails, such as the format of a line that another agent reads.

## Workflow or process

A workflow teaches one task. A process describes the bureaucracy around work that it does not teach.

- When the agent must be told how to do the task itself, write a workflow, even when the task takes judgment.
- When the agent knows how to do the work, and needs only what to deliver and the rules to respect, write a process. It names the workflows that can help, and never copies their steps.
- When no step takes judgment, write neither: write a script, as "Workflow" says.

## Every type

- Where a skill needs what another skill or file holds, it names that skill or file instead of repeating it.
- A workflow or a process is hidden or a command, as `visibility-and-names.md` says, so it costs no context until the user starts it or a skill names it.
