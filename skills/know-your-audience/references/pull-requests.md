# Pull requests

For a project with no pull request template or guide.

Use the shape below only in a project the user owns or maintains. In anyone else's, such as an open-source project they contribute to, or when unsure whose it is, match its recent merged pull requests and its contributing guide instead, in title, length, sections and tone. Where they show no pattern, write a short plain description.

- Title: what the change does, in the style of the project's commit subjects.
- Body, in this order:
  1. What changes and why, in at most five lines.
  2. What merging risks: what outside the diff it could break, and whether a revert undoes it. A revert does not undo a data migration, a deleted record or a sent message.
  3. How it was checked, and what was not.
  4. Anything longer, such as an agent's notes or a file-by-file walk-through, in `<details><summary>Details</summary>` at the end, so the reader can skip it.
