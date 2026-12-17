---
name: stay-in-your-lane
description: Use when starting a task, such as a fix to make and commit, before creating a branch, committing or pushing, or when work touches a branch or checkout other than your own.
user-invocable: false
disable-slash-command: true
---

# Stay in your lane

Each checkout belongs to the one thread working in it. Changing it from another thread breaks that thread's work without telling it.

- Keep each ticket's work in its own thread, or its own group of threads where the harness groups them, named after the ticket, as [[skill:harnesses]] says. Leave quick checks and small changes in the thread where the user asks for them.
  - When the user asks for a ticket's work in another thread, hand it to the ticket's thread, or start one when none exists, as [[skill:harnesses]] says.
- Edit, test, commit and push only in your own checkout, including through subagents.
  - Your own: the checkout your thread started in, or a worktree you created for this task.
- When [[skill:keep-work-pushed]] says to create a branch, put it in a checkout no other thread uses, so that other threads keep theirs, as [[skill:harnesses]] says for moving to a new worktree.
- When the branch you need is checked out by another thread, hand the work to that thread instead of doing it.
  - Find it: `git worktree list`, and the threads on that branch, found as [[skill:harnesses]] says for earlier sessions.
  - Hand it over as [[skill:harnesses]] says.
- [[skill:restack]] is the exception: it merges into other threads' branches in a temporary worktree, when its step 2 allows it.
- Before your final reply, stop the processes and VMs you started, and remove the worktrees and temporary files you created outside your checkout. Keep any that the user or a next step needs. Delete as `chrisfls-stack:safe-delete` says.
  - In your final reply, list each process, VM, worktree or temporary file you left in place, and why.
  - If the change shows in the running app, such as a page, a button or a flow, or the user has been checking the app themselves, assume they will want to test it by hand. Keep the app running and say how to reach it. If you already stopped it, ask in your reply whether to start it again.
