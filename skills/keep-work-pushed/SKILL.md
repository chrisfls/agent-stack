---
name: keep-work-pushed
description: Use when you change files in a Git repository.
---

# Keep work pushed

Treat every unpushed change as already lost. A checkout can vanish at any moment, and nobody can recover work that lived only there. Losing the user's work is the worst outcome of a session.

- Commit each step as soon as it works, and push right after each commit.
- Write each commit message as `chrisfls-agent-stack:know-your-audience` says.
- End every turn with all changes committed and pushed.
- Commit and push before any risky operation.
  - Risky operations: a rebase, a reset, a large refactor.
- Commit on the current branch. On the default branch, or a branch that deploys when pushed, create a branch first, unless the project's instructions say to work there.
- With submodules, commit and push inside each submodule first, then record its new commit in the parent.
- Force-push only when the user asks.
- Never commit secrets.
- Before your final reply, run `../../scripts/check-sync.sh --fetch` from this skill's folder, and fix everything it reports.
- When a push fails, say so at the top of your reply, with the error.

## Checks

A push that breaks the build or a deploy is almost as bad as lost work. "Unless in a rush" below means: skip it while the `chrisfls-agent-stack:rush-mode` skill has rush mode on.

- Skip Git hooks only when the user asks.
  - Skipping: `git commit --no-verify`, `git push --no-verify`.
- Before each commit, run the project's checks that cover the staged files. Find them in the project's instructions, hooks, CI configuration and build files.
  - Checks: linters, formatters, type checkers, compilers, such as `elm-review`, `mix format --check-formatted`, `mix credo`.
- Skip a check when the commit changes no file it covers.
  - Skip `elm-review` when no `.elm` file and none of its configuration changed.
- Before each push, unless in a rush, rerun those checks for every file the unpushed commits change, after any pull or rebase.
- Before each push, check whether the target branch deploys when pushed. Find out from the project's CI configuration and instructions.
  - Deploying branches: `staging`, numbered staging branches such as `staging-2`, any branch the project's CI deploys.
- Push to a branch that deploys only when the user asks for that deploy, because it changes an environment that others may be using.
- Before pushing to a branch that deploys, build what you are about to push. Unless in a rush, also start the app and check that it runs.
- When a check fails and you cannot fix it, stop and say so at the top of your reply. Never push a failing change to a branch that deploys.
