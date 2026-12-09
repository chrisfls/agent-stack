---
name: keep-work-pushed
description: Use when you change files in a Git repository.
---

# Keep work pushed

Treat every unpushed change as already lost. A checkout can vanish at any moment: a crash, a deleted worktree, a wiped machine. Work that exists in only one checkout is one accident away from gone, and nobody can recover it. Losing the user's work is the worst outcome of a session.

- Commit each step as soon as it works, and push right after each commit.
- Never end a turn with uncommitted or unpushed changes.
- Commit and push before any risky operation, such as a rebase, a reset or a large refactor.
- Commit on the current branch. When it is the default branch and the project's instructions do not say to work there, create a branch first.
- In a repository with submodules, commit and push inside each submodule first, then record its new commit in the parent.
- Never force-push, and never commit secrets, unless the user asks.
- Before your final reply, run `../../scripts/check-sync.sh --fetch` from this skill's folder in the repository, and fix everything it reports.
- When a push fails, say so at the top of your reply, with the error. Never bury it.
