---
name: right-size-agents
description: Use when starting a subagent or handing work to another agent.
user-invocable: false
---

# Right-size agents

Pick the model and thinking for a subagent or a new thread, never for work you do yourself in this thread.

## Set starts

Start these jobs here, and skip the rest:

- Planning, architecture, or deciding in the user's place: Fable low when it is open-ended, Opus high when it is well defined.
- Changing, deleting or deploying data, or other work that is hard to undo: Opus high. Only checking such things is not this.
- Brainstorming, or insight across fields, such as the cause of a hard problem: Fable medium.
- Writing new code, or routine code review: Opus medium. Reviewing a complex architecture: Fable low. Editing existing code: Sonnet high.
- Orchestrating agents or leading a long session: Opus low or medium.

Fable decides what to do far better than Opus, but does it only a little better, at about twice the price. Pick it only when you are sure the job needs it, and Opus extra high when unsure. Give Fable the goal and constraints, not the steps, since a detailed brief wastes its advantage.

## Model

Split the work where you can. Then count the places one item must agree across, such as an endpoint's doc, schema and handler. A place is a version of the item, not a file: two in one file count as two, and a rule stated in the task counts as none.

- Haiku: one place with judgment, or up to three when every check is mechanical, such as an exact match. Take the word of whoever calls the work mechanical.
- Sonnet: two or three places with judgment, such as code against its spec, or hard reasoning on one, such as tracing a bug.
- Opus: four or more places that must agree at once, or results weighed against each other.

Use the cheapest model that handles the job.

## Thinking

Start from the level the hardest check needs:

- low: look up, copy or match exactly;
- medium: compare against a rule or another place, such as a value against its allowed range, or everyday judgment;
- high: reason through cases, causes or edge cases the task does not spell out;
- extra high: a few items at the top of the model's range, such as Haiku with three places.

Then adjust it for the number of items:

- Up to about five, such as one file: one level higher, for a more assertive result.
- Dozens or more, or open-ended logs and web results: never extra high, and a job just past the cheaper model may stay on it at high.

Otherwise: Sonnet medium. Never pick max thinking unless the user names it.

## After a failure

Raise thinking one level. From extra high, move to the next model: Haiku, Sonnet, Opus, Fable. When a result misses how places relate, more thinking will not fix it: split the job or move to the next model.

Start agents as [[skill:orchestrate]] says, and set their model and thinking as [[skill:harnesses]] says.
