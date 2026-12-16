---
name: ship-task
description: Use when the user asks to ship a ticket, or a change that has no ticket.
disable-model-invocation: true
metadata:
  index: engineering
  index-trigger: when shipping a ticket or a change
---

# Ship task

Shipping a ticket delivers every branch it needs, each a slice as [[skill:ship-slice]] defines. Without a ticket, the user's request takes its place, and branches take the project's name form for work without a ticket. How to build each slice is left to the agent that ships it.

- The `pr` flag is as [[skill:ship-slice]] defines it, such as `ship-task pr`.

## Deliverables

In this order:

1. Feedback answered: the feedback on the ticket and its open pull requests is addressed as [[skill:address-reviews]] says, before new work starts. With no branch left to ship, the report comes next.
2. A branch plan, sized by the code change the ticket or request implies:
   - Under 500 changed lines: one branch, with the documents and the code in one pull request.
   - 500 lines or more: a documents branch first, then code branches, each a slice that reviewers should see apart. Each code branch is based on the documents branch, or on the code branch whose code it needs.
   - Each branch is named as the project's branch rule says.
   - When the plan in the documents moves the estimate across 500 lines, the plan is redone before any code.
3. With several branches, the user's approval of the plan, with each branch's slice and base, before any branch starts.
4. Every branch shipped, meeting [[skill:ship-slice]]'s deliverables, with the `pr` flag when it is set. Branches with the same base ship at the same time, once their base has pushed.
5. A report, branch by branch, once the checks of its pull requests, if any, have finished, waited for as [[skill:harnesses]] says.

## Rules

- This thread is named after the ticket, as [[skill:harnesses]] says.
- Each branch is worked in its own worktree, as `chrisfls-stack:stay-in-your-lane` says.
- One branch ships in this thread, without addressing its feedback again.
- Several branches: one agent per branch, in a new worktree created from its base, as [[skill:harnesses]] says. Its brief says to ship the branch as [[skill:ship-slice]] says, and gives the ticket or request, its slice, its base, the user's decisions and whether the `pr` flag is set, because the agent does not see this conversation. Its last line gives its state.

## Hints

- [[skill:resume-work]] finds where earlier work stopped.
