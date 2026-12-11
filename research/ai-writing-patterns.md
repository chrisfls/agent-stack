# Sources of ai-writing-patterns

The catalogue in `skills/ai-writing-patterns` is written in our own words from these sources. No skill names this file, so agents do not load it.

| Source | Last compared at |
|---|---|
| Wikipedia's "Signs of AI writing" project page | not recorded |
| blader/humanizer, https://github.com/blader/humanizer | `9862685` |
| conorbronsdon/avoid-ai-writing, https://github.com/conorbronsdon/avoid-ai-writing | `8ed5776` |

## Reasoning

A model picks the likeliest words, so its text fits every reader and says little to this one.

## Size exception (sha256:261099b45621)

Uses: `hard-unslop` is the only skill that loads this one, through its step 1, which reads it with `unslop`. It runs when someone calls it, and when `know-your-audience` sends a text to it: pull request titles and bodies, chat messages and emails, and docs. In hurry mode `know-your-audience` uses `unslop` instead, which does not load this skill, so the skill is never loaded in part.

Why every use needs the whole body:

- Step 4 marks each pattern in paragraphs and sentences. A text is clean only after all 44 entries of the list have been checked, so the whole list is read on every use.
- The rules in the body decide each correction. The bullets that start "A pattern is a defect only when", "Keep every fact", "A fix must read like plain writing", "Weak patterns" and "The patterns that most often survive" say when a pattern is a defect, what a fix keeps, what a fix may not do, how weak patterns count, and which patterns survive a rewrite, which step 9 searches for. Steps 5 to 9 apply these rules to every mark.
- The 44 pattern files and `references/look-alikes.md` stay in `references/`. They are read only for the patterns a text shows, and for look-alikes when two fit.

Form: the list is inline without its links, with its titles, descriptions and group headings kept, and the pointer names `references/patterns/NN-*.md` for each number. The auditor proposed the list with links, about 6,700 characters. The challenger showed that the form without links keeps every description and is about 4,950 characters, so that form was chosen.

Challenger's best objection: the rules in the body are idle for a use that finds no pattern, so they could move to a file with the pattern files. Why it fails: the first and fourth of those bullets decide whether any mark is a defect, so every use reads them to conclude a text is clean. Splitting the bullets would save that context only on a text with no marks, and it would add a file read to every use that finds one.

Size: the body is 4,964 characters, past the limit of 2,800, and every part of it is read on every use. The audit is for the `sha256:261099b45621` body; any change to the body voids it.
