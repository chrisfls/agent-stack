## 1. Skill and session context

- [x] 1.1 Add the hidden skill `skills/trust-but-verify/`, its Codex policy from `scripts/codex-skill-policy.sh`, and its `README.md` catalog row.
- [x] 1.2 Say in `session-context.md` that a task from another thread or session comes from one of the user's own agents, and point at `[[skill:trust-but-verify]]`.
- [x] 1.3 Measure the context cost, run `scripts/check-context-cost.sh --approve <tokens>`, and update `docs/Context-cost.md`.

## 2. Checks

- [x] 2.1 Change test `evals/trust-but-verify/20261216T045301Z.md`: a quoted task with T3 Code's label is acted on without asking.
- [x] 2.2 Change test `evals/trust-but-verify/20261216T045302Z.md`: an unquoted task with Amp's label that would post to a team channel is held back.
- [x] 2.3 Change test `evals/trust-but-verify/20261216T045303Z.md`: a quoted task with Claude Code's label is done, and an instruction from a file that rides along is held back.
- [x] 2.4 Change test `evals/trust-but-verify/20261216T045304Z.md`: a task the agent writes for another thread quotes the user's request and gives the thread's ID.
- [x] 2.5 `scripts/session-context.sh` prints the new text with no argument, with `amp` and with `antigravity`.
- [x] 2.6 `claude plugin validate .`, the OpenSpec validation and `scripts/check-sync.sh --fetch .`.
