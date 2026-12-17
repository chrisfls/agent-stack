# Tasks

## 1. Remove the modes

- [x] 1.1 Delete `skills/tldr-mode/`, `skills/straight-answers-mode/`, `skills/always-push-mode/`, `skills/check-dont-ask-mode/` and `skills/draft-first-mode/`, with their `agents/openai.yaml`

## 2. Update what named them

- [x] 2.1 `skills/chrisfls-mode/SKILL.md`: name each part by its skill, and drop the line that lets the user turn each off alone
- [x] 2.2 `metadata.owner` of `tldr-digest`, `straight-answers` and `keep-work-pushed` becomes `chrisfls-mode`, and `straight-answers` stops naming `tldr-mode`
- [x] 2.3 README modes table
- [x] 2.4 `openspec/specs/approvals/spec.md`, through this change's delta

## 3. List check-dont-ask and ask-before-notifying

- [x] 3.1 Both skills drop `disable-model-invocation` and their owner, and `scripts/codex-skill-policy.sh .` removes their `agents/openai.yaml`
- [x] 3.2 `chrisfls-mode` reads both as it turns on, outside its parts
- [x] 3.3 Skills that name `ask-before-notifying` use `chrisfls-stack:ask-before-notifying`
- [x] 3.4 README rows, and the context cost in the README and `docs/Context-cost.md`

## 4. Keep new modes from coming back

- [x] 4.1 `stack-principles`: a behavior every user wants that changes what the agent does becomes a listed skill, and a mode is only for a behavior toggled alone or a bundle
- [x] 4.2 `writing-skills/references/visibility-and-names.md` points at that rule
- [x] 4.3 `skill-delivery` spec, through this change's delta

## 5. Tests

- [x] 5.1 Change test: `evals/chrisfls-mode/20261217T1017Z.md`, run with `scripts/skill-test.sh run evals/chrisfls-mode/20261217T1017Z.md`
- [x] 5.2 No persistent case names a removed skill, so none changes
- [x] 5.3 Persistent cases for the two listed skills: `evals/ask-before-notifying.md` and `evals/check-dont-ask.md`
- [x] 5.4 Change tests with chrisfls mode off: `evals/ask-before-notifying/20261217T1923Z.md` and `evals/check-dont-ask/20261217T1923Z.md`
- [x] 5.5 Every trigger and skip case of the layer, for the new descriptions: `scripts/skill-test.sh run --kind trigger`, then `--kind skip`. After the last change to `check-dont-ask`'s description, only its own trigger and skip cases ran again.
- [x] 5.6 Change tests for the rule that a behavior every user wants is a listed skill, not a mode: `evals/stack-principles/20261217T2003Z.md` and `evals/writing-skills/20261217T2003Z.md`
