## ADDED Requirements

### Requirement: Claude Code tracks commits

The plugin's `.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json` SHALL NOT set `version`, so that Claude Code takes the commit SHA as the version and updates to each commit. `scripts/check-placement.sh` SHALL fail when either file sets it.

#### Scenario: A commit lands

- GIVEN Claude Code has the plugin installed from its marketplace
- WHEN a new commit reaches the marketplace and the user runs `claude plugin update`
- THEN Claude Code installs the new commit, instead of saying the plugin is already at the latest version

#### Scenario: Someone pins a version

- GIVEN `.claude-plugin/plugin.json` sets `"version": "0.1.0"`
- WHEN `scripts/check-placement.sh` runs
- THEN it fails and says to remove `version`
