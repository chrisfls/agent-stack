---
name: ship-task
description: Use when the user asks to ship a ticket, or a change that has no ticket.
disable-model-invocation: true
metadata:
  index: engineering-rules-of-thumb
  index-trigger: when asked to ship a ticket or a change
---

# Ship task

Ship a ticket through every branch it needs, each shipped as a slice with `agent-stack:ship-slice`. Without a ticket, the user's request takes its place, and branches take the project's name form for work without a ticket.

- The `pr` flag is as `agent-stack:ship-slice` defines it, such as `ship-task pr`.

1. Find where the work stopped, as `agent-stack:resume-work` says, and continue from the first step not done. Name this thread after the ticket, as `agent-stack:harnesses` says.
   - When pull requests of the ticket are open, the user is calling again to ship what they hold: address their feedback first, with `agent-stack:address-reviews`. Then go on with the branches not shipped yet, or report when none are left.
2. Plan the branches from the size of the code change, estimated from the ticket or the request.
   - Under 500 changed lines: one branch that holds the documents and the code, in one pull request.
   - 500 lines or more: a documents branch first, then code branches, each a slice that reviewers should see apart. Base each code branch on the documents branch, or on the code branch whose code it needs.
   - When the plan in the documents moves the estimate across 500 lines, plan again before any code.
3. Name each branch as the project's branch rule says.
4. With one branch, ship it with `ship-slice` in this thread, with the `pr` flag when it is set, moving to its worktree as `agent-stack:stay-in-your-lane` says, and skip the feedback that step 1 already addressed. The rest of these steps are for several branches.
5. Show the user the plan, with each branch's slice and base, and wait for approval, because it starts one agent per branch.
6. For each branch, start an agent on it in a new worktree created from its base, as `agent-stack:harnesses` says, as soon as its base has pushed, so that branches with the same base run at the same time. Brief it to follow `agent-stack:ship-slice`, with the ticket or request, its slice, its base, the user's decisions, and whether the `pr` flag is set.
7. Collect each agent's last line. When one ended before its checks finished, wait for CI on its pull request, as `agent-stack:harnesses` says. Then report branch by branch.
