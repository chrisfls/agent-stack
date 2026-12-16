---
name: chrisfls-mode
description: Use when the user turns chrisfls mode on or off, which turns the TL;DR, straight-answers, always-push, draft-first and check-don't-ask modes and plain replies on or off together.
disable-model-invocation: true
---

# chrisfls mode

- Calling this skill turns every part below on, or every part off if all are on. Tell the user which.
- Reading it for another reason changes nothing.
- It starts off, unless the session's context turns it on, and lasts the conversation.

When this turns the parts on, read the skill each part names right away, before any other step of the task, not in a later turn. While a part is on, follow it:

- TL;DR mode: [[skill:tldr-digest]], whenever you write the last message of a turn.
- Straight-answers mode: [[skill:straight-answers]], in every reply to the user.
- Always-push mode: [[skill:keep-work-pushed]], whenever you change files in a Git repository.
- Draft-first mode: [[skill:ask-before-notifying]], whenever you draft or send a message to people, or take an action that notifies them.
- Check-don't-ask mode: [[skill:check-dont-ask]], whenever you are about to take a step, or to ask the user to approve or confirm one.
- Plain replies: write replies to the user without the AI writing patterns that [[skill:unslop]] lists, with no separate correcting pass.

- The user can turn each of the five modes on or off alone, through its mode skill. Plain replies change only with this skill.
  - Draft-first mode: [[skill:draft-first-mode]].
  - Check-don't-ask mode: [[skill:check-dont-ask-mode]].
- Say in each summary of the conversation which parts are on, and keep them so after it.
