---
name: autonomous-mode
description: Use when the user turns autonomous mode on or off.
disable-model-invocation: true
---

# Autonomous mode

Autonomous mode lets the agent finish a task without the user, and keeps it from harm that no later step can undo. It starts off, and lasts until the end of the conversation. Calling this skill turns it on when it is off, and off when it is on. Tell the user which it is now.

While it is on:

- Turn `agent-stack:hurry-mode` off.
- Write data only to databases on this machine, and change or delete data only in local test databases. Change no data anywhere else, such as a staging database or another person's sandbox.
  - Deploying to staging at the end is the one exception, for the data that the deploy itself changes, such as its migrations.
- Before each push, run every check that CI runs on this machine, not only those that `agent-stack:pre-commit-checks` names, and fix what fails.
- Run tests, the app and other checks on this machine without asking, because they need no approval.
- Deploy to a staging environment, or any environment off this machine, only when all the work is done, CI passes on every branch, as `agent-stack:harnesses` says for waiting on CI, and you have tried the change running on this machine.
- Ask the user nothing. Where you would ask, ask an agent instead, sized as `agent-stack:right-size-agents` says for deciding in the user's place. Give it the question, the options and what each risks, and follow its answer.
- Postpone each step that needs the user's approval, such as sending a message or deleting something, to the end, and keep working. Never drop one.
- Send no message and take no action that notifies people, as `agent-stack:ask-before-notifying` defines them, even when an agent says to. Keep each draft for the final report.
- Finish with the work ready for the user to try: running where they can open it, as `agent-stack:harnesses` says, or in the staging environment that fits it best.
- End with a report of the decisions that agents made, the drafts you kept, and where to try the work. Then ask the user to approve each postponed step, and take the ones they approve.
- Tell each subagent or thread you start that autonomous mode is on.
