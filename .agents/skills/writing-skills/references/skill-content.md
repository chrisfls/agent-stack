# Skill content

A skill holds reference content, task content or both. Prefer reference, and turn what you can of a task into it, for the reasons the `stack-principles` repository skill gives.

## Reference

Knowledge and patterns the agent applies to the work at hand, such as how each harness opens a pull request, in `harnesses`, or what to check before a message reaches people, in `ask-before-notifying`.

- One subject or concern, with no steps.
- A mode is reference that the user turns on, such as `hurry-mode`.

## Task

The steps of one procedure, which the agent carries out with its tools, such as rebuilding a stack of branches, in `restack`.

- Write task content only for a procedure that is hard to automate:
  - it takes judgment, such as deciding what a failure means;
  - it varies so much that a script for it would be complex or keep breaking;
  - or a script for it would need dependencies that are hard to use, which an MCP server the agent can call simplifies, such as a service's API client and its sign-in.
- A procedure that is easy to automate is better as a script, which a skill tells the agent to run. Its code costs no context, only its output, and it does the same thing every time.
- Number the steps, and write each as the action to take. Move a run of steps that needs no judgment into a script.

## Turning a task into reference

Write as reference what you can of a task, even a command: what the work must deliver, and the principles and rules it must respect. The result is often mixed content, such as shipping a ticket, in `ship-task`: its deliverables in order, and its rules.

- List the deliverables. Say which come in order, which can run in parallel and which have no order.
- For each, state what makes it done, such as an approval or a passing check, not how to produce it.
- Give a way to get there only as a hint the agent may take or leave.
- Name a skill that can help as available, such as "`[[skill:<name>]]` has the template for the body". The agent loads it when it needs it.
- Name a skill as binding when its way is required, such as "opened as `[[skill:ask-before-notifying]]` says".
- Prescribe an action, or keep a step, only where "When to keep steps" says.
- Name a task skill that does part of the work, such as `restack`, and never copy its steps.

## When to keep steps

Keep numbered steps, even where the agent could plan the work, when:

- their order prevents harm that no later step undoes, such as checking a branch before deleting it;
- the skill applies because the agent's own judgment has failed, such as `stop-digging`;
- every run must give the same result, such as a line that another agent reads;
- agents have shown a way that fails, such as addressing the same feedback twice;
- or the agent would not know how, such as the merge flags and retargeting in `restack`.

## Mixed content

A skill can hold both, such as `ship-task`, when every use needs both. Otherwise split it, so that each load reads only what it needs. An index skill, which only points to other skills, holds neither.

## Every skill

- Where a skill needs what another skill or file holds, it names that skill or file instead of repeating it.
- Whether a skill is invoked by context or by command decides its visibility, as `visibility-and-names.md` says.
