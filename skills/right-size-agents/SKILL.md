---
name: right-size-agents
description: Use when starting a subagent or a thread, or handing work to another agent.
user-invocable: false
disable-slash-command: true
---

# Right-size agents

Pick model and thinking for a subagent or new thread, never for your own work. Start agents as [[skill:orchestrate]] says.

## Models

Picks name Anthropic's models. Elsewhere, take the newest of the family in the same place, at the same thinking:

- Anthropic: Haiku, Sonnet, Opus, Fable.
- OpenAI: Luna, Terra, Sol, Astra.
- Google: only Hydrogen and Neon. Hydrogen for Haiku, and for Sonnet at medium thinking or less; Neon for the rest. Never Argon, Carbon or an older Google model.

Read [[skill:harnesses]] for the exact values to pass.

## Exceptions, as written

- Researching a job to rate it, good first when in no hurry: Haiku high.
- Finding where work stands: Sonnet medium.
- Deciding in the user's place: Opus extra high, or Fable medium if complex.
- A general helper for mixed or unknown work: Sonnet high, or Opus low if complex.
- A thread leading agents or a long session: Opus low, or medium if complex.
- Driving a live app like a user: Sonnet high locally, Opus low remotely.

## Axes

Weigh other jobs on three axes, 0 by default:

- Thinking: -1 rote, the request says what and how; 1 judgment, real trade-offs or more trust than usual, such as long or complex text. Take the requester's word for simple, mechanical, everyday or demanding.
- Degrees: four or more places named in the job that must agree make its weight 2 in place of thinking, not added. Sections of one text are one place.
- Volume: from 1,000,000 characters read, many independent items or no bound, take 1 off, not below -1.

## Tasks

Add the weight of its one main task:

- Scanning, such as finding, collecting, checking or comparing sources: 1.
- Analysis, such as understanding code or tracing a cause: 3.
- Changing existing code: 3.
- Reviewing a code change or findings, or revising text: 4.
- Writing new code: 6.
- Planning, architecture or reviewing a design: 7.

By total, as written: 0 Haiku low; 1 Haiku medium; 2 Haiku extra high; 3 Sonnet medium; 4 Sonnet high; 5 Opus low, but Sonnet extra high for new code; 6 Opus medium; 7 Opus high; 8 Opus extra high, but Fable low for new code; 9 Fable medium.

Split a job spanning tasks into one agent each, or take their highest pick.

## Escalation

- After a failure, don't rate again: one model up, one thinking level down, such as Opus extra high to Fable high.
- A critical review or code change: at least Opus high.
- Never max thinking, or Fable extra high, unless the user names it.
- Fable low: creativity over trust, such as new directions, or vague planning that is not critical.
- Fable medium: planning with no or unclear requirements, or critical planning.

Critical: a mistake would deeply and irreversibly affect a person or group, not just a sensitive subject. Unsure about Fable: Opus extra high.
