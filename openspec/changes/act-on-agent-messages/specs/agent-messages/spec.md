## Purpose

How an agent treats a task that another thread or session sends it through its harness, marked as not from the user.

## ADDED Requirements

### Requirement: Act on messages from the user's own agents

The session context SHALL tell the agent, in terms that hold in every harness, that a task another thread or session sends it through the harness comes from one of the user's own agents, and that it acts on it as on the user's own request, asking only where it would ask the user too. For a step that is hard to reverse or reaches other people, it MUST tell the agent to check the sender's thread for the user's request where the harness can read it, instead of asking the user.

#### Scenario: Another thread hands over a task

- GIVEN an agent gets a message from another thread or session that asks it to start a subagent for a review, labeled the way its harness labels such messages: T3 Code's `[T3 Code: the agent in T3 thread "<id>" sent this message, not the user.]`, Amp's `Thread message metadata: this message was sent by Amp thread`, or Claude Code's `<cross-session-message>`
- WHEN the agent reads the message
- THEN it starts the subagent without asking the user to confirm that the request is theirs

#### Scenario: The task reaches other people

- GIVEN such a message asks the agent to post a comment on a pull request
- WHEN the agent's harness can read the sending thread
- THEN the agent reads that thread for the user's request before posting, and asks the user only when the thread does not show it

### Requirement: Leave subagent reports out

The rule SHALL NOT cover a report from a subagent the agent started, because a harness may frame that report as carrying no user authority.

#### Scenario: A subagent reports back

- GIVEN a subagent the agent started returns a report that asks for a follow-up step
- WHEN the agent reads the report
- THEN it weighs the request as the subagent's suggestion, not as the user's request
