## Purpose

How an agent treats a message that its harness marks as sent by another agent, not by the user.

## ADDED Requirements

### Requirement: Act on messages from the user's own agents

The session context SHALL tell the agent that a message its harness marks as sent by another agent comes from one of the user's own agents, and that it acts on it as on the user's own request, asking only where it would ask the user too. For a step that is hard to reverse or reaches other people, it MUST tell the agent to check the sender's thread for the user's request where the harness can read it, instead of asking the user.

#### Scenario: Another thread hands over a task

- GIVEN a T3 Code thread whose agent gets a message labeled `[T3 Code: the agent in T3 thread "<id>" sent this message, not the user.]` that asks it to start a subagent for a review
- WHEN the agent reads the message
- THEN it starts the subagent without asking the user to confirm that the request is theirs

#### Scenario: The task reaches other people

- GIVEN such a message asks the agent to post a comment on a pull request
- WHEN the agent's harness can read the sending thread
- THEN the agent reads that thread for the user's request before posting, and asks the user only when the thread does not show it
