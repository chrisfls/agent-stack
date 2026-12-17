# Brief reviewer agents to disagree, run the change, and use another family

## Why

An agent that starts another agent to check a result tends to brief it like the author: same goal, same model, reading the same diff. Such a reviewer finds what the author would have found.

Public reports show what changes that:

- Opposed goals. One model was told to delete useless tests. A second model, told to look for value in what was deleted, found deletions that dropped tests guarding against bugs ([video](https://www.youtube.com/watch?v=TWoS5Nmyoc8)).
- Running the change. Reviewers that ran the code, not only read it, found three real security holes in a sharing feature ([same video](https://www.youtube.com/watch?v=TWoS5Nmyoc8)).
- Another model family. On eight open pull requests, reviewers from three families found 23, 9 and 16 issues, which barely overlapped ([video](https://www.youtube.com/watch?v=DbWL6Zs2j_g)). Models of one family act like one person at different times of day.

These are a few runs each, not controlled studies. The maintainer asked for all three.

`orchestrate` already says to check each result against its brief before trusting it, and `right-size-agents` already maps its picks to other families, so the only gap is how to brief the reviewer.

## What changes

- Step 5 of `orchestrate` gains one bullet and a sub-bullet: a reviewer gets a goal opposed to the author's, runs the change, and, when the user has access to one, prefers a reviewer from a different model family than the author's. A sub-bullet adds that when the harness can't start one, an installed agent tool that can is used when the user's own rules or skills explicitly allow it. Otherwise the agent asks the user first, or postpones it as a step that needs approval while autonomous mode is on.

## Left out

- Letting the reviewer question the author directly: `orchestrate` sends every exchange through the leading thread, and a reviewer can still ask it.
- Scoring a change by how likely a named person is to approve it: it needs that person's writing, which is personal data, so it belongs in a plugin that holds a person's data.
- Measuring each reviewer's noise: it needs a set of known-clean and known-buggy changes to review, which the stack does not have.
- Adding an operation to `skills/harnesses` for starting another agent tool: the sub-bullet names no tool, and the agent finds what is installed.
- Budgeting reviewers by subscription: which plans a user pays for is their own data, so the skill only says "if the user has access to one".

## Impact

- New capability `reviewer-agents`.
- Only `skills/orchestrate/SKILL.md` changes, by one bullet and its sub-bullet. It loads when the user runs it, and when `right-size-agents` sends an agent to it before starting a subagent.
