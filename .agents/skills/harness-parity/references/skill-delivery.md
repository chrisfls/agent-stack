# How each harness delivers skills

For which visibility to give a skill, and where it lives, load `writing-skills`.

## Hidden skills

`disable-model-invocation: true` hides a skill in Claude Code, Amp and Antigravity: the model does not pick it on its own. Other skills name it as `[[skill:<name>]]`, without a plugin, because names are unique across the stack. Each plugin's session context defines that form for its own skills.

- Claude Code: the agent reads the skill's `SKILL.md` by path, and never calls the Skill tool for it. The Skill tool refuses each hidden skill that Claude Code registers, and tells the agent not to do its work by other means, which agents obey. A qualified name, `<plugin>:<name>`, draws that call, so the note sends one to the path only when the skills list leaves it out. A listed skill still loads through the Skill tool.
- Amp: the adapter registers hidden skills with `listed: false`, so the skill tool still loads them by name. The note says so, because otherwise the model takes a skill missing from its list for one that is not installed.
- Codex ignores the frontmatter field. It leaves a skill out of the model's list when `<folder>/agents/openai.yaml` sets `policy: allow_implicit_invocation: false`. `scripts/codex-skill-policy.sh` writes that file for each hidden skill and removes it from a listed one, and `check-sync.sh` runs it with `--check`. Run it after changing a skill's visibility. The agent reads a hidden skill by path, from the same note as in Claude Code.
- Antigravity honors the frontmatter field, and gets the same note as Claude Code, so the agent reads a hidden skill by path.

## Registration and commands

- Claude Code registers only `skills/<name>/SKILL.md` and the folders that `.claude-plugin/plugin.json` lists under `"skills"`. A hidden skill that is no command needs no line, because the agent reads it by path. The Amp adapter registers each skill from the folder that `scripts/skills.sh` gives, at any depth.
- Codex registers every `SKILL.md` under `skills/`, at any depth, from `"skills": "./skills/"` in `.codex-plugin/plugin.json`.
- Antigravity registers `skills/<name>/SKILL.md` and the folders that `.antigravity-plugin/plugin.json` lists under `"skills"`. Keep that list the same as Claude Code's: `scripts/check-placement.sh` fails when they differ. Antigravity offers every skill it registers as `/<name>`, hidden ones too.
- Codex reads `.claude-plugin/marketplace.json` too, so one marketplace entry serves both harnesses.
- Users can call each skill that does not set `user-invocable: false` as a command. Claude Code offers `/<plugin>:<name>`, and the Amp adapter adds a command palette entry. `scripts/skills.sh` reports which skills are commands.

## Session context

`scripts/session-context.sh` prints what each session starts with. Claude Code's SessionStart hook in `hooks/hooks.json` runs it, and the Amp adapter adds its output, with the `amp` argument, to the first message of each thread.

- First, when the plugin has hidden skills, a line that defines `[[skill:<name>]]` for that harness. In Claude Code it points at `<plugin root>/skills/<folder>/SKILL.md` and lists the folder of each hidden skill, from `scripts/skills.sh`. Never give a glob such as `skills/**/<name>/` instead: a small model drops the `**/` and reads a path that does not exist. The line also says to read a hidden skill only where something names it, because otherwise a name in the list loads its skill without the index. Keep the rest of the line short, because it costs tokens in every session.
- Then the plugin's `session-context.md`, when it exists. What belongs there: `stack-principles`.
- The Amp adapter skips the context when Amp's user-level `~/.config/amp/AGENTS.md` already holds it. A runner thread's first turn can start before the plugins are ready, so no adapter runs for it, while that file reaches every turn.
- Codex runs the Claude Code hook from `hooks/hooks.json`, and sets `CLAUDE_PLUGIN_ROOT` for it, so it gets the Claude Code text. It runs a plugin hook only after the user trusts it in `/hooks`.
- Antigravity reads hooks only from the root `hooks.json`, which runs the script from the plugin root with the `antigravity` argument. That mode wraps the same text in the JSON that Antigravity reads from a SessionStart hook's output.

## Repository files

- Keep repository rules in `AGENTS.md`, which Amp reads. Claude Code reads `CLAUDE.md` instead, so keep `CLAUDE.md` as the single line `@AGENTS.md`.
- Keep repository skills in `.agents/skills/`, which Amp reads. Claude Code reads only `.claude/skills/`, so that folder holds a link to each of them and nothing else, made by `scripts/link-repository-skills.sh`. Amp lists a skill that it finds in both folders once, from `.agents/skills/`.
- Keep logic in `scripts/`. The harness adapters only call it: `.claude-plugin/` and `hooks/` for Claude Code, `amp/` for Amp, `.codex-plugin/` for Codex, and `.antigravity-plugin/` and `hooks.json` for Antigravity.
- Codex reads `AGENTS.md` in a repository, the global `${CODEX_HOME:-~/.codex}/AGENTS.md`, and repository skills in `.agents/skills/`. Antigravity reads `AGENTS.md` in a repository. `codex debug prompt-input` and an `agy -p` run confirmed each.
