---
name: ship-slice
description: Use when taking a change from the request to a pushed branch, or to a pull request in PR mode.
disable-model-invocation: true
---

# Ship slice

A slice is the part of a ticket, or of a change with no ticket, that one branch and its pull request hold. Take the branch of this thread's checkout from the request to a pushed, checked branch. Open or update its pull request only in PR mode: when the user or your brief asks for a pull request.

1. Read the request, its ticket, and the branch's open pull request, if any. Ask the user only about product behavior they leave open.
2. Work only in this checkout, as `chrisfls-agent-stack:stay-in-your-lane` says. When the branch below in a stack has commits this one lacks, merge them first, as `chrisfls-agent-stack:restack` says.
3. Before changing code, write or update the documents the project asks for.
4. Make the change, and prove it with the tests that cover it. When people can see it, unless in a rush, run the app and capture it.
5. Commit and push as `chrisfls-agent-stack:keep-work-pushed` says.
6. In PR mode, open or update the pull request and get its CI passing, as `references/pull-request.md` says.
7. Restack the branches above this one, as `restack` says.
8. End with one line another thread can read: `Branch <name>, head <SHA>`, or `PR <full URL>, head <SHA>, checks <state>, reviews <state>`, then the next step.
