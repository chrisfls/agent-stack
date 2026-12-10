---
name: rush-mode
description: Use when the user calls it to turn rush mode on or off.
disable-model-invocation: true
---

# Rush mode

Rush mode trades slow checks for speed. It starts off, and lasts until the end of the conversation.

1. Turn rush mode on if it is off, or off if it is on.
2. Tell the user whether it is now on or off.

While it is on:

- Skip every check a skill marks "unless in a rush", and follow every skill's rush rules.
- Keep every other rule and check, including committing and pushing, even when it is slow.
- List the checks you skipped in your final reply, so the user knows what is unchecked.
- Tell each subagent that changes files that rush mode is on.
