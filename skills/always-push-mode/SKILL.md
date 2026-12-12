---
name: always-push-mode
description: Use when the user turns always-push mode on or off.
disable-model-invocation: true
---

# Always-push mode

Always-push mode treats every unpushed change as already lost. It starts off, unless the session's context turns it on, and lasts until the end of the conversation. When the conversation is summarized, say in the summary whether it is on. Calling this skill turns it on when it is off, and off when it is on. Tell the user which it is now.

While it is on, read `chrisfls-stack:keep-work-pushed`, and follow it whenever you change files in a Git repository.
