---
name: ship-slice
description: Use when taking a change from the request to a pushed branch, or to a pull request with the `pr` flag, or when correcting the writing that a branch or its pull request adds.
disable-model-invocation: true
metadata:
  owner: ship-task
  index: engineering
  index-trigger: when taking a change to a pushed branch or pull request
---

# Ship slice

A slice is the part of a ticket, or of a change with no ticket, that one branch and its pull request hold. Take the branch of this thread's checkout from the request to a pushed, checked branch. Open or update its pull request only with the `pr` flag, which the user passes, such as `ship-slice pr`, or your brief sets.

1. Find where the work stopped, as `chrisfls-stack:resume-work` says, and continue from the first step not done. Ask the user only about product behavior they leave open.
   - When the branch's pull request is open, address its feedback first, with `chrisfls-stack:address-code-reviews`.
2. Work only in this checkout, as `chrisfls-stack:stay-in-your-lane` says. When the branch below in a stack has commits this one lacks, merge them first, as `chrisfls-stack:restack` says.
3. Before changing code, write or update the documents the project asks for, as `chrisfls-stack:know-your-audience` says for docs.
4. Make the change, and prove it with the tests that cover it. When the change shows in the UI, unless in a hurry, run the app and take a screenshot or a recording.
   - Only a run of the changed code is proof. A passing build, code that compiles, or a subagent's report is not.
5. Correct the text that the branch adds, in the lines of `git diff origin/<base>...HEAD`, as `chrisfls-stack:know-your-audience` says. Then commit and push as `chrisfls-stack:keep-work-pushed` says.
   - Leave pushed commit messages as they are, because rewriting them needs a force-push. List the ones that need a fix.
6. Without the `pr` flag, go to step 11.
7. Unless in a hurry, decide whether the pull request deserves a demo video, as `references/demo-video.md` says. Write or rewrite the title and body as `chrisfls-stack:know-your-audience` says. Open the pull request as `chrisfls-stack:harnesses` says, or update the open one, as `chrisfls-stack:ask-before-notifying` says.
   - Add the labels that the repository's pull request guide asks for, and assign the pull request to the user.
   - In a stack, end each title with ` (N/TOTAL)`, and update every title of the stack when the total changes.
8. Read it back with `gh pr view <number> --json url,isDraft,baseRefName,labels` and `gh pr diff <number> --name-only`, and fix each wrong field.
9. Wait for CI, as `chrisfls-stack:harnesses` says. Fix the failures this branch causes, and push. Report the ones it does not cause.
10. Restack the branches above this one, as `chrisfls-stack:restack` says.
11. End with one line another thread can read: `Branch <name>, head <SHA>`, or `PR <full URL>, head <SHA>, checks <state>, reviews <state>`, then the demo video's path when you recorded one, then the next step.
