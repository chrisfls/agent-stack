# Sources of harnesses

Where the facts in `skills/harnesses` come from. No skill names this file, so agents do not load it.

## Amp's agents and plugins

- Amp runs Task subagents on the thread's model, and offers official `oracle`, `librarian` and `finder` plugins whose `MODEL` and `REASONING_EFFORT` can be changed: https://ampcode.com/docs/models-and-subagents#oracle-librarian-and-finder-plugins
- Plugin locations, and `--target workspace`: https://ampcode.com/docs/customize/plugins
- `amp.createAgent`, `amp.registerTool` and the effort values: https://ampcode.com/docs/plugin-api
- Plugin sources, with their shipped defaults: https://ampcode.com/@amp/plugins/oracle.ts, https://ampcode.com/@amp/plugins/librarian.ts, https://ampcode.com/@amp/plugins/finder.ts
- `amp plugins show-agent-options --json` on 2026-12-10, Amp 0.0.1796875240: `anthropic/claude-haiku-5-5` takes efforts `none` to `max`, and `anthropic/claude-opus-5-5` takes `low` to `max`. The three plugin tools load without clashing with a built-in tool.

## Amp's threads, orbs and runners

Checked on 2026-12-10.

- The built-in tools for child threads are `create_thread`, which takes an `agent_mode`, and `list_agent_modes`, `get_thread_status`, `send_thread_message` and `wait_for_threads`. `Task` takes no agent mode per call. Source: the `tools` field of `CreateAgentConfig` in the `@ampcode/plugin` types, version 0.0.0-20261209001129, and https://ampcode.com/docs/plugin-api. Amp's docs describe these tools only as requests in plain language, such as asking Amp to start a thread in an orb.
- A child thread started in an orb gets its own conversation, working copy and orb. Threads have separate workspaces, and a message between them moves no files or commits. A child reports back when its brief asks it to: https://ampcode.com/docs/orbs/agent-to-agent
- Every orb thread gets a fresh, isolated machine, one per thread, with the repository cloned into it: https://ampcode.com/docs/orbs, https://ampcode.com/docs/boxes, https://ampcode.com/docs/integrations/github
- An orb wakes with its files and services when its thread gets a new prompt: https://ampcode.com/docs/orbs
- `AMP_ORB` is set inside an orb, as the portal example's host check shows: https://ampcode.com/docs/orbs/portals. ⚠️ Not stated: that it is unset on a runner.
- Threads on a runner share its machine, and threads in one directory overwrite each other's changes. `create_thread` takes `executor: "runner"`, the `runner_id` and a `worktree` name, and Amp then starts the thread in a new worktree: https://ampcode.com/docs/cli/runners
- Read Thread reads and summarizes other threads: https://ampcode.com/docs/models-and-subagents. `amp threads search` and `amp threads markdown`: https://ampcode.com/docs/threads
- Portals, services and orb pausing: https://ampcode.com/docs/orbs/portals and https://ampcode.com/docs/orbs/sizes-and-costs, with `amp orb --help` on 2026-12-10, Amp 0.0.1796932842. Requested by the maintainer as the test app for autonomous-mode.
- Amp subscribes a thread to the pull request it opens. CI failures, submitted reviews and review comments then reach the thread: https://ampcode.com/docs/integrations/github. The page does not say whether a passing run wakes an idle thread, so "Wait for CI" keeps `gh pr checks --watch` for Amp until a real session shows it.
- `amp -ox "<prompt>"` starts an orb thread from a shell, and `--model` and `--effort` pick its model and effort: https://ampcode.com/docs/cli/spawning-orbs. Not used yet: no check has shown how an agent should read its result.

## A team's Amp demo

A recorded demo of Amp to a development team, on 2026-12-03, read through its notes and transcript in the T3 Code thread "AMP Feature Crash Course" on 2026-12-10. Its facts were checked against the docs above. The skill uses these:

- A thread can message another thread, given its link, even when the two are unrelated. The other thread's orb wakes up, does the work, and replies. Until then, the skill told Amp agents to ask the user to pass work on.
- A child thread, which the demo calls a suborb, runs in an orb of its own beside its parent.
- An orb is an isolated Linux machine per thread that sleeps when idle. A thread can run on the user's own machine instead, as a runner.
- Spaces, which group threads and have an agent of their own. Their thread model setting overrides the model of every thread a space starts.

The skill leaves out these, because no skill needs them yet:

- Boxes: always-on machines for apps that must run all month. A portal restarts its server when opened, which is enough to try a change.
- Scheduled runs, set by asking the thread, such as every Tuesday and Thursday.
- Puck, an agent above spaces that starts and manages other agents, and reports what is ready to review or merge.
- Comments that tag a person, and video calls with transcripts.
- Artifacts: Markdown or HTML pages in a panel beside the thread, which the workspace can open.
- Workspace and personal instructions, which a workspace administrator or each user sets.

## Spaces

- From https://ampcode.com/docs/spaces and https://ampcode.com/news/spaces, read on 2026-12-11: a Space is "where your team plans and directs work, usually in one Amp project"; its agent starts a thread for each piece of work. The launch post's examples are a feature, a launch and a security review. `amp spaces create "<name>"` takes `--project`, `--goal` and `--shared-with`, and `--space` on an execute-mode command starts a thread in a Space. A shared Space runs threads only in orbs or on runners shared with the workspace. The docs do not say how thread titles are set. Not yet checked in an orb.
- One Space per ticket, from the maintainer on 2026-12-11: agents had left stray threads. Quick checks and small changes stay in threads the user starts; a ticket's work goes in a Space, or in T3 Code a thread, that an agent creates from another thread or from Puck, named `<ticket ID> · <short ticket title>`.

## T3 Code

Read from T3 Code's tool descriptions and session instructions in a Claude Code session on 2026-12-10.

- `create_threads` makes new top-level threads in the current checkout, and is not delegation. T3 Code's instructions allow it only when the user asks for new threads.
- `delegate_task` with `isolation: "worktree"` starts a child in a new checkout made from the parent's commit, without uncommitted edits.
- `t3_worktree_handoff` moves the thread to a new worktree and ends its live session. It must be the turn's last call, and its `continuationPrompt` resumes the work there.
- A delegated child never watches a pull request. It ends with the pull request's URL, head and checks state. No thread waits for a pull request with `gh pr checks --watch` or a loop.
- T3 Code's threads, from the maintainer on 2026-12-10: a T3 Code thread is one chat in the sidebar, with its subagents inside it, unlike tools that hold several chats per workspace. Agents had left one thread per pull request of a stack, each on its own worktree, which cluttered the sidebar. Keep one thread per ticket on the repository, titled after the ticket, and reach worktrees through `EnterWorktree` or subagents.
