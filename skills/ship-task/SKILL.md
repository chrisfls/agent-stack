---
name: ship-task
description: Use when the user asks to ship a ticket, or a change that has no ticket.
disable-model-invocation: true
---

# Ship task

Ship a ticket through every branch it needs, each shipped as a slice with `chrisfls-agent-stack:ship-slice`. Without a ticket, the user's request takes its place, and branches take the project's name form for work without a ticket. PR mode is on only when the user asks for pull requests in this call, such as `ship-task pr`.

1. Read the ticket, its comments, and its existing branches and pull requests, with the tools the team's tracker skill names.
2. Plan the branches from the size of the code change, estimated from the ticket or the request.
   - Under 500 changed lines: one branch that holds the documents and the code, in one pull request.
   - 500 lines or more: a documents branch first, with the code branches stacked on it, each a slice that reviewers should see apart.
   - When the plan in the documents moves the estimate across 500 lines, plan again before any code.
3. Name each branch as the project's branch rule says.
4. With one branch, ship it with `ship-slice` in this thread, moving to its worktree as `chrisfls-agent-stack:stay-in-your-lane` says.
5. With several branches, start one thread per branch, as `references/several-branches.md` says.
