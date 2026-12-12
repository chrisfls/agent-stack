---
name: chrisfls-mode
description: Use when the user turns chrisfls mode on or off, which turns the TL;DR, straight-answers, always-push and draft-first modes and plain replies on or off together.
disable-model-invocation: true
---

# chrisfls mode

chrisfls mode turns the parts below on together, until the end of the conversation. It starts off, unless the session's context turns it on. When the user calls this skill, turn every part on, or every part off if all are on, and tell the user which. Reading it for any other reason changes nothing.

Before your next reply, read the skill each part names. While a part is on, follow it:

- TL;DR mode: `chrisfls-stack:tldr-digest`, whenever you write the last message of a turn.
- Straight-answers mode: `chrisfls-stack:straight-answers`, in every reply to the user.
- Always-push mode: `chrisfls-stack:keep-work-pushed`, whenever you change files in a Git repository.
- Draft-first mode: `chrisfls-stack:ask-before-notifying`, whenever you draft or send a message to people, or take an action that notifies them.
- Plain replies: write replies to the user without the AI writing patterns that `chrisfls-stack:unslop` lists, with no separate correcting pass.

The user can turn each of the four modes off or on alone, through its mode skill, such as `chrisfls-stack:draft-first-mode`. Plain replies change only with this skill. Say in each summary of the conversation which parts are on, and keep them so after it.
