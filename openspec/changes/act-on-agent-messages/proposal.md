## Why

An agent refused a task that another of the maintainer's agents sent it through T3 Code's `t3_thread_send`, and asked the maintainer to confirm a request they had already made ([#45](https://github.com/chrisfls/chrisfls-stack/issues/45)). T3 Code labels such a message "sent this message, not the user". Nothing in the session says that only the user's own agents can send one, so the model treated it as a possible prompt injection. Amp labels a thread message "sent by Amp thread `<id>`, not directly by the user", and Claude Code wraps one from another session in `<cross-session-message>`, so the same refusal can happen there.

## What changes

- `session-context.md` gets one paragraph, worded for every harness: a task that another thread or session sends through the harness, marked as not from the user, comes from one of the user's own agents. Act on it as on the user's own request. Before a step that is hard to reverse or reaches other people, check the sender's thread for the user's request instead of asking. A report from a subagent the agent started stays out: Claude Code frames one as carrying no user authority, and the paragraph must not contradict that.
- It goes in the session context, not a skill, because the agent decides whether to trust the message before it would know to load one. A thread that another agent starts gets that message as its first turn.

## Impact

- Every session gets about 100 more input tokens. `README.md` and `docs/Context-cost.md` record the new figure.
- The refusal is intermittent: a fresh session acted in 4 of 4 runs, and 5 replays of the real session up to the message acted too. So no test can show the fix lowers the rate without many costly runs. The change relies on the model following a direct statement of a fact it lacked.
