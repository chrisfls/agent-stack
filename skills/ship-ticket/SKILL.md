---
name: ship-ticket
description: Use when the user asks to ship a ticket, or a change that has no ticket.
disable-model-invocation: true
---

# Ship ticket

Ship a ticket through every branch it needs. Without a ticket, the user's request takes its place, and branches take the project's name form for work without a ticket.

1. Read the ticket, its comments, and its existing branches and pull requests, with the tools the team's tracker skill names.
2. Plan the branches and start them with `chrisfls-agent-stack:divide-and-conquer`.
3. Keep PR mode off, unless the user asks for pull requests or `chrisfls-agent-stack:pr-mode` is on.
