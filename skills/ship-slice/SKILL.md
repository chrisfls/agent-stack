---
name: ship-slice
description: Use when taking a change from the request to a pushed branch, or to a pull request with the `pr` flag, or when correcting the writing that a branch or its pull request adds.
disable-model-invocation: true
metadata:
  owner: ship-task
---

# Ship slice

A slice is the part of a ticket, or of a change with no ticket, that one branch and its pull request hold. Shipping it delivers this thread's branch, pushed and checked, and its pull request only with the `pr` flag, which the user or your brief sets, such as `ship-slice pr`. How to make the change is left to the agent.

## Deliverables

In this order:

1. Feedback answered: when the branch's pull request is open, its review feedback is addressed first, as [[skill:address-code-reviews]] says.
2. The documents the project asks for, written or updated before any code, as [[skill:know-your-audience]] says for docs.
3. The change, proven by a run of the changed code, such as the tests that cover it. A passing build or a subagent's report is no proof.
   - A change that shows in the UI has a screenshot or a recording, unless in a hurry.
   - Its side effects are checked: the saved record, the email sent, the audit or log row.
   - A check that was too easy, such as an emulator or a mock, is rerun in the real environment, unless in a hurry.
4. The branch pushed, as [[skill:keep-work-pushed]] says, with the text it adds in `git diff origin/<base>...HEAD` corrected as [[skill:know-your-audience]] says. Pushed commit messages stay, since rewriting them needs a force-push: list the ones to fix.
5. With the `pr` flag, the pull request, opened or updated as [[skill:harnesses]] and [[skill:ask-before-notifying]] say, then read back with each wrong field fixed, such as with `gh pr view <number> --json url,isDraft,baseRefName,labels` and `gh pr diff <number> --name-only`:
   - a title and body as [[skill:know-your-audience]] says, and a demo video when `references/demo-video.md` says it deserves one, unless in a hurry;
   - the labels the repository's pull request guide asks for, and the user as assignee;
   - in a stack, every title ending with ` (N/TOTAL)`, updated when the total changes.
6. With the `pr` flag, CI finished, waited for as [[skill:harnesses]] says, with the failures this branch causes fixed and pushed, and the others reported. Then the branches above this one restacked, as [[skill:restack]] says.
7. A report: a "Not verified" list of the flows and cases not checked, reruns skipped in a hurry included, then one line another thread can read, `Branch <name>, head <SHA>` or `PR <full URL>, head <SHA>, checks <state>, reviews <state>`, then the demo video's path when there is one, then the next step.

## Rules

- Ask the user only about product behavior they leave open.
- Work only in this checkout, as `chrisfls-stack:stay-in-your-lane` says.
- In a stack, the commits of the branch below are merged in before the change is made, as [[skill:restack]] says.

## Hints

- [[skill:resume-work]] finds where earlier work stopped.
