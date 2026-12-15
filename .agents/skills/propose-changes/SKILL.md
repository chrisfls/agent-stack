---
name: propose-changes
description: Use when proposing a change to this repository, writing or archiving an OpenSpec change or spec, or opening a pull request here.
---

# Propose changes

`openspec/` holds, in [OpenSpec](https://openspec.dev/)'s format, specs of what the repository provides and a folder for each change in progress. Every pull request follows `.github/pull_request_template.md`.

## Before the work

1. Archive each change in `openspec/changes/` whose pull request has merged, as "Archive" says, in a commit of its own on `master`.
2. A change that adds, changes or removes a requirement gets `openspec/changes/<name>/`, with a short kebab-case name:
   - `proposal.md`: why, what changes, and the impact.
   - `tasks.md`: the steps, as `- [ ] 1.1` checkboxes. Tick each as it is done.
   - `design.md`, only when a choice needs its reasons.
   - `specs/<capability>/spec.md`, the delta: `## ADDED Requirements`, `## MODIFIED Requirements` with each requirement's full new text, or `## REMOVED Requirements` with why. A new capability starts with `## Purpose`.
3. Each requirement is `### Requirement: <name>`, says SHALL or MUST, and has at least one `#### Scenario:` of GIVEN, WHEN and THEN bullets.
4. A change that alters no requirement, such as a typo fix, needs no folder. Its change tests say `change: none`.

Specs grow with the changes that touch them. Never back-fill specs for behavior no change touches.

## The CLI

Write specs and changes by hand. Nothing needs OpenSpec's CLI. With Node 22.20 or later, check them with `OPENSPEC_TELEMETRY=0 npx -y @fission-ai/openspec@2.3.0 validate --all --strict`. Never run `openspec init` or `openspec update`: they write about 100 KB of skills into the user's agent folders.

## Archive

With the CLI, run `npx -y @fission-ai/openspec@2.3.0 archive <name> --yes`. By hand, apply each delta to `openspec/specs/<capability>/spec.md` and move the folder to `openspec/changes/archive/<YYYY-MM-DD>-<name>/`.

## Across repositories

An add-on that vendors this plugin keeps its own `openspec/`. Its spec of a capability builds on the spec of the same name here, and states only what it adds. A change that needs both gets one folder in each repository, with the same name, proposed here first. The add-on's proposal links this repository's change and pull request.

## The pull request

- Read `.github/pull_request_template.md` and fill it in as its comments say, then apply `hard-unslop` to the body. Keep the emojis, headings, rule and tables the template sets.
- Link the change folder on the pull request's branch, or say why there is none.
- The body carries no skill-test results. The change's `tasks.md` lists its tests by path.
- Once the tests have run and `evals.jsonl` is pushed, run `scripts/skill-test.sh comment <PR>` to post the runs as one comment. Run it again after each rerun: it edits that comment.
