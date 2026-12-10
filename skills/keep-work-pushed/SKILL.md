---
name: keep-work-pushed
description: Use when you change files in a Git repository.
user-invocable: false
---

# Keep work pushed

Treat every unpushed change as already lost.

- Commit each step as soon as it works, and push right after each commit.
- Write each commit message as `agent-stack:know-your-audience` says.
- End every turn with all changes committed and pushed.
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
- Before your final reply, run `../../scripts/check-sync.sh --fetch` from this skill's folder, and fix everything it reports.
- When a push fails, say so at the top of your reply, with the error.

## Checks

- Skip Git hooks only when the user asks.
  - Skipping: `git commit --no-verify`, `git push --no-verify`.
- Before each commit, run the project's checks that cover the staged files. Find them in the project's instructions, hooks, CI configuration and build files.
  - Linters, formatters, type checkers, compilers: `eslint`, `tsc --noEmit`, `cargo fmt --check`.
- Skip a check when the commit changes no file it covers.
  - Skip `eslint` when no JavaScript file and none of its configuration changed.
- Before each push to a branch that does not deploy, unless in a hurry, rerun those checks for every file the unpushed commits change, after any pull or rebase.
- Before each push, check whether the target branch deploys when pushed. Find out from the project's CI configuration and instructions.
  - Deploying branches: `staging`, `production`, any branch the project's CI deploys.
- Push to a branch that deploys only when the user asks for that deploy, because it changes an environment that others may be using.
- Before pushing to a branch that deploys, rerun those checks, build what you are about to push, and start the app to check that it runs, even in a hurry, because a broken deploy hits everyone using that environment.
- When a check fails and you cannot fix it, stop and say so at the top of your reply. Never push a failing change to a branch that deploys.
