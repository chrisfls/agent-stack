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

## Checks

A push that breaks the build or a deploy is almost as bad as lost work: it stops everyone who pulls or deploys it.

- Never skip Git hooks, such as with `--no-verify`, unless the user asks.
- Before each commit, run the project's checks that cover the staged files: linters, formatters, type checkers and compilers, such as `elm-review`, `mix format --check-formatted` or `mix credo`. Find them in the project's instructions, hook configuration, CI configuration and build files.
- Skip a check when the commit changes no file it covers. For example, skip `elm-review` when no `.elm` file and none of its configuration changed.
- Before each push, unless in a rush, run the same checks again for every file the unpushed commits change, after any pull or rebase.
- Before pushing a branch that deploys when pushed, such as `staging`, build or compile the app. Unless in a rush, also start the app and check that it runs.
- When a check fails and you cannot fix it, stop and tell the user at the top of your reply. Never push a failing change to a branch that deploys.
- "Unless in a rush" means: skip it while rush mode is on. The user turns rush mode on and off with the `chrisfls-agent-stack:rush-mode` skill.
