---
name: engineering-rules-of-thumb
description: Use when measuring performance, or before reporting a speedup or a regression; checking what a change could break outside its diff; the user corrects a mistake the stack should have prevented; reviewing code, or judging or reporting review findings; writing or changing code; a test fails or code misbehaves; a stacked branch changes, or the user asks to restack; continuing or restarting earlier work; taking a change to a pushed branch or pull request; the user states a preference that should last; two attempts based on the same idea have failed; writing, changing or keeping a test; or asked why code or a design was built the way it is.
user-invocable: false
---

<!-- Generated from templates/engineering-rules-of-thumb/SKILL.md by skill-index.sh. Edit the template, not this file. -->

# Engineering rules of thumb

When one of these situations comes up, read its skill and follow it.

- `agent-stack:benchmarking`: Use when measuring performance, or before reporting a speedup or a regression.
- `agent-stack:blast-radius`: Use when checking what a change could break outside its diff, such as before shipping a risky change or reviewing a small diff you don't trust.
- `agent-stack:correct`: Use when the user corrects an agent for a mistake that the agent stack should have prevented, or asks to find the mistakes agents keep repeating.
- `agent-stack:no-false-alarms`: Use when reviewing code, a diff, a design or a pull request, when judging someone else's review finding, or when stating that a review found nothing.
- `agent-stack:no-gold-plating`: Use when writing or changing code.
- `agent-stack:no-guesswork`: Use when a test fails, a bug is reported, or code behaves unexpectedly.
- `agent-stack:restack`: Use when a branch in a stack of pull requests gets new commits, merges or is replaced, or when the user asks to restack.
- `agent-stack:resume-work`: Use when the user asks to continue earlier work, or when starting work on a ticket or request that may have started before, such as a repeated call to ship it.
- `agent-stack:ship-slice`: Use when taking a change from the request to a pushed branch, or to a pull request with the `pr` flag, or when correcting the writing that a branch or its pull request adds.
- `agent-stack:stack-over-memory`: Use when the user states a preference or convention that should last, before saving anything to agent memory.
- `agent-stack:stop-digging`: Use when two attempts based on the same idea have failed.
- `agent-stack:test-behavior`: Use when writing, changing or keeping a test.
- `agent-stack:why`: Use when asked why code or a design was built the way it is.
