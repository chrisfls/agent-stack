# Retargeting and merging

- The branch below got new commits: the base of the pull request above stays the same. Merge `origin/<branch below>` into the branch above.
- The branch below merged: the base of the pull request above becomes the default branch. Merge `origin/<default branch>` into the branch above.
- The branch below was replaced: the base of the pull request above becomes the replacement. Merge `origin/<replacement>` into the branch above.
- When a merged branch was deleted, GitHub has often retargeted the pull request above already. Read its base before changing it with `gh pr edit <number> --base <branch>`.
