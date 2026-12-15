# Tasks

This change alters no skill, so it adds no change test. Its evidence is the persistent runs in `evals.jsonl`, listed in `design.md`.

## 1. Runs

- [x] 1.1 Rerun every borderline case 5 times on Haiku at low effort
- [x] 1.2 Run each case that still missed 5 times on Haiku at medium effort and on Sonnet at low effort
- [x] 1.3 Read the traces of the misses

## 2. Decisions

- [x] 2.1 Settle each skill, as `design.md` records
- [x] 2.2 Change the `ship-task` trigger prompt and the `stop-digging` skip prompt, and run both 5 times on Haiku at low effort

## 3. Spec

- [x] 3.1 Add the requirement to `specs/skill-tests/spec.md`
