# Write commit subjects and pull request titles as plain sentences

## Why

Nothing in the repository says how to write a commit subject or a pull request title. The history mostly uses plain sentences, such as "Archive fewer-modes", but an agent with no rule falls back to what it saw elsewhere, and repositories that build on this one carry a few Conventional Commits subjects, such as "feat(scope): ...", for it to copy. An agent recently opened a pull request in such a repository with that kind of title, and its commit had the same subject, though every pull request around it used a plain sentence.

A rule alone would be read only when the agent loads it, so a check enforces it, and the rule says why.

## What changes

- `scripts/check-subjects.sh` fails on each unpushed commit whose subject starts with a Conventional Commits type, an optional scope and a colon. With `--pr`, it also fails on the current branch's open pull request when its title starts that way. Pushed commits are left alone, because rewording one would take a force push.
- `scripts/check-sync.sh` runs it on every repository it checks, with `--pr` only with `--fetch`, because that needs the network.
- `AGENTS.md` says, under "Committing", to write each commit subject and pull request title as a plain sentence. A commit pushed in the same step as it is made escapes the check, so the rule is the only guard before the push.
- `docs/Building-on-it.md` covers the new script, and its tip lists the new check.

## Impact

- Repositories that vendor this one get the check through `check-sync.sh`, and the rule through the `AGENTS.md` they import.
- A subject such as "fix: ..." that someone wrote on purpose now fails until it is reworded. The check reads only unpushed commits, so older history is never flagged.
- `--fetch` makes one more `gh` call for each repository whose current branch has an open pull request.
- To undo it, revert the commit.
