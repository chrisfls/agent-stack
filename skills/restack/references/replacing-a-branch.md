# Replacing a branch

A replacement takes the place of the branch it replaces. Keep this order, so that two open pull requests never share a base and fork the stack:

1. Close the old pull request.
2. Delete the old branch on the remote, then locally, with its worktree.
3. Create the replacement from the branch below, or from the default branch when there is none or it merged.
4. Retarget the pull request above to the replacement.
5. Restack the branches above when step 2 of "Steps" allows it.
