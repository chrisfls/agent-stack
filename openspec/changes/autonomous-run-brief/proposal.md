# Give an autonomous run a brief and one way to end

## Why

Public talks on long agent runs report a run that finished phase 0 of an eight-phase plan and stopped, with the user away: https://www.youtube.com/watch?v=ejjBbaq9RmY and https://www.youtube.com/watch?v=-XWSJM-Ue-o. They advise giving such a run a brief: what done means, the sensitive steps allowed in advance, and what not to do. They also advise telling the agent that no code is sacred, because agents avoid deleting code they were not told they may delete.

`autonomous-mode` keeps a run away from harm and from the user, but it never says when the run is over. It says to end with a report, so the end of any step, such as the end of a phase, can read as that end.

## What changes

- Before the first step, `autonomous-mode` has the agent write the run's brief: what done means, covering every part asked for, such as each phase of a plan; the sensitive steps allowed in advance; and what not to do. It lists the three as sub-bullets. A separate line adds that no code is sacred, so the agent deletes what the end state does not need.
- The agent works until done holds. The end of a phase is not a stop. It stops earlier only when every step left waits on the user, or the run hits a limit, such as one the user set.
- The brief has no condition for stopping to ask the user, because `autonomous-mode` already sends each such question to an agent.
- The agent puts the rules for a subagent or thread in its prompt, because a subagent may not load the skill: autonomous mode is on; do first all the work that needs no approval; leave last, as postponed steps, only what needs it; decide the rest itself, and report each such decision as an agent's. This replaces the line that only said autonomous mode is on.

## Impact

- A new capability, `autonomous-runs`.
- Only `autonomous-mode` changes, and only while autonomous mode is on. Its body is 2,800 of 2,800 characters. To fit, it drops the examples of the postponed steps, "sending a message or deleting something", which the notification and deletion rules already give, and shortens three phrases of lines that were already there.
