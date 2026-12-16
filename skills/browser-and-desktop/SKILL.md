---
name: browser-and-desktop
description: Use when a task needs a web browser or a desktop app, such as a page to read or fill, or a screenshot of an app.
disable-model-invocation: true
user-invocable: false
disable-slash-command: true
metadata:
  owner: harnesses
---

# Browser and desktop

Find the harness you run in as [[skill:harnesses]] says, then use its tool. Sign in to a page only as it says.

- Amp in an orb: Amp's built-in `browser-use` skill, for a page. It drives the Chrome on the orb's Desktop with the `agent-browser` that Amp installs there. To test a dev server, Amp's `using-agent-browser` skill instead.
- Amp on a runner: ask the user which tool to use.
- T3 Code: its built-in browser, the `preview_*` tools, for a page. For a desktop app, ask the user which tool to use.
- Paseo: its browser, the `mcp__paseo__browser_*` tools, for a page, when the user has turned them on. They need Paseo's desktop app to be connected.
  - ⚠️ Unverified: Paseo has no tool for a desktop app. Ask the user which tool to use.
- Orca: its browser, for a page, as `orca skills get orca-cli --reference references/browser.md` says. `orca computer`, for a desktop app, as the `orca-computer-use` guide says.
- Claude Code on its own: a feature below, when one is on. Otherwise, ask the user which tool to use.
- In any Claude Code harness, a feature below that is on takes the place of your harness's entry for what it drives:
  - Claude in Chrome, on when you have `mcp__claude-in-chrome__*` tools, or only `enable__mcp__claude-in-chrome`: for a page. It acts in the user's own Chrome, with their sign-ins. Read Anthropic's `chrome-browser` skill first, where it is installed.
  - The desktop app's browser, on when you have `mcp__Claude_Browser__*` or `mcp__remote-devices__Claude_Browser__*` tools: for a page. Read Anthropic's `built-in-browser` skill first, where it is installed.
  - Computer use, on when you have `mcp__computer-use__*` or `mcp__remote-devices__computer_*` tools, or only `enable__mcp__remote-devices__computer`: for a desktop app, never for a page. Read Anthropic's `computer-use` skill first, where it is installed.
