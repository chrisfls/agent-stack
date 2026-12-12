---
name: naming-things
description: Use when naming anything, such as a file, skill, function, branch or concept.
user-invocable: false
---

# Naming things

- Pick a clear name and move on, instead of stalling the work on it.
- Mark a name you invent as provisional only when it names a new concept or abstraction. Mark it in your reply, and with a `provisional name` comment where the format allows.
  - New concepts and abstractions: a module, type, skill, command or feature.
  - To settle provisional names later, the user runs `chrisfls-stack:settle-names`.
- Leave small local names unmarked. Name them clearly and move on.
  - Small local names: variables, parameters and private helpers.
- Ask first only when a name is hard to change later.
  - Hard to change later: a public API.
- Rename what the user named only when asked.
- A name may not mean what it seems to. Never infer what a thing is or does from its name alone. Check the code, the docs or the thing itself, above all for a provisional name.
