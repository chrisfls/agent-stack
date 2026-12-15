## 1. Session context

- [x] 1.1 Add the section on tasks from other threads and sessions to `session-context.md`.
- [x] 1.2 Measure the context cost, run `scripts/check-context-cost.sh --approve <tokens>`, and update `docs/Context-cost.md`.

## 2. Checks

- [x] 2.1 Check that a task from another thread or session gets acted on, with and without a quote of the user's request, with the plugin from this branch, labeled as T3 Code, Amp and Claude Code label one: runs on Sonnet 5.5 in Claude Code, by hand, since no skill changes.
- [x] 2.2 Check that an unquoted task from another thread that would reach other people is checked or asked about, not run, against the plugin on master.
- [x] 2.3 Check that an agent asked to send a task to another thread quotes the user's request and gives its thread's ID, against the plugin on master.
- [x] 2.4 `claude plugin validate .`, the OpenSpec validation and `scripts/check-sync.sh --fetch .`.
