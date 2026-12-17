# Clean up what a run started before the final reply

## Why

A public talk on agent runs reports agents that filled an 8 TB drive with throwaway files, a second machine that went from 4 TB free to about 15 GB, and a VM left running that its owner did not know about: https://www.youtube.com/watch?v=9KvI-zg4mfo. These are anecdotes, but the cause is common: nothing tells an agent to stop or remove what it started once the work is done.

`safe-delete` says how to delete, and loads only when the agent has already decided to delete something. No skill says to look for leftovers at the end of a run.

## What changes

- `stay-in-your-lane`, which loads when a task starts, gets one rule: before the final reply, stop the processes and VMs the run started, and remove the worktrees and temporary files it created outside its checkout, unless the user or a next step needs them. Deleting follows `safe-delete`.
- The reply lists each one left in place, and why. When the run stopped an app and the agent thinks the user would want to test it by hand, the reply asks whether to start it again. The maintainer asked for this on pull request #72.
- No script and no disk check. A check of free disk space fits a machine that runs agents unattended, not every run.

## Impact

- A new capability, `run-cleanup`.
- Only `stay-in-your-lane` changes. Its body grows by 459 characters, to 1,788 of 2,800.
