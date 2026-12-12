# agent-stack

agent-stack is a set of skills for coding agents in Claude Code and Amp. It covers shipping a change from request to pull request, debugging, reviewing, planning, keeping work pushed and writing for other people.

It adds a skill whenever one is worth trying, and keeps the agent's context free of anything the task at hand does not need. Most skills stay out of the agent's skill list until a skill or the user calls them, so the plugin adds about 500 input tokens to a Claude Code session. [docs/context-cost.md](docs/context-cost.md) shows how to measure it.

## Install

You need Bash and Git. The skills that work with GitHub pull requests also need the GitHub CLI, `gh`, signed in. A plugin runs code on your machine, so read it before you install it.

In Claude Code:

```sh
claude plugin marketplace add chrisfls/agent-stack
claude plugin install agent-stack@agent-stack
```

To update, run `claude plugin marketplace update agent-stack`, then `claude plugin update agent-stack@agent-stack`, and restart Claude Code. To remove it, run `claude plugin uninstall agent-stack@agent-stack`.

In Amp, clone the repository into a folder named `agent-stack`, because Amp takes the plugin's name from that folder. Amp skips a symbolic link in its plugins folder, so a link to a clone elsewhere does not load.

```sh
git clone https://github.com/chrisfls/agent-stack.git "${XDG_CONFIG_HOME:-$HOME/.config}/amp/plugins/agent-stack"
```

Then run Reload Configuration from the command palette, `thread: reload configuration` in the CLI, or restart Amp. To install it for one project only, clone it into that project's `.amp/plugins/agent-stack` instead, and add that folder to the project's `.gitignore`. To update, run `git pull` in the clone and reload configuration. To remove it, delete the clone.

## Quick start

Start a command with `/agent-stack:<name>` in Claude Code, or with "Use <name>" in Amp's command palette, which writes the start of a prompt for you to finish and send.

| To | Run |
| --- | --- |
| Try it without changing anything | `how <question>` |
| Ship a ticket or a change to pull requests | `ship-task` |
| Continue work that stopped | `resume-work` |
| See what could break outside a change | `blast-radius` |
| Answer the feedback on your pull requests | `address-reviews` |
| See your pull requests, tickets and the feedback on them | `whats-up` |

## How the skills load

- Listed skills (6) are in the agent's skill list. The agent loads one when its description fits the task.
- Hidden skills (41) stay out of the skill list, in both Claude Code and Amp. A skill or the user names one when it is needed.
- Commands (26, all hidden) are the skills you can start yourself.
- `engineering` is an index skill: a listed skill that points the agent to the hidden skills of everyday engineering when their situation comes up. Some of them are also commands, such as `stop-digging`. Commands that only you start, such as `ship-task` and the modes, stay out of it.

`scripts/skills.sh` prints each skill's visibility. [docs/building-on-it.md](docs/building-on-it.md#how-hidden-skills-load) explains how each harness loads hidden skills, and where a skill's folder goes.

## Skills

"(listed)" marks the skills in the agent's skill list, and "(command)" the ones you can start.

### Shipping work

- `ship-task` (command): ship a ticket, or a change without one, through every branch it needs.
- `ship-slice` (command): take one branch from the request to a pushed branch, or to a pull request with `pr`.
- `resume-work` (command): find how far earlier work got, and continue from there.
- `restack` (command): update a stack of pull requests after a branch in it changes.
- `whats-up` (command): the state of your pull requests and tickets, and the feedback waiting on them.
- `stay-in-your-lane` (listed): keep each ticket's work in its own thread, or group of threads, and leave other threads' checkouts alone.
- `keep-work-pushed`: commit each step as soon as it works, and push right after.
- `pre-commit-checks`: run the project's checks before committing or pushing.
- `safe-delete` (listed): ask before deleting work that no Git remote holds and that cannot be rebuilt.
- `ask-before-notifying`: draft a message, or any action that notifies people, and check it with you before it goes out.
- `address-reviews` (command): address the feedback on a ticket and its pull requests.
- `address-code-reviews` (command): address the reviews of a pull request.
- `address-product-reviews` (command): address the questions and requests in a ticket's comments.
- `no-review-nagging`: ask each reviewer to approve a pull request once.

### Engineering practice

- `engineering` (listed): the index skill for the skills in this group.
- `no-gold-plating`: build the smallest change that solves the problem.
- `no-guesswork`: reproduce a failure and observe the system before fixing it.
- `stop-digging` (command): drop an idea after two failed attempts based on it.
- `test-behavior`: test what users of a layer can observe through its public interface.
- `no-false-alarms`: report only the review findings that evidence shows.
- `benchmarking`: measure before reporting a speedup or a regression.
- `blast-radius` (command): find what a change could break outside its diff.

### Understanding and planning

- `brainstorm` (command): turn a rough idea into an agreed design before work starts.
- `restate` (command): check that the agent understood what you want.
- `how` (command): explain how code works and where something belongs.
- `why` (command): explain why code or a design is the way it is, with sources.
- `teach` (command): run `how` and `why`, and combine them into one explanation.
- `recap` (command): what happened in this thread since your last message, and what waits on you.
- `orchestrate` (command): lead work from one thread that starts other threads, talks with them and gathers their results.
- `right-size-agents` (listed): pick each subagent's model and thinking from its job.

### Writing

- `naming-things` (listed): pick a clear name, and mark a new concept's name as provisional.
- `settle-names` (command): ask for the final names of provisional ones, and rename.
- `straight-answers`: lead each reply with the answer, the outcome or the decision needed.
- `know-your-audience`: shape text for its reader and destination, such as a commit message, pull request or doc.
- `unslop` (command): cut AI tells from any writing.
- `hard-unslop` (command): run `unslop`, and also correct every pattern in `ai-writing-patterns`.
- `ai-writing-patterns`: the patterns that make text read as machine-written, and when each one is fine.

### Modes

A mode changes how the agent works for the rest of the conversation. Each starts off. Its command turns it on, and running the command again turns it off.

- `autonomous-mode` (command): let the agent finish a task without you, and keep it from harm that no later step can undo.
- `hurry-mode` (command): skip the slow checks that a later step still catches.
- `tldr-mode` (command): end long replies with a short digest.
- `always-push-mode` (command): follow `keep-work-pushed` for every change.
- `draft-first-mode` (command): follow `ask-before-notifying` for every message and notification.
- `straight-answers-mode` (command): follow `straight-answers` for every reply.

### The stack and the harnesses

- `correct` (listed): turn a mistake agents repeat into one issue per class of mistake, each with the fix that stops it.
- `stack-over-memory`: record a lasting preference in a plugin instead of agent memory.
- `harnesses`: how to do each operation in the app the agent runs in, such as Claude Code or Amp.
- `browser-and-desktop`: choose a browser or desktop tool for a task.

## Building on it

A plugin can depend on this one, add its own skills, and override skills of this one. [docs/building-on-it.md](docs/building-on-it.md) says how.

## Credits

agent-stack was inspired by [pstack](https://github.com/cursor/plugins/tree/main/pstack) and [tstack](https://github.com/t3dotgg/tstack). Some skills come from pstack, as [docs/credits.md](docs/credits.md) lists. agent-stack is MIT licensed; see `LICENSE`.
