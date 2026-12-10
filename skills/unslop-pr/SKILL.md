---
name: unslop-pr
description: Use when the user calls it to correct the writing that a pull request, or the current branch, adds.
disable-model-invocation: true
---

# Unslop PR

1. Collect the text the pull request adds that `agent-stack:know-your-audience` covers.
   - Text in files: the added lines of `git diff origin/<base>...HEAD`, with enough context to read them.
   - Title and body: `gh pr view <number> --json title,body`.
2. Correct each piece with `agent-stack:hard-unslop`. Edit files in place, and change only lines the pull request adds.
3. Update the title and body with `gh pr edit <number> --title <title> --body-file <file>`.
4. Leave pushed commit messages as they are, because rewriting them needs a force-push. List the ones that need a fix.
5. Commit and push the edits as `agent-stack:keep-work-pushed` says.
6. Report what changed in each file, and in the title and body.
