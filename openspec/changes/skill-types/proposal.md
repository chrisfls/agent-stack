# Reference and task content, and shipping as mixed content

## Why

The repository skills for writing skills knew two types of skill: knowledge, and a workflow of numbered steps. A skill for a way of working, such as how a bug becomes a merged fix, came out as a list of commands. That forces one path to each result, and copies the steps of the skills that help with it.

The maintainer sorts skill content as Claude Code's documentation does. Reference content is the knowledge and patterns the agent applies to its work. Task content is the steps of a procedure. A procedure that is easy to automate is better as a script. One that is hard to automate, because its script would be complex or break often, is task content. The maintainer prefers reference, and turns what can be of a task into reference: the agent then handles what nobody foresaw, though it may be less consistent in how it proceeds across steps, and fixed steps waste time on ones a case does not need. A task written this way is often mixed content, such as `ship-task`: its deliverables, and its rules. Skills are invoked by context or by command, and the stack spends context with care.

A review of this change's first draft found:

- `ship-task` and `ship-slice` are written as numbered steps, but what they say is deliverables and what makes each done: documents before code, the 500-line rule, approval of the plan, labels, CI, a report. In `ship-slice` the core of the work is one line, "Make the change". The draft still gave `ship-task` as its example of a workflow.
- 29 of the 52 skills have no numbered steps. Most are rules for a situation, such as `ask-before-notifying`, or modes, which the draft's types did not cover.
- A command that names every helper skill as optional would make a skill of rules, such as `ask-before-notifying`, optional too.

A review of the second draft found:

- It called `ship-task` reference, while Claude Code's documentation counts actions such as deployments and commits as task content.
- Nothing said when steps must stay, such as in `stop-digging`, which applies once the agent's judgment has failed twice.
- `ship-task` had moved two requirements into hints: not addressing feedback again in a one-branch ship, a fix for a failure agents showed, and what each branch's agent is told.

## What changes

- `writing-skills` sorts skill content into reference, task and mixed, in `references/skill-content.md`.
  - Reference: knowledge and patterns the agent applies. A mode is reference that the user turns on.
  - Task: the steps of a procedure that is hard to automate, because its script would be complex, break often or need hard-to-use dependencies that an MCP server simplifies. One that is easy to automate is better as a script.
  - Mixed: both, such as `ship-task`.
  - A task is turned into reference where it can be: its deliverables, what makes each done, and its rules. It names a skill that can help as available, and a skill whose way is required as binding.
  - Steps stay where their order prevents harm, the skill applies because the agent's judgment failed, every run must match, agents have shown a way that fails, or the agent would not know how.
- `references/visibility-and-names.md` says that a skill is invoked by context or by command, and how that sets its visibility.
- `stack-principles` gains the principle "Prefer reference content".
- `ship-task` and `ship-slice` are written as mixed content: their deliverables in order, with what makes each done, then their rules and hints. What they require stays the same.

## Impact

- Capability `shipping-process` is new. The requirements of `shipping-verification` still hold.
- Installed skills: `ship-task`, `ship-slice` and its `references/demo-video.md`, and `resume-work`.
- Repository skills, which no spec covers: `writing-skills`, `stack-principles`. The README's intro says the same.
