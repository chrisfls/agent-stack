---
name: engineering-rules-of-thumb
description: Use when writing or changing code, when planning a change's branches or taking it to a pushed branch or pull request, when a test fails or code behaves unexpectedly, or when two attempts based on the same idea have failed.
---

# Engineering rules of thumb

When one of these situations comes up, read its skill and follow it.

- `chrisfls-agent-stack:no-gold-plating`: when writing or changing code. Build the smallest change that solves the problem, within the project's standards. Say so when a simpler approach exists, and ask before changing behavior nobody asked for.
- `chrisfls-agent-stack:no-guesswork`: when a test fails, a bug is reported, or code behaves unexpectedly. Find the cause from evidence before changing code.
- `chrisfls-agent-stack:stop-digging`: when two attempts based on the same idea have failed. Test the idea before a third attempt.
- `chrisfls-agent-stack:see-it-through`: when taking a change from the request to a pushed branch, or to a pull request in PR mode.
- `chrisfls-agent-stack:divide-and-conquer`: when planning the branches of a ticket or a large change. Documents and code share one pull request under 500 changed lines.
