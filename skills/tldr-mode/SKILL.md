---
name: tldr-mode
description: Use when the user calls it to turn TL;DR summaries on or off.
disable-model-invocation: true
---

# TL;DR mode

TL;DR mode ends a long reply with a short digest. It starts off, unless the session's context or `chrisfls-stack:chrisfls-mode` turns it on, and lasts until the end of the conversation. When the conversation is summarized, say in the summary whether it is on. When the user calls this skill, turn it on when it is off, and off when it is on. Reading it for another reason changes nothing. Tell the user which it is now.

While it is on:

- End the last message of a turn with a `**TL;DR**` section only when the user would not read all of it: it reports several changes, findings or decisions, and runs past about 25 lines. Write nothing after it.
  - Leave it out of a short reply, a single result or a plain answer, even after a lot of work, because it would only repeat the reply.
  - Leave it out while work you wait for still runs.
- Write it as one to four bullets, each starting with `🔄 **Changed:**`, `🔎 **Found:**`, `❌ **Failed:**` or `➡️ **Next:**`, each with at most two child bullets of evidence, with `file:line` for code.
- Make each bullet clear without the rest of the reply, so never "see above".
- Keep it to about 8 lines.
- Put each open question at the end of the reply, after any TL;DR, under its own `### ❓ Question: <short title>` heading:
  - A `*Context:*` bullet: what you found, and what the answer changes.
  - One `**1. <name>**` bullet per option, saying what it changes, with `➕` and `➖` child bullets for its pros and cons. Put your recommendation first, marked `(Recommended)`.
  - Make each `➕` and `➖` a real gain or loss for the user against the other options. Leave out remarks that only describe an option, such as how small it is.
  - A last `*Why I recommend 1:*` bullet.
- Ask each question only there, not also earlier in the reply.

Example:

```markdown
**TL;DR**

- 🔄 **Changed:** The retry limit is now 3.
  - `src/retry.ts:12` reads it from the config.
- ➡️ **Next:** I run the full suite once you pick a unit.

### ❓ Question: timeout unit

- *Context:* `30` reads as seconds in one caller and milliseconds in another. The answer sets both.
- **1. Seconds (Recommended)**: every caller reads `30` as 30 s.
  - ➕ Matches the docs.
  - ➖ Two callers need a one-line fix.
- **2. Milliseconds**: every caller reads `30` as 30 ms.
  - ➕ No caller changes.
  - ➖ Contradicts the docs.
- *Why I recommend 1:* The docs already say seconds.
```
