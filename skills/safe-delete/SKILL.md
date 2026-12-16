---
name: safe-delete
description: Use when deleting anything, such as files, a stash, a branch or a local database.
user-invocable: false
disable-slash-command: true
---

# Safe deletion

- Before deleting a tracked file, commit its uncommitted changes, so that Git keeps them.
- Before deleting anything that no Git remote holds, ask the user, unless they asked for that deletion.
  - Untracked files, a stash, a branch no remote has, a local database, files outside a repository.
- Content that can be rebuilt needs no question.
  - Caches, build output, installed dependencies.
- Delete a remote branch only when the user asks for that, or for its replacement, because deleting it closes its pull request.
