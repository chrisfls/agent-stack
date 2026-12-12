# agent-stack

agent-stack is a set of skills for coding agents in Claude Code and Amp. It covers shipping a change from request to pull request, debugging, reviewing, planning, keeping work pushed and writing for other people.

A skill is added when it is worth trying, so the set is broad rather than minimal. Most skills stay out of the agent's skill list until a skill or the user names them, so the plugin adds only about 500 input tokens to a Claude Code session. [Context cost](wiki/context-cost.md) shows how to measure it.

## Install

You need Bash and Git. The skills that work with GitHub pull requests also need the GitHub CLI, `gh`, signed in. The skills that read tickets need tools for your issue tracker, such as its MCP server or CLI. A plugin runs code on your machine, so read it before you install it.

### Claude Code

```sh
claude plugin marketplace add chrisfls/agent-stack
claude plugin install agent-stack@agent-stack
```

- To update it, run `claude plugin marketplace update agent-stack`, then `claude plugin update agent-stack@agent-stack`, and restart Claude Code.
- To remove it, run `claude plugin uninstall agent-stack@agent-stack`, then `claude plugin marketplace remove agent-stack`.

### Amp

1. Clone the repository into Amp's plugins folder, in a folder named `agent-stack`, because Amp takes the plugin's name from it. A symbolic link to a clone elsewhere does not load.

   ```sh
   git clone https://github.com/chrisfls/agent-stack.git "${XDG_CONFIG_HOME:-$HOME/.config}/amp/plugins/agent-stack"
   ```

2. Run Reload Configuration from the command palette, `thread: reload configuration` in the CLI, or restart Amp.

- To install it for one project only, clone it into that project's `.amp/plugins/agent-stack` instead, and add that folder to the project's `.gitignore`.
- To update it, run `git pull` in the clone, and reload the configuration.
- To remove it, delete the clone.

## Quick start

Start a command with `/agent-stack:<name>` in Claude Code, or with `Use <name>` in Amp's command palette, which writes the start of a prompt for you to finish and send. For example, this explains where a project reads its settings, without changing anything:

```text
/agent-stack:how where does this project read its settings?
```

| To | Run |
| --- | --- |
| Try it without changing anything | `how <question>` |
| Ship a ticket or a change to pull requests | `ship-task` |
| Continue work that stopped | `resume-work` |
| See what could break outside a change | `blast-radius` |
| Answer the feedback on your pull requests | `address-reviews` |
| See your pull requests, tickets and the feedback on them | `whats-up` |

## How the skills load

- Listed skills are in the agent's skill list. The agent loads one when its description fits the task.
- Hidden skills stay out of the skill list, in both Claude Code and Amp. A skill or the user names one when it is needed.
- Commands are the hidden skills that you start with `/agent-stack:<name>` in Claude Code, or with `Use <name>` in Amp.
- `engineering` is an index skill: a listed skill that points the agent to the hidden skills of everyday engineering when their situation comes up. Some of them are also commands, such as `stop-digging`. Commands that only you start, such as `ship-task` and the modes, stay out of it.

`scripts/skills.sh` prints each skill's visibility. [How skills load](wiki/how-skills-load.md) explains how each harness loads hidden skills, and where a skill's folder goes.

## Skills

"(listed)" marks the skills in the agent's skill list, and "(command)" the ones you can start. Unmarked skills are hidden, and load when a skill names them. Each name links to the skill's instructions.

### Shipping work

- [`ship-task`](skills/ship-task/SKILL.md) (command): ship a ticket, or a change without one, through every branch it needs.
- [`ship-slice`](skills/ship-task/ship-slice/SKILL.md) (command): take one branch from the request to a pushed branch, or to a pull request with the `pr` flag.
- [`resume-work`](skills/engineering/resume-work/SKILL.md) (command): find how far earlier work got, and continue from there.
- [`restack`](skills/engineering/restack/SKILL.md) (command): update a stack of pull requests after a branch in it changes.
- [`whats-up`](skills/whats-up/SKILL.md) (command): the state of your pull requests and tickets, and the feedback waiting on them.
- [`stay-in-your-lane`](skills/stay-in-your-lane/SKILL.md) (listed): keep each ticket's work in its own thread, or group of threads, and leave other threads' checkouts alone.
- [`keep-work-pushed`](skills/always-push-mode/keep-work-pushed/SKILL.md): commit each step as soon as it works, and push right after.
- [`pre-commit-checks`](skills/pre-commit-checks/SKILL.md): run the project's checks before committing or pushing.
- [`safe-delete`](skills/safe-delete/SKILL.md) (listed): ask before deleting work that no Git remote holds and that cannot be rebuilt.
- [`ask-before-notifying`](skills/draft-first-mode/ask-before-notifying/SKILL.md): draft a message, or any action that notifies people, and check it with you before it goes out.
- [`address-reviews`](skills/address-reviews/SKILL.md) (command): address the feedback on a ticket and its pull requests.
- [`address-code-reviews`](skills/address-reviews/address-code-reviews/SKILL.md) (command): address the reviews of a pull request.
- [`address-product-reviews`](skills/address-reviews/address-product-reviews/SKILL.md) (command): address the questions and requests in a ticket's comments.
- [`no-review-nagging`](skills/address-reviews/address-code-reviews/no-review-nagging/SKILL.md): ask each reviewer to approve a pull request once.

