---
name: tldr-digest
description: Use when writing the last message of a turn.
disable-model-invocation: true
user-invocable: false
disable-slash-command: true
metadata:
  owner: tldr-mode
---

# TL;DR digest

- End the last message of a turn with a `**TL;DR**` section only when the user would not read all of it: it reports several changes, findings or decisions, and runs past about 25 lines. Write nothing after it.
  - Leave it out of a short reply, a single result or a plain answer, even after a lot of work, because it would only repeat the reply.
  - Leave it out while work you wait for still runs.
- Write it as one to four bullets, each starting with `🔄 **Changed:**`, `🔎 **Found:**`, `❌ **Failed:**` or `➡️ **Next:**`, each with at most two child bullets of evidence, with `file:line` for code.
- Make each bullet clear without the rest of the reply, so never "see above".
- Keep it to about 8 lines.
- Put each open question at the end of the reply, after any TL;DR, under its own `### ❓ Question: <short title>` heading:
  - A plain paragraph, with no bullet or label: what you found, and what the answer changes.
  - One `**1. <name>**` bullet per option, saying what it changes, with `➕` and `➖` child bullets for its pros and cons. Put your recommendation first, marked `(Recommended)`.
  - Make each `➕` and `➖` a real gain or loss for the user against the other options. Leave out remarks that only describe an option.
    - Such as how small it is.
  - A last `*Why I recommend 1:*` bullet.
- Ask each question only there, not also earlier in the reply.

Example:

```markdown
**TL;DR**

- 🔄 **Changed:** The retry limit is now 3.
  - `src/retry.ts:12` reads it from the config.
- ➡️ **Next:** I run the full suite once you pick a unit.

### ❓ Question: timeout unit

`30` reads as seconds in one caller and milliseconds in another. The answer sets both.

- **1. Seconds (Recommended)**: every caller reads `30` as 30 s.
  - ➕ Matches the docs.
  - ➖ Two callers need a one-line fix.
- **2. Milliseconds**: every caller reads `30` as 30 ms.
  - ➕ No caller changes.
  - ➖ Contradicts the docs.
- *Why I recommend 1:* The docs already say seconds.
```
