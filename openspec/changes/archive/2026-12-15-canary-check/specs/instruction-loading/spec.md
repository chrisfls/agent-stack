# instruction-loading Specification

## Purpose

How a user and a maintainer confirm that each harness gives its agent the instruction files and the plugin's session note.

## ADDED Requirements

### Requirement: Canary check for users

The `harnesses` skill SHALL describe a canary check that a user runs in each harness after each install or update of the plugin, on each machine. It SHALL name, for every supported harness, the global and the project instruction file the harness reads. It SHALL give one prompt that asks the agent to quote its canary rules from its context, without reading files, and to say what `[[skill:<name>]]` means.

#### Scenario: Every instruction file loads

- GIVEN a global file and a project file that each end with a canary rule
- WHEN the user sends the prompt in a new session of a harness
- THEN the answer quotes both canary rules and explains how to read a hidden skill

#### Scenario: A harness skips a file

- GIVEN a canary rule in a file that the harness does not load
- WHEN the user sends the prompt
- THEN the answer lacks that canary rule, and the user fixes the harness before relying on rules in that file

#### Scenario: The agent has file tools

- WHEN the prompt runs in a harness whose agent can read files
- THEN the prompt tells the agent to answer from its context only, so that reading the file cannot hide a file the harness did not load

### Requirement: Canary check for maintainers

The `harness-parity` repository skill SHALL require the canary check after a change to an adapter, a manifest, a hook, the session context or the loading of `AGENTS.md`. The maintainer SHALL run it in every supported harness that the machine has, except Amp, on a temporary project outside any session scratchpad folder, and never on the user's own instruction files.

#### Scenario: A hook changes

- GIVEN a change to `hooks/hooks.json`
- WHEN the maintainer finishes the change
- THEN the maintainer has run the canary prompt in each local harness except Amp, and reports which harnesses were not tested

#### Scenario: A harness is missing from the machine

- GIVEN a machine without Codex
- WHEN the maintainer runs the check
- THEN the check skips Codex, and the report names it as untested
