# Reference and task content, and shipping as mixed content

## Why

The repository skills for writing skills knew two types of skill: knowledge, and a workflow of numbered steps. A skill for a way of working, such as shipping a ticket, came out as a list of commands, which forces one path to each result.

The maintainer sorts skill content as Claude Code's documentation does. Reference content is the knowledge and patterns the agent follows. Task content is the steps of a procedure that is hard to automate, since one that is easy to automate is better as a script. The maintainer prefers reference, even for a skill the user starts as a command: the agent then plans the work itself and handles what nobody foresaw, though it may proceed less consistently, and it spends no time on steps a case does not need.

## What changes

- `writing-skills` sorts skill content into reference, task and mixed, prefers reference, and expects most task skills to be mixed, as long as their reference serves only their own task. Its new `references/skill-content.md` says when a procedure is better as a script, how to write a task as reference, and when to keep steps.
- `references/visibility-and-names.md` says that a skill is invoked by context or by command, and which content each kind mostly holds.
- `ship-task` and `ship-slice` are written as mixed content: their deliverables in order, each a to-do with what makes it done, then their rules. What they require stays the same.

## Impact

- Capability `shipping-process` is new. The requirements of `shipping-verification` still hold.
- Installed skills: `ship-task`, and `ship-slice` with its `references/demo-video.md`.
- Repository skill, which no spec covers: `writing-skills`.
