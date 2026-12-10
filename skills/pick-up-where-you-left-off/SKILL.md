---
name: pick-up-where-you-left-off
description: Use when starting work on a ticket or request that may have started before, such as a repeated call to ship it, or a request to continue it.
disable-model-invocation: true
user-invocable: false
metadata:
  index: engineering-rules-of-thumb
---

# Pick up where you left off

The user may start the same work more than once, in this thread or another. Find how far it got before doing anything, and continue from there instead of starting over.

- Read every source that can show progress:
  - Branches, local and remote, that name the ticket or the change, with their commits and whether they are pushed, and the worktrees that hold them: `git branch -a`, `git worktree list`.
  - Their pull requests, with their state and the feedback that waits on them, as `agent-stack:status-report` says.
  - The ticket's state, assignee and comments, with the team's issue tracker tools.
  - Earlier agent sessions on the same ticket or branch, found as `agent-stack:harnesses` says.
  - The agent's memory and the user's notes, such as daily notes, when a tool can search them.
- Name the last step that each source shows done, such as a plan written, a branch pushed or a pull request open. Continue from the first step after it.
- When the sources disagree, trust the newest, and say what each one shows.
- When you cannot tell where the work stopped, ask the user, with what you found.
- Tell the user in one line where you resume, and what showed it.
