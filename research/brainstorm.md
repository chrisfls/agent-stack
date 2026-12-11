# Research for brainstorm

The reasoning behind `skills/brainstorm`, and where its ideas come from. No skill names this file, so agents do not load it.

## Sources

- superpowers' `brainstorming` skill, by Jesse Vincent, MIT licensed, version 7.0.2, at commit 22f0b463e7a5e579904dd6211a520321035526f7: https://github.com/obra/superpowers/blob/22f0b463e7a5e579904dd6211a520321035526f7/skills/brainstorming/SKILL.md
  - `brainstorm` takes its ideas, in the stack's own words, without copying its text, so it carries no license file.

## Reasoning

### Kept

- Read what the request points at before asking, so that no question asks what the project already answers.
- Open questions, one at a time, until the agent knows what the user wants and why. Asking only what would change the result keeps the conversation short.
- Two or three approaches with their trade-offs and a recommendation, because a single proposal hides the choice from the user.
- Playing the design back in small parts, each open to correction, and marking the agent's own fill-ins as proposals, so that the user never approves a default they did not hear.
- No building before the user approves the design.

### Dropped

- The mandatory design document, its fixed location and the subagent check of it. A design agreed in the conversation is enough for most work, and the user can ask for a document.
- The visual companion, a browser tab for mockups. It needs a server and named tools, and the stack keeps skills free of harness specifics.
- The hard gate on every creative task and the automatic trigger. `brainstorm` is a command the user calls by hand, so the user decides when the conversation is worth it.
- Sizing the work, spikes, red-flag tables and the handoff to another plugin's planning skill. They add length that a short skill does not need, or name skills outside the stack.
- Restating the request, which `restate` covers.
