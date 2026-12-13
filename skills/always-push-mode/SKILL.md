---
name: always-push-mode
description: Use when the user turns always-push mode on or off.
disable-model-invocation: true
---

# Always-push mode

Always-push mode treats every unpushed change as already lost.

- Calling this skill turns it off when it is on, and on otherwise. Tell the user which.
- Reading it for another reason changes nothing.
- It starts off, unless the session's context or [[skill:chrisfls-mode]] turns it on, and lasts the conversation.
- Say in any summary of the conversation whether it is on.
- While it is on, read [[skill:keep-work-pushed]], and follow it whenever you change files in a Git repository.
