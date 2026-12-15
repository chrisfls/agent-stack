# Tasks

## 1. Guidance

- [x] 1.1 Add `skills/harnesses/references/canary-check.md`
- [x] 1.2 Add the operation to `skills/harnesses/SKILL.md` and an entry to each file under `skills/harnesses/references/`
- [x] 1.3 Add the check to `harness-parity`, and replace its unconfirmed Codex note with what tests showed
- [x] 1.4 Point to the check from the README's install section
- [x] 1.5 Make the check reachable: `correct` checks that a rule was delivered before it blames the prose

## 2. Tests

- [x] 2.1 Codex: `codex debug prompt-input` in a temporary `CODEX_HOME` shows the global and project canaries and a repository skill
- [x] 2.2 Claude Code: a temporary project whose `CLAUDE.md` imports `AGENTS.md` answers the prompt with its canary
- [x] 2.3 Antigravity: a temporary project's `AGENTS.md` answers the prompt with its canary
- [x] 2.4 Not tested: Amp, never run on the maintainer's machines for tests; the global files of Claude Code and Antigravity, which are the user's own; the session note in Codex and Antigravity, whose hooks need a trusted install
- [x] 2.5 Change tests: `evals/harnesses/20261215T1643Z.md`, `evals/correct/20261215T1642Z.md` and `evals/harness-parity/20261215T1710Z.md`
