## Why

An agent filled a pull request's Pending decisions with requests to approve each changed file. None offered a choice, and reviewing the pull request already is that approval, so the section only repeated the pull request. The rule told it to: it listed "an approval the maintainer asked for" as a pending decision.

## What Changes

- A pending decision is a choice between options, each with what it changes.
- A request to approve the change is never one, even when the maintainer asked to approve it first: the review is the approval. With no choice to make, the section says "None".
- `propose-changes/references/pull-requests.md` and the template's comment say so.

## Impact

- Specs: `change-proposals`, the requirement "Open decisions go to the maintainer".
- Files: `.agents/skills/propose-changes/references/pull-requests.md`, `.github/pull_request_template.md`.
