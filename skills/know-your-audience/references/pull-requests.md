# Pull requests

For a project with no pull request template or guide.

- Title: what the change does, in the style of the project's commit subjects.
- Body, in this order:
  1. What changes and why, in at most five lines.
  2. What merging risks: what outside the diff it could break, and whether a revert undoes it. A revert does not undo a data migration, a deleted record or a sent message.
  3. How it was checked, and what was not.
  4. Anything longer, such as an agent's notes or a file-by-file walk-through, in `<details><summary>Details</summary>` at the end, so the reader can skip it.
