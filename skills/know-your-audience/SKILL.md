---
name: know-your-audience
description: Use when writing text that people other than the user will read, such as commit messages, pull request bodies, review replies, ticket comments, chat messages, docs, code comments or docstrings.
disable-model-invocation: true
user-invocable: false
---

# Know your audience

Write text that other people read for its reader and its destination. Replies to the user follow `agent-stack:straight-answers` instead.

## Every destination

- Before you reply, read the whole thread, and check each claim against its source, such as the code, the diff or the ticket.
- Lead with the outcome or what the reader must do. Do not restate their request, or list back what they asked for.
- Add a sentence only for what went wrong, what differs from the request, or what the reader must still do.
- Before drafting or suggesting a message, check that it was not already sent. Read what was sent since the request, in this conversation and in the destination. When it was sent, draft nothing, and treat the request as done.
  - A request to message a third person, such as "can you ping Z": look in the chat with Z too, not only in the thread where they asked.
- When no tool can read the destination, ask the user whether it was sent, instead of drafting.
- When someone asked for a small action that is now done, write nothing, and suggest a ✅ reaction on their message instead. Write a reply only when it carries more than "done": an outcome that differs from the request, a question, a link they cannot find otherwise, or a decision.
  - Small actions: "can you also request a review from X", "can you add Y to the ticket", "can you ping Z".
- Leave no sentence open to two readings.
  - Put "only" and "not" next to the word they change. Point "this" and "which" at one noun, never at a whole clause. Leave out slashes, "(s)" and Latin abbreviations, such as "e.g.". Write link text that says where the link goes.
- Do not cite rule files, skills, private notes or local paths. The reader cannot open them, and the reason must stand on its own.
- Write for the reader: their role, their team, whether they own the code.
- When a team skill or a repository file sets rules for a destination, read it first. It wins over this skill.

## Destinations

Correct all text of a change once, just before it ships, with `agent-stack:unslop` or `agent-stack:hard-unslop`, as its row below says.

- Shipping: a commit, a push, a pull request, a message sent.
- Correct a message before showing the draft for approval.

| Destination | Shape | Correct with |
|---|---|---|
| Commit message | The project's subject format; the body says why | `unslop` |
| Pull request title and body | The repository's template and guide | `hard-unslop` |
| Review reply | "Done in <short SHA>" for an agreed fix; otherwise the disagreement and its reason, or the answer. Leave out what the diff shows. | `unslop` |
| Ticket comment | The outcome and where to see it, such as "Done, it's available for testing on staging again." Link the pull request. | `unslop` |
| Chat message, email | Short and plain, a line break where the thought changes, people named by handle | `hard-unslop` |
| Docs | "Docs" below | `hard-unslop` |
| Code comment, docstring | The reason, constraint or unit that the code cannot show, not a restatement of the code | `unslop` |

- Do not correct code, quotes, generated and vendored files, or text written by someone other than the user or you.
- Fragments are fine in commit subjects, pull request titles, headings and tables.
- Keep emoji that a repository template requires.
- Hurry rule: use `unslop` wherever the table says `hard-unslop`.

## Docs

- Say what the thing is and what the reader can do with it.
- Give one runnable example, with its result.
- Check every command, path and default against the code. Give each count or file tree the command that regenerates it.
- Keep each fact on one page, and link to it from the others.
- Keep each section to one kind, and shape it for that kind. Separate kinds into sections, not into new documents, because the project's rules or templates decide which documents exist.
  - Kinds: a tutorial, steps to a goal, facts to look up, the reasons behind a design.
- Write a procedure as numbered steps, one action each, with the common case first, and each condition or warning before the step it guards.
