# Several branches

The steps of `ship-task` when the plan has more than one branch.

1. Show the user the plan, with each branch's slice and base, and wait for approval, because it starts one agent per branch.
2. For each branch, lowest first, create its worktree from its base and start a thread there, once the branch below has pushed. Brief it to follow `chrisfls-agent-stack:ship-slice`, with the ticket or request, its slice, its base, the user's decisions, and whether PR mode is on.
   - T3 Code: `create_threads`, with a worktree on the branch.
   - Amp: `create_thread` with a worktree, on a runner.
3. Collect each thread's last line, and report branch by branch.
