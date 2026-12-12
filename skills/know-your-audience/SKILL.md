---
name: know-your-audience
description: Use when writing text that people other than the user will read, such as commit messages, pull request bodies, review replies, ticket comments, chat messages, docs, code comments, docstrings, or instructions for agents.
disable-model-invocation: true
user-invocable: false
---

# Know your audience

Write text that other people read for its reader and its destination. Replies to the user follow `chrisfls-stack:straight-answers` instead.

## Every destination

- Before you reply, read the whole thread, and check each claim against its source, such as the code, the diff or the ticket.
- Lead with the outcome or what the reader must do. Do not restate their request, or list back what they asked for.
- Add a sentence only for what went wrong, what differs from the request, or what the reader must still do. Leave out their routine steps, such as merging stacked pull requests.
- Leave no sentence open to two readings.
  - Put "only" and "not" next to the word they change. Point "this" and "which" at one noun, never at a whole clause. Leave out slashes, "(s)" and Latin abbreviations, such as "e.g.". Write link text that says where the link goes.
- Back each claim the reader cannot check in the diff with a link to its source: the code's lines at a pushed commit, never at a branch, or the ticket, doc or message that sets a business rule.
- Do not cite rule files, skills, private notes or local paths. The reader cannot open them, and the reason must stand on its own.
- Write for the reader: their role, their team, whether they own the code.
- When a team skill or a repository file sets rules for a destination, read it first. It wins over this skill.

## Destinations

Correct all text of a change once, just before it ships, with `chrisfls-stack:unslop` or `chrisfls-stack:hard-unslop`, as its item below says.

- Shipping: a commit, a push, a pull request, a message sent.
- Correct a message before showing the draft for approval.

- Commit message: shape is the project's subject format, and the body says why. Correct with `unslop`.
- Pull request title and body: shape is the repository's template and guide. Correct with `hard-unslop`.
- Review reply: shape is in `references/review-replies.md`. Correct with `hard-unslop`.
- Ticket comment: shape is in `references/ticket-comments.md`. Correct with `unslop`.
- Chat message, email: shape is in `references/chat-messages.md`. Correct with `hard-unslop`.
- Docs: shape is in `references/docs.md`. Correct with `hard-unslop`.
- Code comment, docstring: shape is in `references/code-comments.md`. Correct with `unslop`.
- Agent instructions: an agent instruction file, a skill, a prompt, a subagent's brief. Shape is in `references/agent-instructions.md`. Correct the committed ones with `unslop`.

- Do not correct code, quotes, generated and vendored files, or text by someone other than the user or you.
- Fragments are fine in commit subjects, pull request titles, headings and tables.
- Keep emoji that a repository template requires.
- Hurry rule: use `unslop` wherever the list says `hard-unslop`.
