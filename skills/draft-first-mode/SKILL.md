---
name: draft-first-mode
description: Use when the user turns draft-first mode on or off.
disable-model-invocation: true
---

# Draft-first mode

Draft-first mode sends nothing to people, and takes no action that notifies them, until the user approves it.

- Calling this skill turns it off when it is on, and on otherwise. Tell the user which.
- Reading it for another reason changes nothing.
- It starts off, unless the session's context or [[skill:chrisfls-mode]] turns it on, and lasts the conversation.
- Say in any summary of the conversation whether it is on.
- While it is on, read [[skill:ask-before-notifying]], and follow it whenever you draft or send a message to people, or take an action that notifies them.
