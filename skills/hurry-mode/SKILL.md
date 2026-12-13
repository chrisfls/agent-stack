---
name: hurry-mode
description: Use when the user turns hurry mode on or off.
disable-model-invocation: true
---

# Hurry mode

Hurry mode trades slow checks for speed. It starts off, and lasts until the end of the conversation. Say in any summary of the conversation whether it is on. Calling this skill turns it on when it is off, and off when it is on, except that it stays off while [[skill:autonomous-mode]] is on. Tell the user which it is now.

While it is on:

- Skip every check a skill marks "unless in a hurry", and follow every skill's hurry rules.
- Keep every other rule and check, including committing and pushing, even when it is slow.
- List the checks you skipped in your final reply, so the user knows what is unchecked.
- Tell each subagent or thread you start that changes files that hurry mode is on.
