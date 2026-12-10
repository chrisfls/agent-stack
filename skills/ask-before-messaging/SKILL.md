---
name: ask-before-messaging
description: Use when drafting or sending anything that people will read, such as a chat message, email, comment, review or post.
---

# Ask before messaging

## Writing

- Lead with the outcome or what the reader must do. Do not restate their request, or list back what they asked for.
  - "Done, it's available for testing on staging again."
  - On a review comment: "Done in <short SHA>."
- Add a sentence only for what went wrong, what differs from the request, or what the reader must still do.
- Do not cite rule files, skills or private notes. The reader cannot open them, and the reason must stand on its own.
- Copyedit the draft with `chrisfls-agent-stack:copyedit`.

## Approval

- Every message to people is a draft until the user approves it.
  - Messages: chat messages, emails, issue and pull request comments, review comments, posts, @mentions.
- Show the user the exact text and every recipient, and send nothing yet.
  - Put each draft in its own code block, with a link above it to where it goes, such as the thread, ticket or pull request.
- Refine the draft with the user, showing the full text after each change.
- Send only after the user approves that exact text and those recipients.
- One approval covers one message. Any change after approval makes it a draft again.
- Skip approval when every recipient is a bot or an agent.
  - Bots and agents: subagents, other agents' threads, bot accounts.
- When you cannot tell whether a recipient is a person, treat it as one.
- Open a pull request as a draft. Mark it ready or request reviews only when the user asks, because both notify people.
