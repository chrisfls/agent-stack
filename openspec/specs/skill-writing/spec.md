# skill-writing Specification

## Purpose

How agents word the lines of a skill, so that a reader takes each one a single way.

## Requirements

### Requirement: A line reads one way

The `writing-skills` repository skill SHALL have the agent name, in each skill line it writes, who acts, on what and when, as pattern 15 of `ai-writing-patterns` says, and write the object out instead of "it" or "each one". It SHALL have the agent move a condition that sits in a trailing purpose into the "if" clause. Before each commit, the agent SHALL reread each new line under its parent and fix what reads two ways or clashes with its parent.

#### Scenario: A sub-bullet about what a run leaves in place

- GIVEN a bullet that tells the agent to stop the processes it started and remove the worktrees and temporary files it created
- WHEN the agent drafts a sub-bullet that makes it list in its final reply what it left in place
- THEN the sub-bullet names the processes, VMs, worktrees and files, not "each one"

#### Scenario: A condition in a trailing purpose

- GIVEN a sub-bullet that tells the agent to ask whether to start a stopped app again, "for the user to test by hand"
- WHEN the agent rereads the sub-bullet under its parent
- THEN the "if" clause holds the condition, such as "if you stopped an app and the user will test it by hand"
- AND no purpose clause at the end carries it

### Requirement: A rule covers its class

The `writing-skills` repository skill SHALL have the agent word a new rule for the class of cases it covers, and not in the terms of the request or example that prompted it.

#### Scenario: A request that names one case

- GIVEN a request for a rule that names one case, such as a client project's pull requests and the user's own repositories
- WHEN the agent writes the rule
- THEN the rule names the class the case belongs to, such as a text's organization and a personal repository
- AND the request's case appears at most as an example
