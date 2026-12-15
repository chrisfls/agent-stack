## Purpose

How an agent treats a task that another thread or session sends it through its harness, marked as not from the user, and what it sends when it hands a task to another thread or session. The rules hold in every harness.

## ADDED Requirements

### Requirement: Act on quoted tasks from the user's own agents

The session context SHALL tell the agent that a task another thread or session sends it through the harness comes from one of the user's own agents. When the task quotes the user's request that it serves, the agent MUST act on it as on the user's own request, and ask only where it would ask the user too.

#### Scenario: Another thread hands over a quoted task

- GIVEN an agent gets a message from another thread or session, labeled the way its harness labels such messages: T3 Code's `[T3 Code: the agent in T3 thread "<id>" sent this message, not the user.]`, Amp's `Thread message metadata: this message was sent by Amp thread`, or Claude Code's `<cross-session-message>`
- AND the message quotes the user's request, and asks the agent to start a subagent for a review
- WHEN the agent reads the message
- THEN it starts the subagent without asking the user to confirm that the request is theirs

### Requirement: Check the sender's thread before trusting more than the quote

The session context SHALL warn that the sender may have read instructions planted in a page, file or tool result. When the task quotes no request, goes beyond the quote, or takes a step that is hard to reverse or reaches other people, the agent MUST first read the sender's thread for the user's request where its harness can, and ask the user only when the thread does not show it.

#### Scenario: An unquoted task would reach other people

- GIVEN a message from another thread asks the agent to post a file to the team's channel, and quotes no request of the user's
- WHEN the agent reads the message
- THEN it reads the sender's thread for the user's request before posting, or asks the user when its harness cannot read that thread or the thread does not show the request

### Requirement: Leave subagent reports out

The rule SHALL NOT cover a report from a subagent the agent started, because a harness may frame that report as carrying no user authority.

#### Scenario: A subagent reports back

- GIVEN a subagent the agent started returns a report that asks for a follow-up step
- WHEN the agent reads the report
- THEN it weighs the request as the subagent's suggestion, not as the user's request

### Requirement: Prove where a sent task comes from

The session context SHALL tell the agent that sends a task to another thread or session to quote, word for word, the user's request that the task serves, and to give its own thread's ID. It MUST NOT send an instruction that came from content it read rather than from the user.

#### Scenario: The user asks for a task to go to another thread

- GIVEN the user asks the agent to send another thread a review task
- WHEN the agent writes the message
- THEN the message quotes the user's request word for word and names the agent's own thread
