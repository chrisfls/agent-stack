---
name: check-dont-ask-mode
description: Use when the user turns check-don't-ask mode on or off.
disable-model-invocation: true
---

# Check-don't-ask mode

Check-don't-ask mode runs the checks that show a step is safe and takes it, instead of asking the user to approve steps they would approve.

- Calling this skill turns it off when it is on, and on otherwise. Tell the user which.
- Reading it for another reason changes nothing.
- It starts off, unless the session's context or [[skill:chrisfls-mode]] turns it on, and lasts the conversation.
- Say in any summary of the conversation whether it is on.
- While it is on, read [[skill:check-dont-ask]], and follow it whenever you are about to take a step, or to ask the user to approve or confirm one.
