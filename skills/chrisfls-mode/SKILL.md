---
name: chrisfls-mode
description: Use when the user turns chrisfls mode on or off, which turns the TL;DR, straight-answers, always-push and draft-first modes and plain replies on or off together.
disable-model-invocation: true
---

# chrisfls mode

chrisfls mode turns on the parts below together. It starts off, unless the session's context turns it on, and lasts until the end of the conversation. When the user calls this skill, turn every part on, unless all are on already, and then turn every part off. Tell the user which it is now. Reading it because the session's context sends you here changes nothing.

Before your next reply, read the skill that each part names. While a part is on:

- TL;DR mode: follow the "While it is on" list of `chrisfls-stack:tldr-mode`.
- Straight-answers mode: follow `chrisfls-stack:straight-answers` whenever you write a reply to the user.
- Always-push mode: follow `chrisfls-stack:keep-work-pushed` whenever you change files in a Git repository.
- Draft-first mode: follow `chrisfls-stack:ask-before-notifying` whenever you draft or send a message to people, or take an action that notifies them.
- Plain replies: write replies to the user without the AI writing patterns that `chrisfls-stack:unslop` lists, as you write them, with no separate correcting pass.

When the user turns one of the four modes off or back on, read its mode skill, such as `chrisfls-stack:draft-first-mode`, and follow it. That changes only that mode. Plain replies change only with this skill.

When the conversation is summarized, say in the summary which parts are on, and after a summary, keep each as it says.
