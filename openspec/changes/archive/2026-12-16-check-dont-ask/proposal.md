# Check instead of asking for approval

## Why

Agents ask the user to approve steps the user would approve, and end turns on those questions. In one long session the agent:

- kept following a rule from its handoff note, "do not start uploads without the user's go-ahead", after the user had approved real uploads for the tests;
- asked whether some deleted messages were the user's, though the project's design says only the tool writes there, and a subagent had already found what the messages were;
- ended turns with "Can I rerun the sync now?" for a sync built to resume safely, and with "once you say ok, I'll implement it" for a change the user had approved.

The user had answered most of these questions before, some many times. Each question cost a turn and stalled the work. No skill says when a step needs approval. The harness tells agents to confirm risky steps unless they are authorized, and the agents read every write as risky and nothing as authorized. `straight-answers` says to check before asking, but only for questions about facts, and only while its mode is on.

## What changes

- New mode `check-dont-ask-mode`, which `chrisfls-mode` turns on with its other modes. While it is on, the agent follows the new hidden skill `check-dont-ask` whenever it is about to take a step or ask for approval. A mode, rather than a trigger in the `engineering` index, because the question comes at the end of any turn, where no index trigger fires reliably, and because how much an agent does without asking is a preference each user sets, like draft-first mode. The skill says:
  - A step needs approval only when nothing the user said, no rule and no project design allows it, and it cannot be undone, reaches people, changes what other people use, or is a kind the user asked to approve. Deletions follow `safe-delete`, and messages follow `ask-before-notifying`.
  - Everything else is taken without asking, such as the requested work, the project's normal operation when its design makes a rerun safe, and changes that Git, a backup or a rerun can undo.
  - An approval covers its kind of step for the rest of the work. A later message from the user ends an earlier rule from a handoff, note or memory. A settled answer is never asked again.
  - Before a step, the agent finds the facts and runs the checks that would catch harm, keeps a list of the checks and what each showed, and reports the step with it. A check that shows an unaccepted risk is a reason to stop and ask.
  - A turn never ends with a question the agent could act on.
- `chrisfls-mode` gains the new mode as a part. The README lists the skill and the mode.
- `chrisfls-mode` says to read each part's skill right away, before any other step of the task. "Before your next reply" let agents put the reading off to a later turn, so a part such as this one was on but never read.

## Impact

- New capability `approvals`.
- No text that loads in every session changes. A session with the mode on reads the skill once, at the start.
- Steps that reach people, cannot be undone or change what others use still need approval, and `safe-delete`, `ask-before-notifying`, `no-gold-plating` and `autonomous-mode` keep their rules.
