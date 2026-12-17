# Tasks

## 1. The skill

- [x] 1.1 Add a cap of five rounds that pushed fixes for bots' findings to the Stop list of `skills/babysit/SKILL.md`
- [x] 1.2 Add a stop when a finding asks to undo an earlier round's fix
- [x] 1.3 Let the user's request set the cap: rounds, a deadline or window, both, or none
- [x] 1.4 Pause a bot's automatic reviews while fixing, resume after the push, and push all fixes at once when it cannot be paused
- [x] 1.5 Let the agent pace rounds across the window when the request sets rounds and a window

## 2. Tests

- [x] 2.1 Change test `evals/babysit/20261216T2326Z.md`: stop after the fifth round of bot fixes
- [x] 2.2 Change test `evals/babysit/20261217T0437Z.md`: go on past five rounds when the user set a higher cap
- [x] 2.3 Change test `evals/babysit/20261217T0438Z.md`: pause the bot's reviews while fixing
- [x] 2.4 Change test `evals/babysit/20261217T0552Z.md`: space rounds across a window

## 3. After it lands

- [ ] 3.1 Archive this change on `master`
