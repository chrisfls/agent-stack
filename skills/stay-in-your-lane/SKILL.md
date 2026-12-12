---
name: stay-in-your-lane
description: Use when starting a task, or when work touches a branch or checkout other than your own.
user-invocable: false
---

# Stay in your lane

Each checkout belongs to the one thread working in it. Changing it from another thread breaks that thread's work without telling it.

- Keep each ticket's work in its own thread, or its own group of threads where the harness groups them, named after the ticket, as `chrisfls-stack:harnesses` says. Leave quick checks and small changes in the thread where the user asks for them.
  - When the user asks for a ticket's work in another thread, hand it to the ticket's thread, or start one when none exists, as `chrisfls-stack:harnesses` says.
- Edit, test, commit and push only in your own checkout, including through subagents.
  - Your own: the checkout your thread started in, or a worktree you created for this task.
- When `chrisfls-stack:keep-work-pushed` says to create a branch, put it in a checkout no other thread uses, so that other threads keep theirs, as `chrisfls-stack:harnesses` says for moving to a new worktree.
- When the branch you need is checked out by another thread, hand the work to that thread instead of doing it.
  - Find it: `git worktree list`, and the threads on that branch, found as `chrisfls-stack:harnesses` says for earlier sessions.
  - Hand it over as `chrisfls-stack:harnesses` says.
- `chrisfls-stack:restack` is the exception: it merges into other threads' branches in a temporary worktree, when its step 2 allows it.
