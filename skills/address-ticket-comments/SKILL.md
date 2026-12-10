---
name: address-ticket-comments
description: Use when the user asks to address the comments on a ticket.
disable-model-invocation: true
---

# Address ticket comments

The team's own rules for its issue tracker win over this skill.

1. Read the ticket: its description, its state, its linked pull requests, and every comment with its author and date.
2. List the comments that wait on the user: a question, a request or a report for them or for the ticket's assignee, with no later answer from either.
   - Skip comments from bots and integrations, such as a linked pull request's status.
3. Decide each one on its merits: do it, disagree, or answer. Who wrote it does not change the decision.
4. Do the work. For code, push with `chrisfls-agent-stack:keep-work-pushed`.
5. Reply to each in its thread, where the tracker has threads, and get approval, as `chrisfls-agent-stack:ask-before-messaging` says. Say what changed and where the reader can see it.
   - "Done, it's available for testing on staging again."
   - A link to the pull request that holds the change.
6. Change the ticket's state or assignee only when the user asks, because both notify people.
7. Report each comment you answered and each you left, and whom it waits on.
