# Tasks

## 1. The pages

- [x] 1.1 Copy the five wiki pages into `docs/`, each with a covers line
- [x] 1.2 How skills load: add Codex and Antigravity, and the checks of `check-placement.sh` and `codex-skill-policy.sh`
- [x] 1.3 Building on it: hidden skills as `[[skill:<name>]]`, the override form, what the adapter does not cover, sharing the repository's rules, the current checks
- [x] 1.4 Credits: `testing`, and how `how` and `teach` differ
- [x] 1.5 Context cost: Codex and Antigravity, and how the figure is kept true

## 2. The checks

- [x] 2.1 Add `scripts/check-docs.sh`, and run it from `check-sync.sh`
- [x] 2.2 Add `scripts/publish-wiki.sh`, and run its `--check` from `check-sync.sh --fetch`
- [x] 2.3 Point the messages of `check-context-cost.sh` at `docs/Context-cost.md`
- [x] 2.4 Run both scripts by hand against local bare repositories, with and without the trailer, and against a wiki that differs

## 3. The skill

- [x] 3.1 `propose-changes`: the covers line, the trailer, and publishing the wiki after a merge
- [x] 3.2 Change tests: `evals/propose-changes/20261215T2129Z.md` and `evals/propose-changes/20261215T2130Z.md`

## 4. After merge

- [ ] 4.1 Run `scripts/publish-wiki.sh` from `master`, which replaces the old pages of the wiki
- [ ] 4.2 Archive this change on `master`
