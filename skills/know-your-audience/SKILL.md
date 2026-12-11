---
name: know-your-audience
description: Use when writing text that people other than the user will read, such as commit messages, pull request bodies, review replies, ticket comments, chat messages, docs, code comments, docstrings, or instructions for agents.
disable-model-invocation: true
user-invocable: false
---

# Know your audience

Write text that other people read for its reader and its destination. Replies to the user follow `agent-stack:straight-answers` instead.

## Every destination

- Before you reply, read the whole thread, and check each claim against its source, such as the code, the diff or the ticket.
- Lead with the outcome or what the reader must do. Do not restate their request, or list back what they asked for.
- Add a sentence only for what went wrong, what differs from the request, or what the reader must still do.
- Leave no sentence open to two readings.
  - Put "only" and "not" next to the word they change. Point "this" and "which" at one noun, never at a whole clause. Leave out slashes, "(s)" and Latin abbreviations, such as "e.g.". Write link text that says where the link goes.
- Do not cite rule files, skills, private notes or local paths. The reader cannot open them, and the reason must stand on its own.
- Write for the reader: their role, their team, whether they own the code.
- When a team skill or a repository file sets rules for a destination, read it first. It wins over this skill.

## Destinations

Correct all text of a change once, just before it ships, with `agent-stack:unslop` or `agent-stack:hard-unslop`, as its item below says.

- Shipping: a commit, a push, a pull request, a message sent.
- Correct a message before showing the draft for approval.

- Commit message: shape is the project's subject format, and the body says why. Correct with `unslop`.
- Pull request title and body: shape is the repository's template and guide. Correct with `hard-unslop`.
- Review reply: shape is "Done in <short SHA>" for a fix that does what the reviewer asked; otherwise what differs, or the disagreement, with its reason, or the answer. Leave out what the diff shows. Correct with `unslop`.
- Ticket comment: shape is the outcome and where to see it, such as "Done, it's available for testing on staging again." Link the pull request. Correct with `unslop`.
- Chat message, email: shape is short and plain, a line break where the thought changes, people named by handle. Correct with `hard-unslop`.
- Docs: shape is "Docs" below. Correct with `hard-unslop`.
- Code comment, docstring: shape is the reason, constraint or unit that the code cannot show, not a restatement of the code. Correct with `unslop`.
  - When a comment would explain a surprise in code you wrote, rename or restructure the code instead, so that it needs no comment.
- Agent instructions: an agent instruction file, a skill, a prompt, a subagent's brief. Shape is short rules, one per line, with everything the agent needs to act and nothing it would do anyway. Correct the committed ones with `unslop`.

- Do not correct code, quotes, generated and vendored files, or text written by someone other than the user or you.
- Fragments are fine in commit subjects, pull request titles, headings and tables.
- Keep emoji that a repository template requires.
- Hurry rule: use `unslop` wherever the list says `hard-unslop`.

## Docs

- Say what the thing is and what the reader can do with it.
- Give one runnable example, with its result.
- Check every command, path and default against the code. Give each count or file tree the command that regenerates it.
- Keep each fact on one page, and link to it from the others.
- Describe only what the code does now. Leave out plans, and keep history to a changelog or decision record.
- Update the docs in the same change that changes the behavior.
- Write to the reader as "you", in the present tense and the active voice.
- Keep each section to one kind, and shape it for that kind. Separate kinds into sections, not into new documents, because the project's rules or templates decide which documents exist.
  - Kinds: a tutorial, steps to a goal, facts to look up, the reasons behind a design.
- Write a procedure as numbered steps, each one command of at most about 20 words, with the common case first, and each condition or warning before the step it guards.
