# Draft pull requests until decided and tested

## Why

The maintainer reviews and decides in the pull request. A pull request opened late, or marked ready while a choice or a test is still open, hides what waits on the maintainer. A skill-test comment edited in place also hides how the results changed between runs.

## What changes

- A pull request opens as a draft with the first commit, and every commit is pushed as soon as it is made.
- When unsure between ways to do something, the author goes on with the one it recommends and posts the options in a comment, for the maintainer to decide in a comment.
- It is marked ready once no decision is pending and its tests have run, and draft again when a change needs a new decision, a test rerun or a page update.
- Tests run once no pending decision could change what they test, and rerun only after a change to what they test.
- A page that compares options, such as a Claude artifact, is optional, for distinctions hard to tell apart in text. It is updated only when a change alters what it shows.
- `scripts/skill-test.sh comment` posts a new comment each time, and never edits an earlier one.

## Impact

- Capabilities: `change-proposals`, `skill-tests`.
- Repository skills: `propose-changes`, whose pull request rules move to the new `references/pull-requests.md`, and `skill-tests`.
- Script: `scripts/skill-test.sh`.
