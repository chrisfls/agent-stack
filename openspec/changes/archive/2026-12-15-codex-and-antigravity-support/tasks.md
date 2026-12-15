# Tasks

## 1. Codex

- [x] 1.1 Add `.codex-plugin/plugin.json`, which registers every skill under `skills/`
- [x] 1.2 Add `scripts/codex-skill-policy.sh`, and the `agents/openai.yaml` it writes for each hidden skill
- [x] 1.3 Run `codex-skill-policy.sh --check` from `check-sync.sh`
- [x] 1.4 Check in a temporary `CODEX_HOME` that the model's skill list holds only the listed skills, and that the hook prints the note

## 2. Antigravity

- [x] 2.1 Add `.antigravity-plugin/plugin.json`, with the nested folders of `.claude-plugin/plugin.json`
- [x] 2.2 Add the root `hooks.json`, and the `antigravity` mode of `scripts/session-context.sh`
- [x] 2.3 Fail `check-placement.sh` when the two manifests list different folders
- [x] 2.4 Check with `agy plugin validate`, and an install into a temporary `HOME`, that all 37 skills and the hook register

## 3. Skills and docs

- [x] 3.1 Add `skills/harnesses/references/codex.md` and `antigravity.md`, and how to recognize each harness
- [x] 3.2 Describe both harnesses in `harness-parity` and its references
- [x] 3.3 Install, update, remove and command steps in the README
- [x] 3.4 Change tests: `evals/harnesses/20261213T0805Z.md`, `evals/harness-parity/20261213T0805Z.md`
- [x] 3.5 Run the layer's triggers and skips, for the new `harness-parity` description

## 4. After merge

- [x] 4.1 Archive this change on `master`
