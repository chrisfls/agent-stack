---
name: straight-answers-mode
description: Use when the user turns straight-answers mode on or off.
disable-model-invocation: true
---

# Straight-answers mode

Straight-answers mode leads each reply with the answer, the outcome or the decision needed.

- Calling this skill turns it off when it is on, and on otherwise. Tell the user which.
- Reading it for another reason changes nothing.
- It starts off, unless the session's context or [[skill:chrisfls-mode]] turns it on, and lasts the conversation.
- Say in any summary of the conversation whether it is on.
- While it is on, read [[skill:straight-answers]], and follow it whenever you write a reply to the user.
