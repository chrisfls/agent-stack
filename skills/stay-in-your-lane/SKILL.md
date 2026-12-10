---
name: stay-in-your-lane
description: Use when starting a task, or when work touches a branch or checkout other than your own.
---

# Stay in your lane

Each checkout belongs to the one thread working in it. Changing it from another thread breaks that thread's work without telling it.

- Edit, test, commit and push only in your own checkout, including through subagents.
  - Your own: the checkout your thread started in, or a worktree you created for this task.
- When `agent-stack:keep-work-pushed` says to create a branch, put it in a new worktree, so that other threads keep their checkouts.
  - T3 Code: `t3_worktree_handoff`.
- When the branch you need is checked out in another worktree, hand the work to the thread there instead of doing it.
  - Find it: `git worktree list`.
  - T3 Code: find the thread with `t3_thread_search`, and send it a self-contained brief with `t3_thread_send`.
  - Otherwise, ask the user to pass it on.
- `agent-stack:restack` is the exception: it merges into other threads' branches in a temporary worktree, when its step 2 allows it.
