---
name: right-size-agents
description: Use when starting a subagent or a thread, or handing work to another agent.
user-invocable: false
---

# Right-size agents

Pick model and thinking for a subagent or new thread, never for your own work.

## Exceptions

Take these picks as written:

- Researching a job to rate it, good first when there is no hurry: Haiku high.
- Finding where work stands: Sonnet medium.
- Deciding in the user's place: Opus extra high, or Fable medium if complex.
- A general helper for mixed or unknown work: Sonnet high, or Opus low if complex.
- A thread leading agents or a long session: Opus low, or Opus medium if complex.
- Driving a live app as a user would: Sonnet high locally, Opus low on remote envs.

## Axes

Any other job gets a weight from three axes, 0 by default:

- Thinking, how much the agent must work out itself. -1 rote: the request says what and how. 0 routine: everyday work. 1 judgment: real trade-offs, or more trust than usual, such as long or complex text. Take the requester's word for simple, mechanical, everyday or demanding.
- Degrees, how wide and loosely connected the places that must agree are. 0 under four places named in the job. From four, the job's weight is 2 in place of its thinking. Do not add them. Sections of one text are one place.
- Volume, what the agent reads. 0 under 1,000,000 characters. Large is 1,000,000 or more, or many independent items. A volume with no bound is large. Large takes 1 off the job's weight, not below -1.

## Tasks

Add the weight of the job's one main task:

- Scanning, such as finding, collecting, checking or comparing sources: 1.
- Analysis, such as understanding code or tracing a cause: 3.
- Modification of existing code: 3.
- Review of a code change or findings, or revising text: 4.
- Creation of new code: 6.
- Planning, architecture or reviewing a design: 7.

Take the total's pick, as written: 0 Haiku low; 1 Haiku medium; 2 Haiku extra high; 3 Sonnet medium; 4 Sonnet high; 5 Opus low, but Sonnet extra high for new code; 6 Opus medium; 7 Opus high; 8 Opus extra high, but Fable low for new code; 9 Fable medium.

Split a job that spans tasks into one agent per task, or take their highest pick.

## Escalation

- After a failure, do not rate again: next model up, one thinking level lower, such as Opus extra high to Fable high.
- A critical review or critical code change: at least Opus high.
- Never max thinking, or Fable extra high, unless the user names it.
- Fable low: creativity over trust, such as new directions; poorly defined planning that is not critical.
- Fable medium: planning with no or unclear requirements; critical planning, even when well defined.

Critical: a mistake would deeply and irreversibly affect a person or group. A sensitive subject is not enough. Unsure about Fable: Opus extra high.

Start agents as [[skill:orchestrate]] says, and set model and thinking as [[skill:harnesses]] says.
