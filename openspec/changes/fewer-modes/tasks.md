# Tasks

## 1. Remove the modes

- [x] 1.1 Delete `skills/tldr-mode/`, `skills/straight-answers-mode/`, `skills/always-push-mode/`, `skills/check-dont-ask-mode/` and `skills/draft-first-mode/`, with their `agents/openai.yaml`

## 2. Update what named them

- [x] 2.1 `skills/chrisfls-mode/SKILL.md`: name each part by its skill, and drop the line that lets the user turn each off alone
- [x] 2.2 `metadata.owner` of `tldr-digest`, `straight-answers`, `check-dont-ask`, `keep-work-pushed` and `ask-before-notifying` becomes `chrisfls-mode`, and `straight-answers` stops naming `tldr-mode`
- [x] 2.3 README modes table
- [x] 2.4 `openspec/specs/approvals/spec.md`, through this change's delta

## 3. Tests

- [x] 3.1 Change test: `evals/chrisfls-mode/20261217T1017Z.md`, run with `scripts/skill-test.sh run evals/chrisfls-mode/20261217T1017Z.md`
- [x] 3.2 No persistent case names a removed skill, so none changes
