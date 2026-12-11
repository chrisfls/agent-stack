---
name: no-review-nagging
description: Use when requesting or re-requesting a pull request review, including after pushing new commits.
disable-model-invocation: true
user-invocable: false
metadata:
  index: engineering-rules-of-thumb
  index-trigger: when requesting a pull request review
---

# No review nagging

Every review request costs the reviewer time, so ask each person to approve a pull request once.

- Before requesting reviews, leave out everyone who approved, including an approval that a push dismissed, unless they requested changes after it.
  - `gh pr view <number> --json reviews --jq '[.reviews[] | select(.state | IN("APPROVED","CHANGES_REQUESTED","DISMISSED"))] | sort_by(.submittedAt) | group_by(.author.login) | map(last | select(.state != "CHANGES_REQUESTED") | .author.login)'`
- Re-request a review from someone who approved only when the user says yes for that pull request, even when it changed a lot since.
- When a re-request seems needed, ask the user, naming who approved before, and wait for the answer.
- Hurry rule: do not wait for the answer. Leave the approvers out, keep working, and ask at the end of the turn.
- Re-requesting a review from someone who asked for changes is fine once their comments are addressed.
