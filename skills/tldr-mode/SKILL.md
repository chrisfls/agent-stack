---
name: tldr-mode
description: Use when the user calls it to turn TL;DR summaries on or off.
disable-model-invocation: true
---

# TL;DR mode

TL;DR mode ends a long reply with a short digest. It starts off, unless the session's context or `chrisfls-stack:chrisfls-mode` turns it on, and lasts until the end of the conversation. When the conversation is summarized, say in the summary whether it is on. When the user calls this skill, turn it on when it is off, and off when it is on. Reading it for another reason changes nothing. Tell the user which it is now.

While it is on, read `chrisfls-stack:tldr-digest`, and follow it whenever you write the last message of a turn.
