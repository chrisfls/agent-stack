# Research for no-review-nagging

The reasoning behind the rules of `skills/no-review-nagging`. No skill names this file, so agents do not load it.

## Reasoning

- Agents re-requested reviews from people who had already approved, after every push. Each request notifies the reviewer and costs them a context switch.
- A push can dismiss an approval, which makes a re-request look needed. The approver still agreed with the change, so the user decides.
- Added on 2026-12-10, written in general terms so that any user of the plugin can follow it.
- The query keeps each reviewer's latest decisive review and drops those whose latest one requests changes, because those reviewers expect a new request.
