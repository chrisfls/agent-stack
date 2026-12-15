# Keep the wiki in the repository, and check that it stays true

## Why

The GitHub wiki is a separate Git repository that nothing checks. Only the Context cost page has a guard, and the guard watches one number. The other pages fell behind. How skills load names two harnesses, though four load the plugin. Building on it still shows a hidden skill named by its qualified name, and the credits list a skill under a name it no longer has. A reviewer never sees a wiki change next to the code that made it needed, and nobody is told when a code change leaves a page wrong.

## What changes

- The pages move into the repository as `docs/<Page>.md`, with the names of the wiki's pages, so that wiki addresses keep working. A pull request then shows a code change and its documentation together.
- Each page opens with a comment that lists the repository paths it describes: `<!-- covers: hooks/ scripts/session-context.sh -->`. The wiki does not show it.
- `scripts/check-docs.sh` fails when a commit of the branch changes a covered path and not the page, unless the commit carries the trailer `Docs: unchanged (<reason>)`. It also fails for a page with no covers line, and for a covered path that no longer exists. `check-sync.sh` runs it.
- `scripts/publish-wiki.sh` makes the wiki's Markdown files the same as `docs/` on origin's default branch, and pushes. With `--check` it changes nothing and fails when the wiki differs. `check-sync.sh --fetch` runs the check, so the wiki cannot stay behind after a merge.
- The messages of `check-context-cost.sh` and the context-cost spec point at `docs/Context-cost.md`.
- The `propose-changes` repository skill says to run `publish-wiki.sh` after a merge, and what the covers line and the trailer are.
- Each page is brought up to date with `master` while it moves:
  - How skills load covers Codex and Antigravity.
  - Building on it names hidden skills as `[[skill:<name>]]`, says what the adapter does not cover, and lists what `check-sync.sh` runs now.
  - Credits uses the current name of `testing`, and describes how `how` and `teach` differ from pstack as they do now.
  - Context cost says that Codex and Antigravity get the same note, and how the figure is kept true.
  - Home needs no change.

## Impact

- New capability `documentation`. Capability `context-cost`: the failure message names the page in `docs/`. Capability `change-proposals`: a merge is followed by a publish.
- Until the first publish, the wiki holds the old pages. After this change merges, the maintainer runs `scripts/publish-wiki.sh` once.
- A commit that changes a covered path now needs a page change or a trailer. Each page covers only what it describes, so that routine commits pass.
- The README keeps linking to the wiki.
- A repository that vendors this one gets the two scripts and the checks. It has no `docs/` of its own, so its checks pass without a covers line, and its own wiki is its own decision.
