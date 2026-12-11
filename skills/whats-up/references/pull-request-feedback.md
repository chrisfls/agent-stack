# Where pull request feedback is

- Review threads: `gh api graphql` on `reviewThreads`, with `isResolved` and each thread's comments. A thread waits on the user when it is unresolved and its last comment is neither the user's nor yours.
- Review bodies and top-level comments: `gh pr view <number> --json comments,reviews`. One from a person waits on the user when nothing from the user or you came after it.
- A bot's review body or comment can hold findings that have no thread, such as an architecture review, or findings outside the diff. They wait on the user until a later run of the bot drops them, or the user declines them. Say when commits came after that run, because they may have fixed some.
  - A bot that posts a new comment on each run and minimizes the old ones: read only the newest one not minimized.
  - A bot that edits one comment on each run: read its latest text.
- The pull request's body, where a bot may write findings in a section that its markers show.
- Check runs on the head commit, whose output can hold a review: `gh api repos/<owner>/<repo>/commits/<sha>/check-runs`, with each run's `output` and annotations.
