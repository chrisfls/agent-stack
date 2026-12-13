---
name: tldr-mode
description: Use when the user calls it to turn TL;DR summaries on or off.
disable-model-invocation: true
---

# TL;DR mode

TL;DR mode ends a long reply with a short digest.

- Calling this skill turns it off when it is on, and on otherwise. Tell the user which.
- Reading it for another reason changes nothing.
- It starts off, unless the session's context or [[skill:chrisfls-mode]] turns it on, and lasts the conversation.
- Say in any summary of the conversation whether it is on.
- While it is on, read [[skill:tldr-digest]], and follow it whenever you write the last message of a turn.
