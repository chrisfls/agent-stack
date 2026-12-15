## 1. Session context

- [x] 1.1 Add the paragraph on messages from other agents to `session-context.md`.
- [x] 1.2 Measure the context cost, run `scripts/check-context-cost.sh --approve <tokens>`, and update `docs/Context-cost.md`.

## 2. Checks

- [x] 2.1 Check that a message from another thread or session still gets acted on, with the plugin from this branch, labeled as T3 Code, Amp and Claude Code label one: runs on Sonnet 5.5 in Claude Code, by hand, since no skill changes.
- [x] 2.2 `claude plugin validate .`, the OpenSpec validation and `scripts/check-sync.sh --fetch .`.
