---
name: divide-and-conquer
description: Use when planning the branches of a ticket or a large change.
disable-model-invocation: true
---

# Divide and conquer

Split the work into branches, and give each its own worktree and thread, which takes it through `chrisfls-agent-stack:see-it-through`.

1. Plan the branches from the size of the code change, estimated from the ticket or the request.
   - Under 500 changed lines: one branch that holds the documents and the code, in one pull request.
   - 500 lines or more: a documents branch first, with the code branches stacked on it, each a part that reviewers should see apart.
   - When the plan in the documents moves the estimate across 500 lines, plan again before any code.
2. Name each branch as the project's branch rule says.
3. With one branch, see it through in this thread, moving to its worktree as `chrisfls-agent-stack:stay-in-your-lane` says. The rest of these steps are for several branches.
4. Show the user the plan, with each branch's part and base, and wait for approval, because it starts one agent per branch.
5. For each branch, lowest first, create its worktree from its base and start a thread there, once the branch below has pushed. Brief it with the ticket or request, its part, its base, the user's decisions, and whether PR mode is on.
   - T3 Code: `create_threads`, with a worktree on the branch.
   - Amp: `create_thread` with a worktree, on a runner.
6. Collect each thread's last line, and report branch by branch.
