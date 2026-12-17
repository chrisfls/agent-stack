# Clean up what a run started before the final reply

## Why

A public talk on agent runs reports agents that filled an 8 TB drive with throwaway files, a second machine that went from 4 TB free to about 15 GB, and a VM left running that its owner did not know about: https://www.youtube.com/watch?v=9KvI-zg4mfo. These are anecdotes, but the cause is common: nothing tells an agent to stop or remove what it started once the work is done.

`safe-delete` says how to delete, and loads only when the agent has already decided to delete something. No skill says to look for leftovers at the end of a run.

## What changes

- `stay-in-your-lane`, which loads when a task starts, gets one rule: before the final reply, stop the processes and VMs the run started, and remove the worktrees and temporary files it created outside its checkout, unless the user or a next step needs them. Deleting follows `safe-delete`.
- The reply lists each one left in place, and why. The agent judges from context whether the user will want to test an app by hand: the change shows in the running app, or the user has been checking the app themselves. If so, it keeps the app running and says how to reach it, or, when it already stopped it, the reply asks whether to start it again. The maintainer asked for this on pull requests #72 and #71.
- No script and no disk check. A check of free disk space fits a machine that runs agents unattended, not every run.

## Impact

- A new capability, `run-cleanup`.
- Only `stay-in-your-lane` changes. Its body grows by 628 characters, to 1,957 of 2,800.
