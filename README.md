# agent-stack

agent-stack is a plugin of skills for coding agents in Claude Code and Amp. It holds the practices chrisfls likes to work with and to experiment with: shipping a change from request to pull request, debugging, reviewing, keeping work pushed and writing for other people.

The plugin is not minimal in what it holds, and adds a skill whenever one is worth trying. Its main goal is to keep the agent's context free of anything the task at hand does not need. Most skills stay out of the agent's skill list and context until a skill or the user calls them, so that a new skill costs a session almost nothing.

## Context cost

Only 5 of its 47 skills appear in the agent's skill list. The other 42, 27 of them commands, stay out of context until a skill or the user loads them.

In Claude Code, the plugin adds about 500 input tokens to a session: about 400 for its skill list, and about 100 for a note from its SessionStart hook on how to load hidden skills. Amp gets no note. `claude plugin details` estimates more, because it also counts the hidden skills.

To measure it, run `claude -p "Reply with OK." --output-format json` in an empty folder, once with the plugin enabled and once disabled, and compare the sums of `input_tokens`, `cache_creation_input_tokens` and `cache_read_input_tokens` in `usage`. To separate the note from the skill list, repeat both runs with `--settings '{"disableAllHooks": true}'`. The figures above come from Claude Code 2.1.337 on 2026-12-11, with no other plugin that depends on this one enabled. The note's figure is scaled from that measurement by the change in the note's length, and not measured again.

## Install

You need Bash and Git. The skills that work with GitHub pull requests also need the GitHub CLI, `gh`, signed in.

In Claude Code:

```sh
claude plugin marketplace add chrisfls/agent-stack
claude plugin install agent-stack@agent-stack
```

In Amp, the repository is a directory plugin. Clone it into a folder named `agent-stack`, because Amp takes the plugin's name, and its skills' qualified names, from that folder. Amp skips a symbolic link in its plugins folder, so a link to a clone elsewhere does not load:

```sh
git clone https://github.com/chrisfls/agent-stack.git "${XDG_CONFIG_HOME:-$HOME/.config}/amp/plugins/agent-stack"
```

Then run Reload Configuration from the command palette, `thread: reload configuration` in the CLI, or restart Amp. To install it for one project only, clone it into that project's `.amp/plugins/agent-stack` instead, and add that folder to the project's `.gitignore`. Amp plugins run code on your machine, so read a plugin before you install it.

To try it without side effects, run `/agent-stack:how <question>` in Claude Code, or choose "Use how" in Amp's command palette, add the question and send. For real work, start with `ship-task`.

To update, run `claude plugin marketplace update agent-stack`, then `claude plugin update agent-stack@agent-stack`, and restart Claude Code. In Amp, run `git pull` in the clone and reload configuration.

## How the skills load

`scripts/skills.sh` prints each skill's visibility.

- Listed skills (5) appear in the agent's skill list. The agent loads one when its description fits the task.
- Hidden skills (42) set `disable-model-invocation: true`. Another skill, or the user, names one by its qualified name, such as `agent-stack:no-guesswork`.
  - `engineering-rules-of-thumb` is an index skill: a listed skill whose description gathers the triggers of the hidden skills that join it, and which points the agent to each. Commands that run only when you ask for them, such as `ship-task` and the modes, stay out of it.
  - Other skills name a hidden skill at the step that needs it.
- Commands (27 of the hidden skills) are the skills you can start yourself. A skill that sets `user-invocable: false` is not one. Claude Code offers them as `/agent-stack:<name>`. In Amp, "Use <name>" in the command palette writes the start of a prompt that names the skill, for you to finish and send.

Skills live inside the folder of the skill they are part of, their owner, so that `skills/` itself holds only the skills that stand on their own, such as `skills/engineering-rules-of-thumb/` with its hidden skills and commands in it, or `skills/address-reviews/address-code-reviews/no-review-nagging/`. A skill declares its owner with `owner: <skill>` under `metadata:`, and a hidden skill that joins an index skill and is no command has that index skill for its owner. Names never change because of a move: the qualified name comes from the skill's `name`. `scripts/check-placement.sh` checks it all.

- Claude Code registers only `skills/<name>/SKILL.md` by itself, so `.claude-plugin/plugin.json` lists the folder of each nested command under `"skills"`. A nested hidden skill that is no command needs no line.
- The note from the SessionStart hook tells Claude Code to read a hidden skill's `SKILL.md` from the folder named after it under `skills/`, at any depth.
- The Amp adapter registers every skill from the folder that `scripts/skills.sh` gives.

