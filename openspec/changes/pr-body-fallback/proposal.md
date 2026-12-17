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

- `know-your-audience` points to `references/pull-requests.md` when the project has no template or guide.
- That file applies only to a project the user owns or maintains. A project with no template may still have unwritten conventions, which show in its recent merged pull requests and its contributing guide, so in anyone else's project the agent matches those instead. The maintainer flagged that a fixed shape would cause problems in third-party repositories.
- For the user's own project, the file gives the order: what changes and why in at most five lines, the merge's risk and whether a revert undoes it, how it was checked, and long detail in `<details>` at the end.

## Left out

- Ordering a stack so that the one change a revert cannot undo comes last: it belongs in `ship-task`, and can follow as a change of its own.

## Impact

- New capability `pull-request-bodies`.
- `skills/know-your-audience/SKILL.md` changes one line and stays under the size limit. The new reference loads only for a project without a template.
