---
name: engineering-rules-of-thumb
description: Use when the user asks to address the feedback on their work, such as a ticket and its pull requests; when the user asks to address the reviews of a pull request; when the user asks to address the comments on a ticket; when the user turns autonomous mode on or off; when measuring performance, or before reporting a speedup or a regression; when writing, changing or keeping a test; when checking what a change could break outside its diff; when the user corrects an agent for a mistake that the agent stack should have prevented, or asks to find the mistakes agents keep repeating; when the user turns hurry mode on or off; when reviewing code, a diff, a design or a pull request, when judging someone else's review finding, or when stating that a review found nothing; when writing or changing code; when a test fails, a bug is reported, or code behaves unexpectedly; when requesting or re-requesting a pull request review, including after pushing new commits; when the user asks to continue earlier work, or when starting work on a ticket or request that may have started before, such as a repeated call to ship it; when a branch in a stack of pull requests gets new commits, merges or is replaced, or when the user asks to restack; when taking a change from the request to a pushed branch, or to a pull request with the `pr` flag, or when correcting the writing that a branch or its pull request adds; when the user asks to ship a ticket, or a change that has no ticket; when the user asks for the status of their work, such as their pull requests and tickets, or for the feedback that waits on them; when two attempts based on the same idea have failed; or when asked why code or a design was built the way it is.
user-invocable: false
---

<!-- Generated from templates/engineering-rules-of-thumb/SKILL.md by skill-index.sh. Edit the template, not this file. -->

# Engineering rules of thumb

When one of these situations comes up, read its skill and follow it.

- `agent-stack:address-feedback`: Use when the user asks to address the feedback on their work, such as a ticket and its pull requests.
- `agent-stack:address-reviews`: Use when the user asks to address the reviews of a pull request.
- `agent-stack:address-ticket-comments`: Use when the user asks to address the comments on a ticket.
- `agent-stack:autonomous-mode`: Use when the user turns autonomous mode on or off.
- `agent-stack:benchmark-checklist`: Use when measuring performance, or before reporting a speedup or a regression.
- `agent-stack:black-box-tests`: Use when writing, changing or keeping a test.
- `agent-stack:blast-radius`: Use when checking what a change could break outside its diff.
- `agent-stack:correct`: Use when the user corrects an agent for a mistake that the agent stack should have prevented, or asks to find the mistakes agents keep repeating.
- `agent-stack:hurry-mode`: Use when the user turns hurry mode on or off.
- `agent-stack:no-false-alarms`: Use when reviewing code, a diff, a design or a pull request, when judging someone else's review finding, or when stating that a review found nothing.
- `agent-stack:no-gold-plating`: Use when writing or changing code.
- `agent-stack:no-guesswork`: Use when a test fails, a bug is reported, or code behaves unexpectedly.
- `agent-stack:no-review-nagging`: Use when requesting or re-requesting a pull request review, including after pushing new commits.
- `agent-stack:pick-up`: Use when the user asks to continue earlier work, or when starting work on a ticket or request that may have started before, such as a repeated call to ship it.
- `agent-stack:restack`: Use when a branch in a stack of pull requests gets new commits, merges or is replaced, or when the user asks to restack.
- `agent-stack:ship-slice`: Use when taking a change from the request to a pushed branch, or to a pull request with the `pr` flag, or when correcting the writing that a branch or its pull request adds.
- `agent-stack:ship-task`: Use when the user asks to ship a ticket, or a change that has no ticket.
- `agent-stack:status-report`: Use when the user asks for the status of their work, such as their pull requests and tickets, or for the feedback that waits on them.
- `agent-stack:stop-digging`: Use when two attempts based on the same idea have failed.
- `agent-stack:why`: Use when asked why code or a design was built the way it is.

- Skip the `arena` step of `agent-stack:blast-radius`, because this plugin does not include `arena`.
