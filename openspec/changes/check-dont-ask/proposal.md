# Check instead of asking for approval

## Why

Agents ask the user to approve steps the user would approve, and end turns on those questions. In one long session the agent:

- kept following a rule from its handoff note, "do not start uploads without the user's go-ahead", after the user had approved real uploads for the tests;
- asked whether some deleted messages were the user's, though the project's design says only the tool writes there, and a subagent had already found what the messages were;
- ended turns with "Can I rerun the sync now?" for a sync built to resume safely, and with "once you say ok, I'll implement it" for a change the user had approved.

The user had answered most of these questions before, some many times. Each question cost a turn and stalled the work. No skill says when a step needs approval. The harness tells agents to confirm risky steps unless they are authorized, and the agents read every write as risky and nothing as authorized. `straight-answers` says to check before asking, but only for questions about facts, and only while its mode is on.

## What changes

- New hidden skill `check-dont-ask`, joined to the `engineering` index, with the trigger "when a task runs or reruns a job, sync, upload, import or export, or before asking the user to approve a step". It says:
  - A step needs approval only when nothing the user said, no rule and no project design allows it, and it cannot be undone, reaches people, changes what other people use, or is a kind the user asked to approve. Deletions follow `safe-delete`, and messages follow `ask-before-notifying`.
  - Everything else is taken without asking, such as the requested work, the project's normal operation when its design makes a rerun safe, and changes that Git, a backup or a rerun can undo.
  - An approval covers its kind of step for the rest of the work. A later message from the user ends an earlier rule from a handoff, note or memory. A settled answer is never asked again.
  - Before a step, the agent finds the facts and runs the checks that would catch harm, keeps a list of the checks and what each showed, and reports the step with it. A check that shows an unaccepted risk is a reason to stop and ask.
  - A turn never ends with a question the agent could act on.
- The README lists the skill.

## Impact

- New capability `approvals`.
- The `engineering` description, which loads in every session, grows by one trigger.
- Steps that reach people, cannot be undone or change what others use still need approval, and `safe-delete`, `ask-before-notifying`, `no-gold-plating` and `autonomous-mode` keep their rules.
