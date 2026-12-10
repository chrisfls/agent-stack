# Pull request

The steps of `hard-unslop` when the user calls it on a pull request, or on the current branch.

1. Collect the text the pull request adds that `chrisfls-agent-stack:know-your-audience` covers.
   - Text in files: the added lines of `git diff origin/<base>...HEAD`, with enough context to read them.
   - Title and body: `gh pr view <number> --json title,body`.
2. Correct each piece with the steps of `SKILL.md`. Edit files in place, and change only lines the pull request adds.
3. Update the title and body with `gh pr edit <number> --title <title> --body-file <file>`.
4. Leave pushed commit messages as they are, because rewriting them needs a force-push. List the ones that need a fix.
5. Commit and push the edits as `chrisfls-agent-stack:keep-work-pushed` says.
6. Report what changed in each file, and in the title and body.
