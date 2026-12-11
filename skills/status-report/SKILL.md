---
name: status-report
description: Use when the user asks for the status of their work, such as their pull requests and tickets, or for the feedback that waits on them.
disable-model-invocation: true
metadata:
  index: engineering-rules-of-thumb
  index-trigger: when asked for the status of the user's work
---

# Status report

Report the state of the user's pull requests and tickets, and the feedback that waits on them. Change nothing, and send nothing.

## Scopes

The user, or the skill that runs this one, can name a scope. Without one, read every scope.

- `ticket`: reads each ticket's state, and its comments that wait on the user
- `pr`: reads each pull request's state, and its feedback from people and bots that waits on the user
- `pr-humans`: the same, with feedback from people only
- `pr-bots`: the same, with feedback from bots only

- `status-report pr-bots 1234`

## Steps

1. Collect the work. From a ticket, add its open pull requests. From a pull request, add its ticket.
   - With nothing named, take the current branch's pull request and its ticket. When the user asks about all their work, take their open pull requests and their tickets.
2. For each pull request in scope, read its state.
   - `gh pr view <number> --json url,title,state,isDraft,mergeable,reviewDecision,statusCheckRollup,baseRefName,headRefOid`
3. Read its feedback in scope, from every place where people and bots leave it.
   - Review threads: `gh api graphql` on `reviewThreads`, with `isResolved` and each thread's comments. A thread waits on the user when it is unresolved and its last comment is neither the user's nor yours.
   - Review bodies and top-level comments: `gh pr view <number> --json comments,reviews`. One from a person waits on the user when nothing from the user or you came after it.
   - A bot's review body or comment can hold findings that have no thread, such as an architecture review, or findings outside the diff. They wait on the user until a later run of the bot drops them, or the user declines them. Say when commits came after that run, because they may have fixed some.
     - A bot that posts a new comment on each run and minimizes the old ones: read only the newest one not minimized.
     - A bot that edits one comment on each run: read its latest text.
   - The pull request's body, where a bot may write findings in a section that its markers show.
   - Check runs on the head commit, whose output can hold a review: `gh api repos/<owner>/<repo>/commits/<sha>/check-runs`, with each run's `output` and annotations.
4. For each ticket in scope, read its description, state, assignee and every comment, with the team's issue tracker tools. A comment waits on the user when it asks, requests or reports something to them or to the assignee, with no later answer from either.
5. Mark each item as from a person or a bot. Leave out a bot's status updates, such as a linked pull request's state, or a check that only passed.
6. Report by ticket, with its pull requests under it.
   - One line of state for each: a pull request's draft or ready state, checks, review decision and whether it can merge; a ticket's state and assignee.
   - Then each item that waits on the user, with its link, its author, and the skill that addresses it: `agent-stack:address-reviews` for a pull request, `agent-stack:address-ticket-feedback` for a ticket, or `agent-stack:address-feedback` for a ticket and its pull requests together.
