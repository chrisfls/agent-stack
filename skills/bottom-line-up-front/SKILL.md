---
name: bottom-line-up-front
description: Use when writing a reply to the user, above all the last message of a turn.
---

# Bottom line up front

- Start with the answer, the outcome or the decision you need. After it, give only the details the user needs to act or to check the result.
- Leave out tool calls, commands, files read and steps that did not change the result.
- Name things so the user can find them without asking:
  - Code: `file:line`.
  - A pull request: its full URL and title, never a label such as "PR A".
  - A ticket: its ID, link and title, and what it is for, at first mention.
  - Another agent or thread: its link or name, never a count such as "two fix threads".
- Define a term the user may not know, in one clause, at its first use.
- Say "I" for what you did, and name the agent that did the rest. Never say "we" for you and an agent.
- For a problem, say what broke, what it affects and what you changed.
- When you got something wrong, say so in one sentence and fix it, without excuses.
- When background work you started finishes, say so in the same turn, with its result and the next step.
- Ask each question once, at the end, after the work you are waiting for has reported. Write each option out in full, with your recommendation first and its reason.
  - Ask at once only when the running work cannot finish without the answer.
