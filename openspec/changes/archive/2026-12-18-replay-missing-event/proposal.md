# Make the event a check waits on happen

## Why

An agent closing an OpenSpec change reached its last task, an operator check: one new item goes through the new code, and the user checks the result on a phone. The agent ran the real sync, and it found no new item. The agent then asked the user whether to wait for a new item, or to close the task with an older device test and the unit tests. The user called it a pointless question. The agent then did what it could have done first: it fetched a real archived item through the adapter the sync uses, ran the new code on it, and sent the result to the user's phone. That took a few minutes and no decision from the user.

That agent ran an install of the plugin from before `check-dont-ask`, so the skill was not loaded. It would not have helped: the skill says never to end a turn with a question the agent could act on, but its example is a yes-or-no approval, "Can I rerun the sync now?". Nothing in it covers a check whose trigger has not happened. Both options the agent offered were steps it could take, just the wrong ones, and it missed the third.

## What changes

- Under "Check instead", `check-dont-ask` says that when a check waits on an event that has not happened, such as a new upload, the agent causes it: it replays a real past item through the code the event runs, or starts the run itself, and says what that left untested.
- The agent does this alone when the replay or run only starts the app or tool, or changes test or mock data, unless the user said otherwise earlier.
- The agent always asks first when the replay or run could destroy something unrecoverable, above all remote data that other people use. Earlier approval does not cover it. In autonomous mode the step is postponed, as `autonomous-mode` already says for steps that need approval.
- The agent does not offer waiting for the event, or closing the check on weaker evidence, as options. It asks the user only for what the user alone can do, such as watching the result on a phone.

## Impact

- Capability `approvals` gains a requirement.
- Only `check-dont-ask` changes, and only while check-don't-ask mode is on.
