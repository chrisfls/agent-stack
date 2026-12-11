---
name: harnesses
description: Use when a step needs a harness's own tool, such as starting an agent or a thread, naming a thread, moving to a worktree, handing work to another thread, finding earlier sessions, opening a pull request, waiting for CI, running the app for the user to try, or driving a browser or a desktop app.
disable-model-invocation: true
user-invocable: false
---

# Harnesses

The stack supports three harnesses. Your system prompt names yours.

- Amp: Amp's terminal, editor extension or web app. Each thread runs in an orb or on a runner, as "Amp's orbs and runners" says.
- Claude Code: Claude Code's terminal or desktop app.
- Claude Code in T3 Code: T3 Code's desktop app, which runs Claude Code sessions as threads, each in a project folder or a worktree. Its own tools start with `t3_` or `mcp__t3-code__`. Keep its threads tidy, as "T3 Code's threads" says.

## Operations

Follow your harness's entry. Claude Code in T3 Code follows the Claude Code entry when it has none of its own.

### Start a subagent with a model and thinking

- Amp: `Task` when this thread's model and thinking fit the job, because it runs on them. Otherwise `create_thread`, in the agent mode from `list_agent_modes` that fits, and wait for it with `wait_for_threads`. See also "Amp's agents".
- Claude Code: the Agent tool's `model` and `effort`.
- Claude Code in T3 Code: `delegate_task`, with the model and its options in its target, for another provider or a separate checkout.

### Start an agent on a branch in a new worktree

- Amp, in an orb: `create_thread` for a child thread in an orb, which gets its own working copy, briefed to check out its branch from its base. Wait for it with `wait_for_threads`.
- Amp, on a runner: `create_thread` with `executor: "runner"`, the `runner_id` and a `worktree` name, so that Amp starts it in a new worktree, briefed to switch to its branch. Wait for it with `wait_for_threads`.
- Claude Code: the Agent tool with `isolation: "worktree"`, briefed to switch to its branch.
- Claude Code in T3 Code: `delegate_task` with `isolation: "worktree"`, briefed to switch to its branch, because its checkout starts at this thread's commit. `create_threads` starts threads in this checkout, so use it only when the user asks for new threads.

### Move this thread to a new worktree

- Amp, in an orb: create the branch in the orb's checkout, because no other thread uses it.
- Amp, on a runner: `git worktree add`, then work there.
- Claude Code: `EnterWorktree`.
- Claude Code in T3 Code: `EnterWorktree`, as in Claude Code, so that the thread stays on the repository. Use `t3_worktree_handoff` only when the user asks to move the thread itself.

### Hand work to another thread

- Amp: find the thread as "Find earlier sessions" says, and send it a self-contained brief with `send_thread_message`. A paused orb wakes up to run it.
- Claude Code: find the session with `ListAgents`, and send it a self-contained brief with `SendMessage`.
- Claude Code in T3 Code: find the thread with `t3_thread_search`, and send it a self-contained brief with `t3_thread_send`.

### Find earlier sessions on a ticket or branch

- Amp: `amp threads search <ticket or branch>`, then `amp threads markdown <thread>`. Read a thread whose link you have with Amp's Read Thread tool.
- Claude Code: search the session transcripts under `~/.claude/projects/` for it.
- Claude Code in T3 Code: `t3_thread_search`, then `t3_thread_read`.

### Start a thread for a ticket

Name it `<ticket ID> · <short ticket title>`, such as `ABC-123 · Hello, World`, and brief it with the user's request.

- Amp: create a Space for the ticket with `amp spaces create "<name>" --project <project> --goal "<ticket title>"`, then start its first thread with the brief by passing `--space <Space>` to `amp` in execute mode. The Space's agent starts the ticket's other threads.
- Claude Code: ask the user to start a session for it, because Claude Code cannot start one.
- Claude Code in T3 Code: `t3_thread_launch`, with that `title` and the brief as `message`.

### Name this thread after the ticket

- Amp and Claude Code: no step, because they name their threads themselves. In Amp, the ticket's Space carries the name.
- Claude Code in T3 Code: `t3_thread_update`, with the title `<ticket ID> · <short ticket title>`.

### Open a pull request

- Amp: `gh pr create --draft`.
- Claude Code: `gh pr create --draft`.
- Claude Code in T3 Code: `pull_request_create`, which links the thread to it.

### Wait for CI

- Amp: `gh pr checks <number> --watch`.
- Claude Code: `gh pr checks <number> --watch`.
- Claude Code in T3 Code: `watch_pull_request`, then end the turn. A thread that another thread started does not wait: it ends with the checks' state in its last line, and the thread that started it waits.

### Run the app for the user to try

- Amp, in an orb: a portal, as "Amp's portals" says.
- Amp on a runner, Claude Code, and Claude Code in T3 Code: start it on this machine, and give the user its local URL.

### Drive a browser or a desktop app

- Amp, in an orb: Amp's built-in `browser-use` skill, for a page. It drives the Chrome on the orb's Desktop with the `agent-browser` that Amp installs there. To test a dev server, Amp's `using-agent-browser` skill instead.
- Amp, on a runner: ask the user which tool to use.
- Claude Code: Claude in Chrome, the `mcp__claude-in-chrome__*` tools, for a page, in the user's Chrome with their sign-ins. Computer use, the `mcp__computer-use__*` tools, for a desktop app, where the desktop app offers it.
- Claude Code in T3 Code: T3 Code's built-in browser, the `preview_*` tools, for a page.
- Where your harness has no tool that fits, ask the user which to use, and ask before installing one.
- When a page asks for a sign-in, stop and ask the user. Never enter credentials.

## T3 Code's threads

Each thread is one chat in the user's sidebar, with its subagents inside it. A thread per branch or pull request of a stack fills the sidebar.

- Keep one thread per ticket, on the repository's own checkout, not on a worktree.
- Work on each branch in a worktree all the same: from this thread with `EnterWorktree`, or through subagents with their own worktrees.
- Start a new top-level thread only for a ticket, as `agent-stack:stay-in-your-lane` says, or when the user asks.
- Move this thread to a worktree only when the user asks.

## Amp's orbs and runners

- An orb is a cloud machine that belongs to one thread, with its own clone of the repository, so no other thread changes its files. `AMP_ORB` is set inside one.
- An orb pauses when its thread is idle, and wakes with its files and services when the thread gets a message.
- A runner is an Amp process on the user's machine. Its threads share that machine's checkouts, as in the other harnesses.

## Amp's portals

A portal is a URL to a web server in the thread's orb. People with access to the thread can open it.

- Start the servers that the repository declares in `.amp/services.yaml` with `amp orb services ensure`. Otherwise, start one with `amp orb service start app --command '<command>' --portal --title App`.
- Make the server listen on `$PORT`, and start it only with `amp orb service`, because a server started with `&` or `nohup` gets no portal.
- Give the user the URL that the command prints, never a localhost URL.
- The orb pauses when idle, and the server starts again when someone opens the portal.

## Amp's agents

- Where Amp's official plugins are installed, use their agents instead of `Task`.
  - `finder` searches the workspace, and `librarian` reads other repositories. Both run on Haiku at the lowest thinking.
  - `oracle` reviews code and advises on hard decisions. It runs on Opus at medium thinking.
- Install Amp's plugins only when the user asks, with `amp plugins add @amp/<name>`, without `--auto-update`, because an update overwrites the edited model. Then set `MODEL` and `REASONING_EFFORT` at the top of each file.
  - `amp plugins show-agent-options --json` lists the values.
