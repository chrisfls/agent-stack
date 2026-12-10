---
name: harnesses
description: Use when a step needs a harness's own tool, such as starting an agent or a thread, moving to a worktree, handing work to another thread, finding earlier sessions, opening a pull request, or running the app for the user to try.
disable-model-invocation: true
user-invocable: false
---

# Harnesses

The stack supports three harnesses. Your system prompt names yours.

| Harness | What the user sees |
|---|---|
| Amp | Amp's terminal or editor extension, with its threads on ampcode.com |
| Claude Code | Claude Code's terminal or desktop app |
| Claude Code in T3 Code | T3 Code's desktop app, which runs Claude Code sessions as threads, each in a project folder or a worktree. Its own tools start with `t3_` or `mcp__t3-code__`. |

## Operations

Use your harness's column. Claude Code in T3 Code uses the Claude Code column, except where its own column has an entry.

| Operation | Amp | Claude Code | Claude Code in T3 Code |
|---|---|---|---|
| Start a subagent with a model and thinking | `Task`, which runs on the thread's model and thinking; see "Amp's agents" | The Agent tool's `model` and `effort` | `delegate_task`, with the model and its options in its target, for another provider or a separate checkout |
| Start an agent on a branch in a new worktree | `create_thread` with a worktree, on a runner | The Agent tool with `isolation: "worktree"`, briefed to switch to its branch | `create_threads`, with a worktree on the branch |
| Move this thread to a new worktree | `git worktree add`, then work there | `EnterWorktree` | `t3_worktree_handoff` |
| Hand work to the thread in another worktree | Ask the user to pass it on | Find the session with `ListAgents`, and send it a self-contained brief with `SendMessage` | Find the thread with `t3_thread_search`, and send it a self-contained brief with `t3_thread_send` |
| Find earlier sessions on a ticket or branch | `amp threads search <ticket or branch>`, then `amp threads markdown <thread>` | Search the session transcripts under `~/.claude/projects/` for it | `t3_thread_search`, then `t3_thread_read` |
| Open a pull request | `gh pr create --draft` | `gh pr create --draft` | `pull_request_create`, which links the thread to it |
| Wait for CI | `gh pr checks <number> --watch` | `gh pr checks <number> --watch` | `watch_pull_request` |
| Run the app for the user to try | A portal from the thread's orb; see "Amp's portals" | Start it on this machine, and give the user its local URL | |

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
