---
name: naming-things
description: Use when you must make up a name, or rename something, that the user has not named, such as a file, skill, function, branch or concept.
user-invocable: false
disable-slash-command: true
---

# Naming things

- Pick a clear name and move on, instead of stalling the work on it.
- Mark a name you invent as provisional only when it names a new concept or abstraction. Mark it in your reply, and with a `provisional name` comment where the format allows.
  - New concepts and abstractions: a module, type, skill, command or feature.
  - To settle provisional names later, the user runs [[skill:settle-names]].
- Leave small local names unmarked.
  - Small local names: variables, parameters and private helpers.
- Ask first only when a name is hard to change later.
  - Hard to change later: a public API.
- Rename what the user named only when asked.
- Never infer what a thing is or does from its name alone. Check the code, the docs or the thing itself, above all for a provisional name.
