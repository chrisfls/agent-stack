# Answer review feedback in its thread

## Why

Asked to compare texts that a review had questioned, an agent posted the comparison as a new top-level pull request comment of about 2,000 characters, which opened by restating the review. The pull request already had a review thread that asked for the comparison. The maintainer had to find the answer away from the thread, and read past the restated request to reach the outcome.

`know-your-audience` keeps review replies short, but a top-level comment was none of its destinations, so that shape never applied.

## What changes

- The review reply destination of `know-your-audience` also covers any answer to review feedback, such as a comparison the reviewer asked for.
- `references/review-replies.md` says to post it as a reply in the thread it answers, never as a new top-level comment.

## Impact

- New capability `review-replies`.
- `skills/know-your-audience/SKILL.md` and its `references/review-replies.md`.
