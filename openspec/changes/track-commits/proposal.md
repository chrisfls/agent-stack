## Why

Claude Code takes a plugin's version from `version` in `.claude-plugin/plugin.json`, then from the marketplace entry, and updates an installed plugin only when that version changes. Both files said `0.1.0`, and nobody changes it, so `claude plugin update` kept answering "already at the latest version" while the cache fell hundreds of commits behind. Without a `version` in either file, Claude Code uses the commit SHA, and each commit is a new version.

## What changes

- Remove `version` from `.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json`.
- `scripts/check-placement.sh` fails when either file sets `version`, in this plugin and in every add-on it checks.
- The Codex and Antigravity manifests keep their `version`.

## Impact

- Claude Code users get each commit through `claude plugin update`, or by itself when the marketplace has auto-update on.
- The plugin's cache folder is named after the commit, not `0.1.0`.
