---
name: ship-task
description: Use when the user asks to ship a ticket, or a change that has no ticket.
disable-model-invocation: true
---

# Ship task

Ship a ticket through every branch it needs, each shipped as a slice with `agent-stack:ship-slice`. Without a ticket, the user's request takes its place, and branches take the project's name form for work without a ticket.

- PR mode is on only when the user asks for pull requests in this call.
  - `ship-task pr`

1. Read the ticket, its comments, and its existing branches and pull requests, with the team's issue tracker tools.
2. Plan the branches from the size of the code change, estimated from the ticket or the request.
   - Under 500 changed lines: one branch that holds the documents and the code, in one pull request.
   - 500 lines or more: a documents branch first, then code branches, each a slice that reviewers should see apart. Base each code branch on the documents branch, or on the code branch whose code it needs.
   - When the plan in the documents moves the estimate across 500 lines, plan again before any code.
3. Name each branch as the project's branch rule says.
4. With one branch, ship it with `ship-slice` in this thread, moving to its worktree as `agent-stack:stay-in-your-lane` says. The rest of these steps are for several branches.
5. Show the user the plan, with each branch's slice and base, and wait for approval, because it starts one agent per branch.
6. For each branch, create its worktree from its base and start a thread there as soon as its base has pushed, so that branches with the same base run at the same time. Brief it to follow `agent-stack:ship-slice`, with the ticket or request, its slice, its base, the user's decisions, and whether PR mode and rush mode are on.
   - T3 Code: `create_threads`, with a worktree on the branch.
   - Amp: `create_thread` with a worktree, on a runner.
7. Collect each thread's last line, and report branch by branch.
