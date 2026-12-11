---
name: safe-deletion
description: Use when deleting anything that no Git remote holds, such as untracked files, a stash, a branch no remote has, a local database, or files outside a repository, or when deleting a tracked file or a remote branch.
user-invocable: false
---

# Safe deletion

- Before deleting a tracked file, commit its uncommitted changes, so that Git keeps them.
- Before deleting anything that no Git remote holds, ask the user, unless they asked for that deletion.
  - Untracked files, a stash, a branch no remote has, a local database, files outside a repository.
- Content that can be rebuilt needs no question.
  - Caches, build output, installed dependencies.
- Delete a remote branch only when the user asks for that, or for its replacement, because deleting it closes its pull request.
