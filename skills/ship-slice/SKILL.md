---
name: ship-slice
description: Use when taking a change from the request to a pushed branch, or to a pull request in PR mode.
disable-model-invocation: true
---

# Ship slice

A slice is the part of a ticket, or of a change with no ticket, that one branch and its pull request hold. Take the branch of this thread's checkout from the request to a pushed, checked branch. Open or update its pull request only in PR mode: when the user or your brief asks for a pull request.

1. Read the request, its ticket, and the branch's open pull request, if any. Ask the user only about product behavior they leave open.
2. Work only in this checkout, as `agent-stack:stay-in-your-lane` says. When the branch below in a stack has commits this one lacks, merge them first, as `agent-stack:restack` says.
3. Before changing code, write or update the documents the project asks for, as `agent-stack:know-your-audience` says for docs.
4. Make the change, and prove it with the tests that cover it. When the change shows in the UI, unless in a rush, run the app and take a screenshot or a recording.
   - Only a run of the changed code is proof. A passing build, code that compiles, or a subagent's report is not.
5. Commit and push as `agent-stack:keep-work-pushed` says.
6. Without PR mode, go to step 11.
7. Write the title and body as `agent-stack:know-your-audience` says. Open the pull request, or update the open one, as `agent-stack:ask-before-messaging` says.
   - T3 Code: `pull_request_create`, which links the thread to it.
   - Amp: `gh pr create --draft`.
8. Read it back with `gh pr view <number> --json url,isDraft,baseRefName,labels` and `gh pr diff <number> --name-only`, and fix each wrong field.
9. Wait for CI. Fix the failures this branch causes, and push. Report the ones it does not cause.
   - T3 Code: `watch_pull_request`.
   - Amp: `gh pr checks <number> --watch`.
10. Restack the branches above this one, as `agent-stack:restack` says.
11. End with one line another thread can read: `Branch <name>, head <SHA>`, or `PR <full URL>, head <SHA>, checks <state>, reviews <state>`, then the next step.
