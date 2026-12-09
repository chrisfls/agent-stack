---
name: rush-mode
description: Use when the user calls it to turn rush mode on or off.
disable-model-invocation: true
---

# Rush mode

Rush mode trades slow checks for speed. It starts off, and lasts until the end of the conversation.

1. If rush mode is off, turn it on. If it is on, turn it off.
2. Tell the user whether it is now on or off.

While rush mode is on:

- Skip every check that a skill marks "unless in a rush".
- Follow the rush rules of any other skill that has them.
- Keep every other rule, including committing and pushing.
- Tell each subagent that changes files that rush mode is on.
