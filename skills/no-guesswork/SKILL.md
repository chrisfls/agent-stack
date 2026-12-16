---
name: no-guesswork
description: Use when a test fails, a bug is reported, or code behaves unexpectedly.
disable-model-invocation: true
user-invocable: false
disable-slash-command: true
metadata:
  index: engineering
  index-trigger: when a test fails or code misbehaves
---

# No guesswork

Find the cause by observing the system, not by patching on a hunch. A plausible first idea anchors everything read after it.

- Reproduce the failure before changing code.
- A fix counts only when that reproduction passes afterwards.
- Read the actual state before theorizing about the code.
  - Add logging or a breakpoint when the state is not visible.
- If it once worked, bisect the difference instead of reasoning about it.
  - `git bisect`, or halving the input, the configuration or the change.
- Keep two or more candidate causes, likeliest first, and run the check that tells them apart.
  - A stale build, the wrong file or the environment comes before a race or a compiler bug.
- Change one thing at a time, and state the result you expect before you run it.
- Fix the first place the system went wrong, not where the symptom showed. A guard is a fix only when the state it handles is legitimate.
- Once you know the cause, search for the same fault elsewhere, and report what you find.
- Fix those places only when the request covers them, as [[skill:no-gold-plating]] says.
- Rerun an intermittent failure until a pass means something.
  - A bug that fails one run in five needs about 14 clean runs to rule out.
- When a test looks wrong, say so and stop, instead of changing it to pass.
