# Claude Code in T3 Code

T3 Code's desktop app runs Claude Code sessions as threads, each in a project folder or a worktree. Its own tools start with `t3_` or `mcp__t3-code__`. Claude Code's tools work here too.

## T3 Code's threads

Each thread is one chat in the user's sidebar, with its subagents inside it. A thread per branch or pull request of a stack fills the sidebar.

- Keep one thread per ticket, on the repository's own checkout, not on a worktree.
- Work on each branch in a worktree all the same: from this thread with `EnterWorktree`, or through subagents with their own worktrees.
- Start a new top-level thread only for a ticket, as `agent-stack:stay-in-your-lane` says, or when the user asks.
- Move this thread to a worktree only when the user asks.

## Start a subagent with a model and thinking

- The Agent tool's `model` and `effort`.
- `delegate_task`, with the model and its options in its target, for another provider or a separate checkout.

## Start an agent on a branch in a new worktree

- `delegate_task` with `isolation: "worktree"`, briefed to switch to its branch, because its checkout starts at this thread's commit.
- `create_threads` starts threads in this checkout, so use it only when the user asks for new threads.

## Move this thread to a new worktree

- `EnterWorktree`, so that the thread stays on the repository.
- Use `t3_worktree_handoff` only when the user asks to move the thread itself.

## Hand work to another thread

- Find the thread with `t3_thread_search`, and send it a self-contained brief with `t3_thread_send`.

## Find earlier sessions on a ticket or branch

- `t3_thread_search`, then `t3_thread_read`.

## Start a thread for a ticket

- `t3_thread_launch`, with the name as `title` and the brief as `message`.

## Name this thread after the ticket

- `t3_thread_update`, with the title `<ticket ID> · <short ticket title>`.

## Open a pull request

- `pull_request_create`, which links the thread to it.

## Wait for CI

- `watch_pull_request`, then end the turn.
- A thread that another thread started does not wait: it ends with the checks' state in its last line, and the thread that started it waits.

## Run the app for the user to try

- Start it on this machine, and give the user its local URL.

## Drive a browser or a desktop app

- T3 Code's built-in browser, the `preview_*` tools, for a page.
- For a desktop app, ask the user which tool to use.

## Sign in to a page

- A secret prompt: `request_secret` asks the user in a private card. Use `delivery: "file"` for a command, and read the file only inside that command, such as `"$(cat <file>)"`. The default, a one-use `secretRef`, is for a T3 Code tool that takes one.
