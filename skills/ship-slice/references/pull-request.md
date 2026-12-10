# Pull request

The steps of PR mode, after the branch is pushed.

1. Write the title and body as `chrisfls-agent-stack:know-your-audience` says. Open the pull request as a draft, or update the open one.
   - T3 Code: `pull_request_create`, which links the thread to it.
   - Amp: `gh pr create --draft`.
2. Read it back with `gh pr view <number> --json url,isDraft,baseRefName,labels` and `gh pr diff <number> --name-only`, and fix each wrong field.
3. Wait for CI. Fix the failures this branch causes, and push. Report the ones it does not cause.
   - T3 Code: `watch_pull_request`.
   - Amp: `gh pr checks <number> --watch`.
