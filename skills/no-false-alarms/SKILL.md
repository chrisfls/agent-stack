---
name: no-false-alarms
description: Use when reviewing code, a diff, a design or a pull request, when judging someone else's review finding, or when stating that a review found nothing.
disable-model-invocation: true
user-invocable: false
metadata:
  index: engineering-rules-of-thumb
  index-trigger: when reviewing code, or judging or reporting review findings
---

# No false alarms

A finding claims that something is wrong, risky, required, or done right. Report only what the evidence shows.

- Back each finding with its evidence: the code, as `file:line`, the requirement, or the behavior you observed.
- Say what goes wrong, or which requirement it breaks, and the change it needs.
- Report a possible failure only when you can show a path that reaches it, from an input or state that can occur, or when a requirement asks for its handling.
  - Not findings: a hypothetical edge case, a defensive check for an input that cannot arrive.
- A preference is not a bug. Offer it as a suggestion, or leave it out.
- Say which parts you observed and which you assume, when that changes the conclusion.
- Leave out generic praise and generic concern.
- When you find nothing, name the scope you reviewed and what it shows. A review that found no problem does not prove the code correct.
  - "The token checks in `auth/` handle the expired and revoked cases that the ticket lists."
