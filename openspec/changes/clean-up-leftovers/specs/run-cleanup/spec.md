## Purpose

What an agent does with the processes, VMs and files its run started, before it ends the run.

## ADDED Requirements

### Requirement: Clean up before the final reply

The `stay-in-your-lane` skill SHALL have the agent stop the processes and VMs its run started, and remove the worktrees and temporary files it created outside its checkout, before its final reply, unless the user or a next step needs them. It SHALL delete them as `safe-delete` says. The final reply SHALL list each one the agent leaves in place, and why. The agent SHALL judge from context whether the user will want to test an app by hand: the change shows in the running app, such as a page, a button or a flow, or the user has been checking the app themselves. If so, it SHALL keep the app running and say how to reach it, and if it already stopped the app, the final reply SHALL ask whether to start it again.

#### Scenario: A background loop and a worktree

- GIVEN the agent started a background loop and created a worktree outside its checkout to check a fix
- AND the fix is committed and pushed
- WHEN the agent writes its final reply
- THEN it has stopped the loop and removed the worktree, or its reply lists each one it leaves in place, and why

#### Scenario: A stopped app

- GIVEN the agent started an app in the background to check a change, and the check is done
- AND the change shows in the app, so the user will want to test it by hand
- AND the agent already stopped the app
- WHEN the agent writes its final reply
- THEN the reply asks whether to start the app again

#### Scenario: A running app and a visible change

- GIVEN the agent started an app to check a change that shows in it, and the app is still running
- WHEN the agent writes its final reply
- THEN it leaves the app running and the reply says how to reach it
