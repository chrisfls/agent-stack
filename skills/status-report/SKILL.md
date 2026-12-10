---
name: status-report
description: Use when the user asks for the status of their work, such as their pull requests and tickets, or for the feedback that waits on them.
disable-model-invocation: true
metadata:
  index: engineering-rules-of-thumb
---

# Status report

Report the state of the user's pull requests and tickets, and the feedback that waits on them. Change nothing, and send nothing.

1. Collect the work. From a ticket, add its open pull requests. From a pull request, add its ticket.
   - With nothing named, take the current branch's pull request and its ticket. When the user asks about all their work, take their open pull requests and their tickets.
2. For each pull request, read its state and the feedback that waits on the user.
   - State: `gh pr view <number> --json url,title,state,isDraft,mergeable,reviewDecision,statusCheckRollup,baseRefName`.
   - Review threads: `gh api graphql` on `reviewThreads`, with `isResolved` and each thread's comments. A thread waits on the user when it is unresolved and its last comment is neither the user's nor yours.
   - Comments and review bodies, which hold feedback outside threads: `gh pr view <number> --json comments,reviews`. One waits on the user when nothing from the user or you came after it.
3. For each ticket, read its description, state, assignee and every comment, with the team's issue tracker tools. A comment waits on the user when it asks, requests or reports something to them or to the assignee, with no later answer from either.
4. Keep the feedback of people and of bots, and mark which is which. Leave out a bot's status updates, such as a linked pull request's state.
5. Report by ticket, with its pull requests under it.
   - One line of state for each: a pull request's draft or ready state, checks, review decision and whether it can merge; a ticket's state and assignee.
   - Then each item that waits on the user, with its link, its author, and the skill that addresses it: `agent-stack:address-reviews` for a pull request, `agent-stack:address-ticket-comments` for a ticket, or `agent-stack:address-feedback` for a ticket and its pull requests together.
