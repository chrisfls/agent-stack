# Design

## The source moves, the wiki stays

GitHub serves a wiki from its own Git repository, which a pull request cannot change. Keeping the pages in `docs/` and copying them over gives reviewers one diff. The copy is a script, because a wiki has no hook that runs on a merge, and the repository has no CI. Enforcement here lives in `check-sync.sh`, which agents run before each final reply, so the two new checks live there too.

## Covers lines

A page names the paths it describes in its first line, an HTML comment, which the wiki hides. A path is a file or a folder, and a folder covers everything below it. Keeping the list next to the text means that whoever edits the page sees what it must stay true to. The check also fails for a covered path that no longer exists, because a move or a removal is the usual way a page goes wrong.

- Each page covers the narrowest paths that decide what it says. Home covers nothing, with `<!-- covers: -->`. Context cost leaves out the listed skills, because `check-context-cost.sh` already watches them, and a new skill would otherwise force a page change.
- Not every path a page mentions is covered. A manifest that lists skills changes with each nested command, and the pages describe its form, not its content.

## Per commit

The check looks at each commit of the branch since its merge base with the default branch, as `skill-test.sh check` does for skills. A commit that changes a covered path changes the page too, or says in a trailer why not. A rule that looks only at the whole branch would let one early page edit excuse every later code change. The cost is that a commit and its page edit stay together.

## The wiki must equal the default branch

`publish-wiki.sh` compares and copies from `origin`'s default branch, not from the working tree, so a branch in progress never reaches the wiki. It mirrors the Markdown files: a page that `docs/` lacks is removed from the wiki, which keeps its history in Git. Images and other files stay.

`check-sync.sh` runs the check only with `--fetch`, because it needs the network. It reports a missing network as a warning, not a failure, as it does for a failed fetch. Before the first `docs/` reaches the default branch there is nothing to compare, so the check passes. After the merge it fails until the maintainer publishes, which is the reminder this change wants.

## Alternatives

- Generate the wiki on each push from a workflow. Rejected: the repository has no CI, and a token that can push to the wiki would be a new secret to keep.
- Check that every commit of the branch changed a page. Rejected: most commits touch no page.
- Keep the wiki as the source and check it from here. Rejected: a pull request still could not show the page change.
- Page links stay in the wiki's own form, `[x](How-skills-load)`, which the wiki resolves and a folder view of `docs/` does not. The wiki is where readers go.
