---
name: keep-work-pushed
description: Use when you change files in a Git repository.
---

# Keep work pushed

Treat every unpushed change as already lost. A checkout can vanish at any moment, and nobody can recover work that lived only there. Losing the user's work is the worst outcome of a session.

- Commit each step as soon as it works, and push right after each commit.
- Never end a turn with uncommitted or unpushed changes.
- Commit and push before any risky operation.
  - Risky operations: a rebase, a reset, a large refactor.
- Commit on the current branch. On the default branch, create a branch first, unless the project's instructions say to work there.
- With submodules, commit and push inside each submodule first, then record its new commit in the parent.
- Never force-push, and never commit secrets, unless the user asks.
- Before your final reply, run `../../scripts/check-sync.sh --fetch` from this skill's folder, and fix everything it reports.
- When a push fails, say so at the top of your reply, with the error.

## Checks

A push that breaks the build or a deploy is almost as bad as lost work. "Unless in a rush" below means: skip it while the `chrisfls-agent-stack:rush-mode` skill has rush mode on.

- Never skip Git hooks unless the user asks.
  - Skipping: `git commit --no-verify`, `git push --no-verify`.
- Before each commit, run the project's checks that cover the staged files. Find them in the project's instructions, hooks, CI configuration and build files.
  - Checks: linters, formatters, type checkers, compilers, such as `elm-review`, `mix format --check-formatted`, `mix credo`.
- Skip a check when the commit changes no file it covers.
  - Skip `elm-review` when no `.elm` file and none of its configuration changed.
- Before each push, unless in a rush, rerun those checks for every file the unpushed commits change, after any pull or rebase.
- Before pushing a branch that deploys when pushed, build the app. Unless in a rush, also start it and check that it runs.
  - Deploying branches: `staging`, or any branch the project's CI deploys.
- When a check fails and you cannot fix it, stop and say so at the top of your reply. Never push a failing change to a branch that deploys.
