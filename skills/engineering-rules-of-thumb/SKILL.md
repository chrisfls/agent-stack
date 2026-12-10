---
name: engineering-rules-of-thumb
description: Use when writing or changing code or tests, when a test fails, a bug is reported or code behaves unexpectedly, when two attempts based on the same idea have failed, when asked why code was built the way it is or what a change could break, when measuring performance or reporting a speedup, when taking a change to a pushed branch or pull request, when the user asks to ship a ticket or a change, or to address feedback, reviews or ticket comments, or when the user turns rush mode on or off.
---

# Engineering rules of thumb

When one of these situations comes up, read its skill and follow it.

- `agent-stack:no-gold-plating`: when writing or changing code.
- `agent-stack:no-guesswork`: when a test fails, a bug is reported, or code behaves unexpectedly.
- `agent-stack:stop-digging`: when two attempts based on the same idea have failed.
- `agent-stack:principle-test-behavior-not-implementation`: when writing or changing a test.
- `agent-stack:why`: when asked why code or a design was built the way it is.
- `agent-stack:blast-radius`: when checking what a change could break outside its diff. Skip its `arena` step, because this plugin does not include `arena`.
- `agent-stack:benchmark-checklist`: when measuring performance, or before reporting a speedup or a regression.
- `agent-stack:ship-slice`: when taking a change from the request to a pushed branch, or to a pull request in PR mode.
- `agent-stack:ship-task`: when the user asks to ship a ticket, or a change that has no ticket.
- `agent-stack:address-feedback`: when the user asks to address the feedback on their work, such as a ticket and its pull requests.
- `agent-stack:address-reviews`: when the user asks to address the reviews of a pull request.
- `agent-stack:address-ticket-comments`: when the user asks to address the comments on a ticket.
- `agent-stack:rush-mode`: when the user turns rush mode on or off.
