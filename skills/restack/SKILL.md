---
name: restack
description: Use when a branch in a stack of pull requests gets new commits, merges or is replaced, or when the user asks to restack.
---

# Restack

In a stack of pull requests, each pull request's base is the branch of the one below it, and the lowest one's base is the default branch. When a branch changes, each branch above it takes in the change, from the lowest to the highest, because each one builds on its updated parent.

## When to restack

Each restack costs a CI run on every branch above the change, and the next change below repeats that cost. Restack a stack once, when it is idle.

- A stack is idle when none of its open pull requests has a failing or running check, an unanswered review thread, or a review it still waits for.
- When the stack is not idle, leave the branches as they are, and report each branch that holds it up and why.
- Restack at once when the user asks, even when the stack is not idle, and report what is still pending.
- Rush rule: restack at once, without waiting for the stack to be idle.
- Some changes do not wait for the stack to be idle:
  - Retarget a pull request as soon as the branch below it merges or is replaced.
  - Merge the branch below into a branch you are about to edit. The branches above that one still wait.

## What each case needs

| The branch below | Base of the pull request above | Merge into the branch above |
|---|---|---|
| Got new commits | Stays the same | `origin/<branch below>` |
| Merged | The default branch | `origin/<default branch>` |
| Was replaced | The replacement | `origin/<replacement>` |

- When a merged branch was deleted, GitHub has often retargeted the pull request above already. Read its base before changing it.
  - Changing it: `gh pr edit <number> --base <branch>`.

## Steps

1. Run `git fetch origin`, and find the stack by following each pull request's base, starting from the branch that changed.
   - `gh pr list --state all --json number,state,headRefName,baseRefName`
2. Check whether the stack is idle. Stop and report if it is not, unless "When to restack" makes the restack due now.
3. For each branch above the change, lowest first, retarget its pull request and merge as "What each case needs" says. Merge in a temporary worktree, so that no thread's checkout changes.
   - `git worktree add --detach <dir> origin/<branch>`
4. Merge with `git -c rerere.enabled=false merge <ref>`, so that an old conflict resolution is not reused unseen.
   - Rebase instead only a branch that was never pushed and has no branch above it, because rebasing a pushed branch needs a force-push.
5. Check and push each branch as `chrisfls-agent-stack:keep-work-pushed` says, before moving to the next one. Then remove its temporary worktree.
   - `git push origin HEAD:<branch>`, then `git worktree remove <dir>`.
6. Request no reviews for the restack. It does not change what each pull request adds.
7. Report each branch, what it took in, its base, and what is still pending. Name each branch where you resolved a conflict, because that changed what it adds.

## Replacing a branch

A replacement takes the place of the branch it replaces. Keep this order, so that two open pull requests never share a base and fork the stack:

1. Close the old pull request.
2. Delete the old branch on the remote, then locally, with its worktree.
3. Create the replacement from the branch below, or from the default branch when there is none or it merged.
4. Retarget the pull request above to the replacement.
5. Restack the branches above at the time "When to restack" gives.
