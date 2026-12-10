---
name: address-ticket-comments
description: Use when the user asks to address the comments on a ticket.
disable-model-invocation: true
metadata:
  index: engineering-rules-of-thumb
---

# Address ticket comments

The team's own rules for its issue tracker win over this skill.

1. Read the ticket: its description, its state, its linked pull requests, and every comment with its author and date.
2. List the comments that wait on the user: a question, a request or a report for them or for the ticket's assignee, with no later answer from either.
   - Skip comments from bots and integrations, such as a linked pull request's status.
3. Decide each one on its merits, as `agent-stack:address-reviews` says.
4. Do the work. For code, push with `agent-stack:keep-work-pushed`.
5. Answer each in its thread, where the tracker has threads, with a reply or a reaction, as `agent-stack:know-your-audience` says for a ticket comment, and get approval as `agent-stack:ask-before-messaging` says.
6. Change the ticket's state or assignee only when the user asks, because both notify people.
7. Report each comment you answered and each you left, and whom it waits on.
