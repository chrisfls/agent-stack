# add-ons Specification

## Purpose

What an add-on gets from this plugin when it vendors it, so that the add-on can add its own skills without repeating the plugin's machinery.

## Requirements

### Requirement: Vendored as a submodule

An add-on SHALL be able to vendor this plugin as a Git submodule at `vendor/chrisfls-stack`, and depend on it in its manifest.

#### Scenario: An add-on is checked out

- GIVEN an add-on with this plugin at `vendor/chrisfls-stack`
- WHEN its submodules are initialized
- THEN the add-on's scripts can call this plugin's scripts from that path

### Requirement: Shared harness adapter

`scripts/install-adapter.sh` SHALL copy the harness adapter into an add-on, so that the add-on's skills load the same way as this plugin's.

#### Scenario: The adapter changes

- GIVEN an add-on whose copy differs from this plugin's adapter
- WHEN `scripts/install-adapter.sh --check <add-on>` runs
- THEN it exits 1

### Requirement: Shared repository skills

`scripts/link-repository-skills.sh` SHALL link this plugin's repository skills into an add-on, so that agents working on the add-on follow the same rules.

#### Scenario: A repository skill is added here

- GIVEN a new folder in `.agents/skills/` of this plugin
- WHEN the add-on runs `link-repository-skills.sh . vendor/chrisfls-stack`
- THEN the add-on's `.agents/skills/` and `.claude/skills/` link to it

### Requirement: Overrides

An add-on SHALL be able to change what a skill of this plugin says with a skill of its own, as the `override-skills` repository skill describes, and `scripts/check-overrides.sh` SHALL check it.

#### Scenario: An override is checked

- WHEN `check-sync.sh` runs in an add-on
- THEN it runs `check-overrides.sh` on the add-on's overrides
