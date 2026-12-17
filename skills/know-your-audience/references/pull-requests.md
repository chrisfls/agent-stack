# Pull requests

Read this before writing a pull request's title and body, in any repository.

1. Read the repository's newest merged pull requests, such as with `gh pr list --state merged --limit 20`. Open at least five, from as many different authors as you can find, so the style is not one person's or one agent's habit. Skip bots.
2. Read its pull request template and its contributing guide, if it has them. They win over the merged pull requests.
3. Match what you read in title, length, sections and tone.
4. If the merged pull requests share no style, write a short plain description.

Use the shape below only when steps 1 and 2 give nothing to follow, such as a new repository with no merged pull requests.

- Title: what the change does, in the style of the project's commit subjects.
- Body, in this order:
  1. What changes and why, in at most five lines.
  2. What merging risks: what outside the diff it could break, and whether a revert undoes it. A revert does not undo a data migration, a deleted record or a sent message.
  3. How it was checked, and what was not.
  4. Anything longer, such as an agent's notes or a file-by-file walk-through, in `<details><summary>Details</summary>` at the end, so the reader can skip it.