### Engineering practice

- [`engineering`](skills/engineering/SKILL.md) (listed): the index skill for the skills in this group, and for a few skills of other groups.
- [`no-gold-plating`](skills/engineering/no-gold-plating/SKILL.md): build the smallest change that solves the problem.
- [`no-guesswork`](skills/engineering/no-guesswork/SKILL.md): reproduce a failure and observe the system before fixing it.
- [`stop-digging`](skills/engineering/stop-digging/SKILL.md) (command): after two failed attempts based on one idea, test the idea before trying again.
- [`test-behavior`](skills/engineering/test-behavior/SKILL.md): test what users of a layer can observe through its public interface.
- [`no-false-alarms`](skills/engineering/no-false-alarms/SKILL.md): report only the review findings that evidence shows.
- [`benchmarking`](skills/engineering/benchmarking/SKILL.md): measure before reporting a speedup or a regression.
- [`blast-radius`](skills/engineering/blast-radius/SKILL.md) (command): find what a change could break outside its diff.

### Understanding and planning

- [`brainstorm`](skills/brainstorm/SKILL.md) (command): turn a rough idea into an agreed design before work starts.
- [`restate`](skills/restate/SKILL.md) (command): check that the agent understood what you want.
- [`how`](skills/how/SKILL.md) (command): explain how code works and where something belongs.
- [`why`](skills/engineering/why/SKILL.md) (command): explain why code or a design is the way it is, with sources.
- [`teach`](skills/teach/SKILL.md) (command): run `how` and `why`, and combine them into one explanation.
- [`recap`](skills/recap/SKILL.md) (command): what happened in this thread since your last message, and what waits on you.

### Agents and harnesses

- [`orchestrate`](skills/orchestrate/SKILL.md) (command): lead work from one thread that starts other threads, talks with them and gathers their results.
- [`right-size-agents`](skills/right-size-agents/SKILL.md) (listed): pick each subagent's model and thinking from its job.
- [`harnesses`](skills/harnesses/SKILL.md): how to do each operation in the app the agent runs in, such as Claude Code or Amp.
- [`browser-and-desktop`](skills/harnesses/browser-and-desktop/SKILL.md): choose a browser or desktop tool for a task.

### Writing

- [`naming-things`](skills/naming-things/SKILL.md) (listed): pick a clear name, and mark a new concept's name as provisional.
- [`settle-names`](skills/naming-things/settle-names/SKILL.md) (command): ask for the final names of provisional ones, and rename.
- [`straight-answers`](skills/straight-answers-mode/straight-answers/SKILL.md): lead each reply with the answer, the outcome or the decision needed.
- [`know-your-audience`](skills/know-your-audience/SKILL.md): shape text for its reader and destination, such as a commit message, pull request or doc.
- [`unslop`](skills/hard-unslop/unslop/SKILL.md) (command): cut AI tells from any writing.
- [`hard-unslop`](skills/hard-unslop/SKILL.md) (command): run `unslop`, and also correct every pattern in `ai-writing-patterns`.
- [`ai-writing-patterns`](skills/hard-unslop/ai-writing-patterns/SKILL.md): the patterns that make text read as machine-written, and when each one is fine.

### Modes

A mode changes how the agent works for the rest of the conversation. Each starts off. Its command turns it on, and running the command again turns it off.

- [`autonomous-mode`](skills/autonomous-mode/SKILL.md) (command): let the agent finish a task without you. It asks an agent instead of you, sends no messages, skips each step that needs your approval, and reports what it skipped.
- [`hurry-mode`](skills/hurry-mode/SKILL.md) (command): skip the slow checks that a later step still catches.
- [`tldr-mode`](skills/tldr-mode/SKILL.md) (command): end long replies with a short digest.
- [`always-push-mode`](skills/always-push-mode/SKILL.md) (command): follow `keep-work-pushed` for every change.
- [`draft-first-mode`](skills/draft-first-mode/SKILL.md) (command): follow `ask-before-notifying` for every message and notification.
- [`straight-answers-mode`](skills/straight-answers-mode/SKILL.md) (command): follow `straight-answers` for every reply.

### Lasting corrections and preferences

- [`correct`](skills/correct/SKILL.md) (listed): open an issue for each class of mistake that agents repeat, with the fix that stops it.
- [`stack-over-memory`](skills/engineering/stack-over-memory/SKILL.md): record a lasting preference in a plugin instead of agent memory.

## Building on it

Another plugin can depend on agent-stack, add its own skills, and override agent-stack's. [Building on agent-stack](wiki/building-on-it.md) says how.

## Credits

agent-stack was inspired by [pstack](https://github.com/cursor/plugins/tree/main/pstack) and [tstack](https://github.com/t3dotgg/tstack). Some skills come from pstack, as [the credits](wiki/credits.md) list. agent-stack is MIT licensed; see [LICENSE](LICENSE).
