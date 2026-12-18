# Answer feedback in its thread

## Why

Asked to compare texts that a review had questioned, an agent posted the comparison as a new top-level pull request comment of about 2,000 characters, which opened by restating the review. The pull request already had a review thread that asked for the comparison. The maintainer had to find the answer away from the thread, and read past the restated request to reach the outcome.

`ask-before-notifying` picks a message's destination and links the thread a reply answers, but it never said that an answer to feedback is a reply. Once it is a reply in a thread, `know-your-audience` keeps it short, as it does every review reply.

The first try put the rule in `know-your-audience`. Its change test could not show it: that skill loaded in 1 run of 6, while `ask-before-notifying` loaded in every run.

## What changes

- `ask-before-notifying` says to post an answer to feedback as a reply in its thread.
- A reaction line of the same skill is reworded, with no change of meaning, to stay within the size limit.

## Impact

- New capability `feedback-replies`.
- `skills/ask-before-notifying/SKILL.md`.
