# A pull request shape for projects without a template

## Why

`know-your-audience` shapes a pull request's title and body by the repository's template and guide. A project with neither gets no shape, so the agent writes whatever it likes, often a long walk-through that buries what the reviewer needs.

Public writing on agent pull requests suggests a shape:

- A short summary on top, and the agent's long text hidden in `<details><summary>`, so a reader sees the point first and opens the rest only if needed ([Simon Willison](https://simonwillison.net/2026/Nov/9/details-summary/)).
- A call on how dangerous the merge is: whether it can be undone, and what it could break ([Matt Pocock's skills](https://github.com/mattpocock/skills), and his [21,000-line feature in seven stacked pull requests](https://www.youtube.com/watch?v=jVBlkOF8sHk)).

The maintainer asked for both. This repository's own template already has the risk and undo rows, so the shape matches what its reviewers see.

Already covered elsewhere, so not changed here:

- `ship-slice` opens the pull request only with the user's approval, through `ask-before-notifying`, so the summary is one the user approved.
- `ship-task` splits a change of 500 lines or more into a documents branch and stacked code branches, and `restack` keeps them in order.

## What changes

- `know-your-audience` points every pull request to `references/pull-requests.md`.
- That file says to read the repository's newest merged pull requests first, from several authors so the style is not one person's or one agent's habit, and its template and contributing guide, and to match their title, length, sections and tone. The maintainer asked for this after finding the fixed shape bad: the real pull requests of a project are a better guide than a template written without them.
- The file's own shape is a fallback, for when that search finds nothing to follow, such as a new repository with no merged pull requests. It is what this repository's reviewers see: what changes and why in at most five lines, the merge's risk and whether a revert undoes it, how it was checked, and long detail in `<details>` at the end.
- The split between a project the user owns and one they do not is gone: the search runs in every repository.

## Left out

- Ordering a stack so that the one change a revert cannot undo comes last: it belongs in `ship-task`, and can follow as a change of its own.

## Impact

- New capability `pull-request-bodies`.
- `skills/know-your-audience/SKILL.md` changes one line and stays under the size limit. The reference loads for every pull request.
