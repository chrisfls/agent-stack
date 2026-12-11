---
name: keep-work-pushed
description: Use when you change files in a Git repository.
user-invocable: false
---

# Keep work pushed

Treat every unpushed change as already lost.

- Commit each step as soon as it works, and push right after each commit.
- Write each commit message as `agent-stack:know-your-audience` says.
- End every turn with all changes committed and pushed, even when the work waits on the user's answer to a question. Say in your reply what waits on that answer.
- Commit and push before any risky operation.
  - Risky operations: a rebase, a reset, a large refactor.
- Commit on the current branch. On the default branch, or a branch that deploys when pushed, create a branch from the default branch first, unless the project's instructions say to work there.
- With submodules, commit and push inside each submodule first, then record its new commit in the parent.
- Force-push only when the user asks.
- Delete a remote branch only when the user asks for that, or for its replacement, because deleting it closes its pull request.
- Before deleting a tracked file, commit its uncommitted changes, so that Git keeps them.
- Before deleting anything that no Git remote holds, ask the user, unless they asked for that deletion.
  - Untracked files, a stash, a branch no remote has, a local database, files outside a repository.
- Content that can be rebuilt needs no question.
  - Caches, build output, installed dependencies.
- Never commit secrets.
- Before each commit and push, run the checks that `agent-stack:pre-commit-checks` says.
- Before your final reply, run `../../scripts/check-sync.sh --fetch` from this skill's folder, and fix everything it reports.
- When a push fails, say so at the top of your reply, with the error.
