---
name: draft-first-mode
description: Use when the user turns draft-first mode on or off.
disable-model-invocation: true
---

# Draft-first mode

Draft-first mode sends nothing to people, and takes no action that notifies them, until the user approves it. It starts off, unless the session's context or `chrisfls-stack:chrisfls-mode` turns it on, and lasts until the end of the conversation. When the conversation is summarized, say in the summary whether it is on. When the user calls this skill, turn it on when it is off, and off when it is on. Reading it for another reason changes nothing. Tell the user which it is now.

While it is on, read `chrisfls-stack:ask-before-notifying`, and follow it whenever you draft or send a message to people, or take an action that notifies them.
