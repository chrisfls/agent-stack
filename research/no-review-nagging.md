# Research for no-review-nagging

The reasoning behind the rules of `skills/no-review-nagging`. No skill names this file, so agents do not load it.

## Reasoning

- Agents re-requested reviews from people who had already approved, after every push. Each request notifies the reviewer and costs them a context switch.
- A push can dismiss an approval, which makes a re-request look needed. The approver still agreed with the change, so the user decides.
- Moved here from the maintainer's personal layer on 2026-12-10, because nothing in it was personal.
- The query keeps each reviewer's latest decisive review and drops those whose latest one requests changes, because those reviewers expect a new request.
