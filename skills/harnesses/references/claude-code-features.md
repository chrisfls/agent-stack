# Claude Code's optional features

Read on top of your harness's file. Each feature says how to tell that it is on, and which operations it changes. An operation it does not name keeps your harness's entry.

## Claude in Chrome

- On when you have `mcp__claude-in-chrome__*` tools. Before they are turned on, there may be only an `enable__mcp__claude-in-chrome` tool. `claude --chrome` starts a session with it.
- Drive a browser or a desktop app: use it for a page. It acts in the user's own Chrome, with their sign-ins. Read Anthropic's `chrome-browser` skill before the first step, where it is installed.
- Sign in to a page: the user's saved sign-ins in their Chrome are a safe means.

## The desktop app's browser

- On when you have `mcp__Claude_Browser__*` tools, or `mcp__remote-devices__Claude_Browser__*` in a cloud session linked to the user's computer.
- Drive a browser or a desktop app: use it for a page. Read Anthropic's `built-in-browser` skill before the first step, where it is installed.
- Sign in to a page: its sign-ins persist, so a sign-in the user made there is a safe means.

## Computer use

- On when you have `mcp__computer-use__*` tools in the desktop app, or `mcp__remote-devices__computer_*` in a cloud session linked to the user's computer. Before it is turned on, there may be only an `enable__mcp__remote-devices__computer` tool.
- Drive a browser or a desktop app: use it for a desktop app, never for a page. Read Anthropic's `computer-use` skill before the first step, where it is installed.

## Plan mode

- On when the system prompt or a reminder says that plan mode is active. `claude --permission-mode plan` starts a session in it, and the `EnterPlanMode` and `ExitPlanMode` tools switch it.
- Every operation that changes files, branches, threads or pull requests waits until the user approves the plan through `ExitPlanMode`.

## Background sessions

- `claude --bg` starts a session in the background. `claude agents --json` lists the active sessions, interactive and background. `claude attach <id>`, `claude logs <id>` and `claude stop <id>` manage one.
- Find earlier sessions on a ticket or branch: also check `claude agents --json --all`, which includes the finished background sessions.
- Start a thread for a ticket: ⚠️ Unverified: `claude --bg --name "<name>" "<brief>"` may start it. Ask the user before starting one.

## Cloud sessions

- `claude --cloud` starts a session in the cloud, and `claude --remote-control` lets the user drive a local session from claude.ai. ⚠️ Unverified: `CLAUDE_CODE_REMOTE` is set inside a cloud session.
- Start an agent on a branch in a new worktree: the Agent tool with `isolation: "remote"` runs it in the cloud instead, when the user wants that.
- Hand work to another thread: `ListAgents` and `SendMessage` also reach the user's cloud sessions. A cloud session can answer only while Remote Control is connected, so a reply may not come.
- Anthropic's `schedule` skill starts a cloud agent on a schedule, when the user asks for one.

## Workflows

- A workflow is a script that runs agents through the Workflow tool. Run one only when the user opted in, and read Anthropic's `workflow-authoring` skill before writing one.

## Agent teams

- On when `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS` is `1`.
- ⚠️ Unverified: which tools it adds, and which operations it changes. Keep your harness's entries.
