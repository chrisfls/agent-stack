# Pending decisions in the pull request body

## Why

The body of a pull request is a short summary, and the options for an open decision went into a comment. The maintainer had no one place that listed what waits on them, and no quick way to reach the lines a decision is about.

## What changes

- The pull request template gets a "Pending decisions" section, after the TL;DR: one bullet per decision that waits on the maintainer, with its options, what each changes, and links to the lines in the Files changed tab that it needs read.
- `propose-changes` lists open decisions there, in place of a comment, and says how to link a file's lines in that tab. The maintainer still decides in a comment, and the author then removes the decision from the list.

## Impact

- Capability `change-proposals`: the requirements "Pull request template" and "Open decisions go to the maintainer" change.
- Repository skill `propose-changes`, and `.github/pull_request_template.md`.
