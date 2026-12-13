# Design

## Codex: one manifest, the shared hook, a policy file per hidden skill

Codex finds `SKILL.md` at any depth under the folder that `"skills"` names, so `"./skills/"` registers every skill, nested ones included. It runs plugin hooks from `hooks/hooks.json` and sets `CLAUDE_PLUGIN_ROOT` for them, so the Claude Code hook works unchanged and gives the note that lists hidden skills by path. That note fits Codex, because hidden skills are out of its list in both.

Codex does not read `disable-model-invocation`. Its own switch is `policy.allow_implicit_invocation: false` in `<skill folder>/agents/openai.yaml`. A test install showed the model's skill list drop to the six listed skills once the files were in place. The files are generated from `scripts/skills.sh` rather than written by hand, so the frontmatter stays the one source of a skill's visibility, and `check-sync.sh` catches a file that drifts.

Alternatives:

- A Codex-only session note that lists every skill by path, with no policy files. Rejected: every hidden skill would stay in the model's list, and the plugin's context cost would grow by its 43 descriptions.
- Committing no generated files and writing them at install time. Rejected: Codex has no install hook.

## Antigravity: an explicit skill list and a JSON hook mode

Antigravity scans only `skills/<name>/SKILL.md`, one level deep, and adds each folder that `"skills"` in its manifest lists. That is the same rule as Claude Code's, so its manifest lists the same nested folders: the visible ones. A hidden nested skill that is no command needs no entry, because the agent reads it by path. `check-placement.sh` compares the two lists.

Antigravity reads hooks only from a root `hooks.json`, as named groups, and reads a SessionStart hook's output as JSON with `injectSteps`. A new `antigravity` argument to `session-context.sh` escapes the Claude Code note into that JSON, so the text stays in one place. Antigravity runs the hook from the plugin root, so the command is a relative path.

Antigravity honors `disable-model-invocation`, so hidden skills need nothing more there.

## Open questions

- Antigravity offers every skill it registers as `/<name>`, hidden top-level skills included, and has no field that hides one from that list.
- Neither harness was run with a model, so no session confirmed that the note arrives or that a hidden skill loads from it.
- Add-ons are left to a later change.