Claude Code and Amp load hidden skills in different ways, which [docs/building-on-it.md](docs/building-on-it.md#how-hidden-skills-load) explains.

## Skills

Commands are marked "(command)".

In the agent's skill list:

- `stay-in-your-lane`: keep each ticket's work in its own thread, or group of threads, and leave other threads' checkouts alone.
- `safe-delete`: ask before deleting work that no Git remote holds and that cannot be rebuilt.
- `naming-things`: pick a clear name, and mark new concepts' names as provisional.
- `right-size-agents`: pick each subagent's model and thinking from its job.
- `engineering-rules-of-thumb`: the index that points the agent to hidden skills, such as `no-guesswork` and `stop-digging`, when their situations come up.

Shipping work:

- `ship-task` (command): ship a ticket, or a change without one, through every branch it needs.
- `ship-slice` (command): take one branch from the request to a pushed branch, or to a pull request with `pr`.
- `resume-work` (command): find how far earlier work got, and continue from there.
- `restack` (command): update a stack of pull requests after a branch in it changes.
- `whats-up` (command): an upstream recap: the state of the user's pull requests and tickets, and the feedback waiting on them there.
- `keep-work-pushed`: commit each step as soon as it works, and push right after.
- `ask-before-notifying`: check and draft a message, or any action that notifies people, before sending it.
- `address-reviews` (command): address the feedback on a ticket and its pull requests.
- `address-code-reviews` (command): address the reviews of a pull request.
- `address-product-reviews` (command): address the questions and requests in a ticket's comments.
- `no-review-nagging`: ask each reviewer to approve a pull request once.
- `pre-commit-checks`: run the project's checks before committing or pushing.
- `settle-names` (command): ask for the final names of provisional ones, and rename.

Engineering practice:

- `no-gold-plating`: build the smallest change that solves the problem.
- `no-guesswork`: reproduce a failure and observe the system before fixing it.
- `stop-digging` (command): drop an idea after two attempts based on it fail.
- `test-behavior`: test what users of a layer can observe through its public interface.
- `no-false-alarms`: report only the review findings that evidence shows.
- `benchmarking`: measure before reporting a speedup or a regression.
- `blast-radius` (command): find what a change could break outside its diff.

Understanding and planning:

- `brainstorm` (command): turn a rough idea into an agreed design before work starts.
- `restate` (command): check that the agent understood what the user wants.
- `how` (command): explain how code works and where something belongs.
- `why` (command): explain why code or a design is the way it is, with sources.
- `teach` (command): run `how` and `why`, and combine them into one explanation.
- `orchestrate` (command): lead work that other threads do from one thread that starts them, talks with them and gathers their results.
- `recap` (command): a thread recap: what happened in this thread since the user's last message, and what waits on them.

Writing:

- `straight-answers`: lead each reply with the answer, the outcome or the decision needed.
- `know-your-audience`: shape text for its reader and destination, such as a commit message, pull request or doc.
- `unslop` (command): cut AI tells from any writing.
- `hard-unslop` (command): run `unslop`, and also correct every pattern in `ai-writing-patterns`.
- `ai-writing-patterns`: the patterns that make text read as machine-written, and when each one is fine.

Modes, which you turn on and off with their command. Each stays on until you turn it off or the conversation ends. All start off.

- `autonomous-mode` (command): let the agent finish a task without the user, and keep it from harm that no later step can undo.
- `hurry-mode` (command): skip the slow checks that a later step still catches.
- `tldr-mode` (command): end long replies with a short digest.
- `always-push-mode` (command): follow `keep-work-pushed` for every change.
- `draft-first-mode` (command): follow `ask-before-notifying` for every message and notification.
- `straight-answers-mode` (command): follow `straight-answers` for every reply.

The stack and the harnesses:

- `correct` (command): turn a mistake agents repeat into one issue per class of mistake, each with the fix that stops it.
- `stack-over-memory`: record a lasting preference in a plugin instead of agent memory.
- `harnesses`: how to do each operation in the app the agent runs in, such as Claude Code or Amp, with a reference file for each.
- `browser-and-desktop`: choose a browser or desktop tool for a task.

## Building on it

A plugin can depend on this one, add its own skills, and override skills of this one. [docs/building-on-it.md](docs/building-on-it.md) says how.

## Credits

agent-stack was deeply inspired by [pstack](https://github.com/cursor/plugins/tree/main/pstack) and [tstack](https://github.com/t3dotgg/tstack). It is MIT licensed, in `LICENSE`.

`vendor/sources.tsv` lists the files copied from other repositories, each at a pinned commit.

- `unslop`, `why`, `how` and `teach` come unchanged from pstack, in https://github.com/cursor/plugins, under the MIT License. Each keeps a copy of it in its `LICENSE` file.
- `restate`, `benchmarking`, `blast-radius`, `recap`, `correct` and `test-behavior` are rewritten from pstack's `in-your-own-words`, `benchmark-checklist`, `blast-radius`, `ketchup`, `correct` and `principle-test-behavior-not-implementation` skills, and keep its MIT License in their `LICENSE` files.
