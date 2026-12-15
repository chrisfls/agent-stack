## Why

The template from `friendlier-pr-template` still makes a body say each fact several times. A filled body repeats what changed in the TL;DR, the before and after table, What and How, and asks why in three places. Its pros and cons table has an empty header, hides how to undo the change inside a con, and cannot hold nested bullets. Authors also have no place for what they checked by hand.

## What Changes

- `.github/pull_request_template.md` has three sections instead of six headings:
  - ⚡ TL;DR: one sentence, then one table with a row per pain point, the why before and the what after.
  - ⚖️ Merging it: ✅, ⚠️ and ↩️ bullets for pros, costs and steps after merging, and how to undo it.
  - 🛠️ How?: the change link, one bullet per file or group of files, and an optional 🧪 line for checks done by hand.
- The template asks to say each fact once.
- No table or section is optional, so the author makes one choice at most: whether to keep the 🧪 line.

## Impact

- `change-proposals` spec: the template requirement is rewritten, and the skill-test requirement says the 🧪 line holds only checks done by hand.
- `propose-changes` keeps working as it is: it fills the template in as its comments say and keeps its emojis, headings and tables.
- Repositories whose template points at this one pick it up with no change of their own.
- Open pull requests keep their layout until someone edits them.
