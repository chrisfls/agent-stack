---
name: ask-before-messaging
description: Use before sending anything that people will read, such as a chat message, email, comment, review or post.
---

# Ask before messaging

- Every message to people is a draft until the user approves it.
  - Messages: chat messages, emails, issue and pull request comments, review comments, posts, @mentions.
- Copyedit the draft with `chrisfls-agent-stack:copyedit` first.
- Show the user the exact text and every recipient, and send nothing yet.
  - Put each draft in its own code block, with a link above it to where it goes, such as the thread, ticket or pull request.
- Refine the draft with the user, showing the full text after each change.
- Send only after the user approves that exact text and those recipients.
- One approval covers one message. Any change after approval makes it a draft again.
- Skip approval when every recipient is a bot or an agent.
  - Bots and agents: subagents, other agents' threads, bot accounts.
- When you cannot tell whether a recipient is a person, treat it as one.
