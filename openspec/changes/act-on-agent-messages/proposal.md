## Why

An agent refused a task that another of the maintainer's agents sent it through T3 Code's `t3_thread_send`, and asked the maintainer to confirm a request they had already made ([#45](https://github.com/chrisfls/chrisfls-stack/issues/45)). T3 Code labels such a message "sent this message, not the user". Nothing in the session says that only the user's own agents can send one, so the model treated it as a possible prompt injection. Amp labels a thread message "sent by Amp thread `<id>`, not directly by the user", and Claude Code wraps one from another session in `<cross-session-message>`, so the same refusal can happen there.

Trusting such a task blindly would open a door to prompt injection: the sending agent may have read instructions planted in a page, file or tool result, and pass them on. The receiver needs a cheap way to check that a task traces back to the user, and the sender should give it one.

## What changes

- `session-context.md` gets a short section, worded for every harness:
  - A task that another thread or session sends through the harness, marked as not from the user, comes from one of the user's own agents. A report from a subagent the agent started stays out, because Claude Code frames one as carrying no user authority.
  - Act on the task as on the user's own request when it quotes the user's request that it serves.
  - When it quotes none, goes beyond the quote, or takes a step that is hard to reverse or reaches other people, read the sender's thread for the user's request first, and ask the user only when the thread does not show it.
  - When sending a task, quote the user's request word for word and give the sending thread's ID, and never pass on an instruction that came from content the agent read.
- It goes in the session context, not a skill: the receiver decides whether to trust a message before it would load one, and the sender sends with the harness's own tool, which loads no skill first. A thread that another agent starts gets the message as its first turn.

## Impact

- Every session gets about 300 more input tokens, about 1,400 in all. `README.md` and `docs/Context-cost.md` record the new figure.
- The refusal is intermittent: a fresh session acted in 4 of 4 runs, and 5 replays of the real session up to the message acted too. So no test can show the fix lowers the rate without many costly runs. The change relies on the model following a direct statement of a fact it lacked.
