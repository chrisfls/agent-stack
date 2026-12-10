---
name: status-report
description: Use when the user asks for the status of their work, such as their pull requests and tickets, or for the feedback that waits on them.
disable-model-invocation: true
metadata:
  index: engineering-rules-of-thumb
---

# Status report

Report the state of the user's pull requests and tickets, and the feedback that waits on them. Change nothing, and send nothing.

## Scopes

The user, or the skill that runs this one, can name a scope. Without one, read every scope.

| Scope | What it reads |
|---|---|
| `ticket` | Each ticket's state, and its comments that wait on the user |
| `pr` | Each pull request's state, and its feedback from people and bots that waits on the user |
| `pr-humans` | The same, with feedback from people only |
| `pr-bots` | The same, with feedback from bots only |

- `status-report pr-bots 1234`

## Steps

1. Collect the work. From a ticket, add its open pull requests. From a pull request, add its ticket.
   - With nothing named, take the current branch's pull request and its ticket. When the user asks about all their work, take their open pull requests and their tickets.
2. For each pull request in scope, read its state.
   - `gh pr view <number> --json url,title,state,isDraft,mergeable,reviewDecision,statusCheckRollup,baseRefName,headRefOid`
3. Read its feedback in scope, from every place where people and bots leave it.
   - Review threads: `gh api graphql` on `reviewThreads`, with `isResolved` and each thread's comments. A thread waits on the user when it is unresolved and its last comment is neither the user's nor yours.
   - Review bodies and top-level comments: `gh pr view <number> --json comments,reviews`. One waits on the user when nothing from the user or you came after it. A bot that edits one comment on each push holds its current findings in that comment's latest text.
   - The pull request's body: bots may write findings into it, such as a review summary or an architecture review. Read every section a bot wrote. Its findings wait on the user until a later run of that bot drops them.
     - Who wrote what: `gh api graphql` on the pull request's `userContentEdits`, and the bot's own markers in the body.
   - Check runs on the head commit, whose output can hold a review: `gh api repos/<owner>/<repo>/commits/<sha>/check-runs`, with each run's `output` and annotations.
4. For each ticket in scope, read its description, state, assignee and every comment, with the team's issue tracker tools. A comment waits on the user when it asks, requests or reports something to them or to the assignee, with no later answer from either.
5. Mark each item as from a person or a bot. Leave out a bot's status updates, such as a linked pull request's state, or a check that only passed.
6. Report by ticket, with its pull requests under it.
   - One line of state for each: a pull request's draft or ready state, checks, review decision and whether it can merge; a ticket's state and assignee.
   - Then each item that waits on the user, with its link, its author, and the skill that addresses it: `agent-stack:address-reviews` for a pull request, `agent-stack:address-ticket-comments` for a ticket, or `agent-stack:address-feedback` for a ticket and its pull requests together.
