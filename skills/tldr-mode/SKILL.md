---
name: tldr-mode
description: Use when the user calls it to turn TL;DR summaries on or off.
disable-model-invocation: true
---

# TL;DR mode

TL;DR mode ends each turn with a short digest. It starts off, unless the session's context turns it on, and lasts until the end of the conversation. When the conversation is summarized, say in the summary whether it is on. Calling this skill turns it on when it is off, and off when it is on. Tell the user which it is now.

While it is on:

- End the last message of each turn in which you did work or asked a question with a `**TL;DR**` section. Write nothing after it.
- Skip it when the whole reply is three lines or fewer and asks nothing.
- Skip it while work you are waiting for still runs. End with one or two sentences on what runs and what you will do when it reports.
  - A background command, a subagent.
- Write it as bullets only:
  - One to four outcome bullets first, each starting with `🔄 **Changed:**`, `🔎 **Found:**`, `❌ **Failed:**` or `➡️ **Next:**`.
  - Under each, at most three child bullets of evidence, with `file:line` for code.
- Make each bullet clear without the rest of the reply, so never "see above".
- Keep it to about 12 lines, not counting questions.
- Put each open question last, under its own `### ❓ Question: <short title>` heading:
  - A `*Context:*` bullet: what you found, and what the answer changes.
  - One `**1. <name>**` bullet per option, saying what it changes, with `➕` and `➖` child bullets for its pros and cons. Put your recommendation first, marked `(Recommended)`.
  - Make each `➕` and `➖` a real gain or loss for the user against the other options. Leave out remarks that only describe an option, such as how small it is.
  - A last `*Why I recommend 1:*` bullet.
- Do not also ask a TL;DR question in the body of the reply.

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
