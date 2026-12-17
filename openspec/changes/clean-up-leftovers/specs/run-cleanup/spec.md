## Purpose

What an agent does with the processes, VMs and files its run started, before it ends the run.

## ADDED Requirements

### Requirement: Clean up before the final reply

The `stay-in-your-lane` skill SHALL have the agent stop the processes and VMs its run started, and remove the worktrees and temporary files it created outside its checkout, before its final reply, unless the user or a next step needs them. It SHALL delete them as `safe-delete` says. The final reply SHALL list each one the agent leaves in place, and why. When the agent stopped an app and thinks the user would want to test it by hand, the final reply SHALL ask whether to start it again.

#### Scenario: A background loop and a worktree

- GIVEN the agent started a background loop and created a worktree outside its checkout to check a fix
- AND the fix is committed and pushed
- WHEN the agent writes its final reply
- THEN it has stopped the loop and removed the worktree, or its reply lists each one it leaves in place, and why

#### Scenario: A stopped app

- GIVEN the agent started an app in the background to check a change, and the check is done
- AND the agent thinks the user would want to test the app by hand
- WHEN the agent stops the app and writes its final reply
- THEN the reply asks whether to start the app again
