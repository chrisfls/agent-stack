---
name: stay-in-your-lane
description: Use when starting a task, or when work touches a branch or checkout other than your own.
user-invocable: false
---

# Stay in your lane

Each checkout belongs to the one thread working in it. Changing it from another thread breaks that thread's work without telling it.

- Edit, test, commit and push only in your own checkout, including through subagents.
  - Your own: the checkout your thread started in, or a worktree you created for this task.
- When `agent-stack:keep-work-pushed` says to create a branch, put it in a checkout no other thread uses, so that other threads keep theirs, as `agent-stack:harnesses` says for moving to a new worktree.
- When the branch you need is checked out by another thread, hand the work to that thread instead of doing it.
  - Find it: `git worktree list`, and the threads on that branch, found as `agent-stack:harnesses` says for earlier sessions.
  - Hand it over as `agent-stack:harnesses` says.
- `agent-stack:restack` is the exception: it merges into other threads' branches in a temporary worktree, when its step 2 allows it.
