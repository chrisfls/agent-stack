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

## One file per harness

From the maintainer on 2026-12-11. The skill had grown to one entry per harness for every operation, and every agent loaded all of them, though it needs only its own. `SKILL.md` now says how to tell the harness apart and holds the rules for every harness, and each harness's entries live in its own file under `references/`, with the same headings in the same order. The support grew at the same time to Claude Code inside Paseo and inside Orca, which the maintainer uses.

Signals that tell the harnesses apart, read in sessions on 2026-12-11:

- Claude Code sets `CLAUDECODE=1`, and `CLAUDE_CODE_ENTRYPOINT` to `cli`, `sdk-cli` or `t3-code`.
- T3 Code also sets `T3CODE_THREAD_ID`, `T3CODE_HOME` and `T3CODE_CLI_PATH`, and gives its tools under `mcp__t3-code__`.
- Paseo sets `PASEO_AGENT_ID` in its agents. `PASEO_WORKSPACE_ID`, `PASEO_AGENT_CWD` and `PASEO_TERMINAL_ID` also appear in its sessions.
- Orca sets `ORCA_CLI_COMMAND` and `ORCA_TERMINAL_HANDLE`. Its hooks also read `ORCA_PANE_KEY`, `ORCA_WORKTREE_ID` and `ORCA_AGENT_HOOK_PORT`.

## Signing in

From the maintainer on 2026-12-11. The skill used to say "When a page asks for a sign-in, stop and ask the user. Never enter credentials." It now lets an agent sign in, in an orb and anywhere else, when the harness offers a safe means: a sign-in already saved for the user, or a secret prompt that hands the value to a tool or a file without it entering the conversation. Without one, the agent asks the user to sign in. No agent asks for a password, code or key in chat, or prints, logs, commits or screenshots one.

- Amp's `browser-use` skill, read from the official skill cache on 2026-12-11: Chrome on the orb keeps its profile, an Amp Profile holds sign-ins saved for the user across orbs (`amp profile list`, `amp profile use "<name>"`), "When a secret-reading tool is available, ask for passwords and codes through it and pass the file as `fill <ref> "$(cat <path>)"`", and a CAPTCHA, a two-factor prompt or a passkey prompt is the user's step.
- The secret-reading tool's name, `read_secret_securely`, comes from the strings of the Amp 0.0.1796976049 binary, where another tool's text names "files from read_secret_securely". Whether a runner thread has it is not verified.
- T3 Code's `request_secret`, from its tool description on 2026-12-11: it asks in a private card, and returns a one-use `secretRef` for a T3 Code tool, or with `delivery: "file"` a file to read only inside the command that uses it.
- No secret prompt was found in Claude Code's own tools, Paseo's or Orca's.

## Claude Code's optional features

Read on 2026-12-11 from `claude --help` and `claude agents --help` of Claude Code 2.1.340, from the descriptions of tools and Anthropic skills in a Claude Code session, and from the strings of the Claude Code binary.

- Claude in Chrome: `--chrome`, the `mcp__claude-in-chrome__*` tools, and `enable__mcp__claude-in-chrome` before they are on. It acts in the user's Chrome with their sign-ins. Anthropic's `chrome-browser` skill covers it.
- The desktop app's browser: `mcp__Claude_Browser__*`, or `mcp__remote-devices__Claude_Browser__*` in a cloud session linked to the computer. Its sign-ins persist. Anthropic's `built-in-browser` skill covers it.
- Computer use: `mcp__computer-use__*` in the desktop app, `mcp__remote-devices__computer_*` in a linked cloud session, and `enable__mcp__remote-devices__computer` before it is on. Anthropic's `computer-use` skill says it is not for websites.
- Background sessions: `--bg`, `claude agents` (`--json`, and `--all` for finished ones), `attach`, `logs`, `stop` and `rm`. Whether `claude --bg --name "<name>" "<prompt>"` starts a named session is not verified, because checks that start a model are not run here.
- Cloud sessions: `--cloud`, `--remote-control`, the Agent tool's `isolation: "remote"`, and `ListAgents` and `SendMessage`, whose description says a cloud session answers only while Remote Control is connected. `CLAUDE_CODE_REMOTE` appears in the binary, but its value inside a cloud session is not verified.
- Plan mode: `--permission-mode plan`, and the `EnterPlanMode` and `ExitPlanMode` tools.
- Workflows: Anthropic's `workflow-authoring` skill, "Load before authoring a script for a workflow the user already opted into".
- Agent teams: `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1` appears in the binary. Its tools and what it changes are not verified.

## Paseo

Paseo was uninstalled from the maintainer's machine on 2026-12-11, so its facts come from its documentation at https://paseo.sh/docs, read on 2026-12-11, from the Paseo skills and configuration left on that machine, and from about 10,900 transcripts of Claude Code sessions that Paseo ran.

- Paseo is a self-hosted daemon that runs coding agents, Claude Code among them, driven from its desktop, phone and web apps or its command-line tool. It injects its MCP server, named `paseo`, into its agents.
- The transcripts show Claude Code's own `Agent`, `SendMessage` and `ListAgents` tools working inside Paseo, and `isolation: "worktree"`. They show no `EnterWorktree` call, so that entry is marked unverified.
- Tools seen in use with their inputs: `create_agent` (`title`, `provider` as `claude/<model>`, `workspaceId`, `initialPrompt`, `settings` with `modeId` and `thinkingOptionId`), `create_workspace` (`isolation` `local` or `worktree`, `mode: "branch-off"`, `branchName`, `baseBranch`, `worktreeSlug`, `title`), `list_agents` (`cwd`, `sinceHours`), `send_agent_prompt`, `get_agent_activity`, `get_agent_status`, `update_agent`, `rename_workspace`, `archive_workspace`, `list_providers`, `list_models`, and the `browser_*` tools.
- The documentation says an agent's `create_agent` makes a subagent that notifies its parent when it finishes, that workspace scripts report a port and a proxy URL, and that the browser tools are opt-in, need the desktop app connected, and share one browser profile with its cookies and sign-ins.
- `follow_*` tools appear in the transcripts, such as `follow_wait_for_checks`, but not in the documentation, so the skill leaves them out.
- `env -u PASEO_AGENT_ID -u PASEO_AGENT_CWD paseo run --no-wait --json ...` comes from the maintainer's own launch script, which ran outside an agent. Running it from inside an agent is not verified.

## Orca

Orca, https://github.com/stablyai/orca, is MIT-licensed. Its `orca-cli`, `orchestration` and `orca-computer-use` skill stubs and the version-matched guides they load, with the browser reference, were read through `gh api` on 2026-12-11. Orca is not installed on the maintainer's machine, so nothing here was run.

- Orca is a desktop app that runs terminal agents, Claude Code among them, in parallel worktrees, with a built-in browser and computer use. Because it runs the `claude` command in a terminal, Claude Code's own tools work inside it.
- The stubs resolve the command-line tool from `ORCA_CLI_COMMAND`, and load the guide that matches the installed version with `orca skills get <name>`.
- The guides give `worktree create` with `--agent`, `--model`, `--effort` and `--prompt`, `agent list`, `agent send`, `orchestration send`, `search` with `--index-status`, `worktree set --display-name`, `ports`, the browser commands, `fill --value-stdin` for secrets, `tab profile list` and `repo set --browser-profile` for browser profiles, and `orca computer` for desktop apps.
- The `orchestration` guide keeps searches and reads with the agent's own subagents, and uses Orca workers for another agent or its own workspace.
- The README says Orca can send failing checks or review comments back to an agent. How is not documented in the guides, so the skill keeps `gh pr checks --watch`.
