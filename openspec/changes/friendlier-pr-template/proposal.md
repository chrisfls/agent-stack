# A pull request template that reads in seconds

## Why

The maintainer found the pull request bodies too long and hard to scan. The template asked for a summary, then "Before", "After" and "Merging it" in prose, so each body read as paragraphs, and the reader had to hunt for what changed and why.

## What changes

- `.github/pull_request_template.md` gets three main sections, then a TL;DR:
  - 🎯 What?: what is added, removed or changed, in plain words.
  - 🤔 Why?: the pain points it fixes.
  - 🛠️ How?: how it works, in technical terms, with the link to the change folder.
  - ⚡ TL;DR, after a rule: one or two lines, then an optional before and after table and an optional pros and cons table.
- The template asks for bullets, with nested bullets for detail, and sets emojis in the headings and tables.
- `propose-changes` says to fill the template in as its comments say, and to keep its emojis, headings, rule and tables when `hard-unslop` runs on the body.
- Add-ons that point at this template take it as it is, so their pull requests change too.

## Impact

- Every new pull request body, here and in any repository whose template points at this one.
- The `change-proposals` spec's template requirement.
- Open pull requests keep their bodies until someone edits them.
- To undo it, revert this change.
