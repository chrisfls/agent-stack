# Pull requests

## The body

- Read `.github/pull_request_template.md` and fill it in as its comments say, then apply `hard-unslop` to the body. Keep the emojis, headings and tables the template sets.
- Link the change folder on the pull request's branch, or say why there is none.
- The body carries no skill-test results. The change's `tasks.md` lists its tests by path.

## Draft or ready

The maintainer reviews and decides in the pull request, so it shows the work as it stands and what waits on them. Be eager with commits, pushes and the draft state, which cost little, and lazy with test runs and comparison pages, which cost time.

- Open the pull request as a draft once the change has its first commit, and push each commit as soon as it is made.
- When unsure between ways to do something, go on with the one you recommend, and post the options in a comment, each with what it changes, for the maintainer to decide in a comment.
- Mark it ready as soon as no decision is pending and its tests have run, with each failure fixed or posted as a decision. Mark it draft again as soon as a change needs a new decision, a test rerun or a page update, until that is done.
- Run a test once no pending decision could change what it tests, and rerun it only after a change to what it tests.
- When options or distinctions are hard to tell apart in text, you may publish a page that compares them, such as a Claude artifact, and link it in the pull request. Update it only when a change alters what it shows.
- Once the tests have run and `evals.jsonl` is pushed, run `scripts/skill-test.sh comment <PR>`, which posts the runs as a new comment. Never edit an earlier one: together they show how the results changed.
