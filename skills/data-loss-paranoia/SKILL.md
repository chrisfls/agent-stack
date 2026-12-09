---
name: data-loss-paranoia
description: Use when you change files in a Git repository.
---

# Data loss paranoia

No work may exist only in one checkout.

- Commit each step as soon as it works, and push right after each commit.
- Never end a turn with uncommitted or unpushed changes.
- Commit and push before any risky operation, such as a rebase, a reset or a large refactor.
- Commit on the current branch. When it is the default branch and the project's instructions do not say to work there, create a branch first.
- In a repository with submodules, commit and push inside each submodule first, then record its new commit in the parent.
- Never force-push, and never commit secrets, unless the user asks.
- Before your final reply, run `../../scripts/check-sync.sh --fetch` from this skill's folder in the repository, and fix everything it reports.
- When a push fails, say so in your reply, with the error.
