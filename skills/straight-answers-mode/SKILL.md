---
name: straight-answers-mode
description: Use when the user turns straight-answers mode on or off.
disable-model-invocation: true
---

# Straight-answers mode

Straight-answers mode leads each reply with the answer, the outcome or the decision needed. It starts off, unless the session's context or `chrisfls-stack:chrisfls-mode` turns it on, and lasts until the end of the conversation. When the conversation is summarized, say in the summary whether it is on. When the user calls this skill, turn it on when it is off, and off when it is on. Reading it for another reason changes nothing. Tell the user which it is now.

While it is on, read `chrisfls-stack:straight-answers`, and follow it whenever you write a reply to the user.
