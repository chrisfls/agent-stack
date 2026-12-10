---
name: stop-digging
description: Use when two attempts based on the same idea have failed.
disable-model-invocation: true
---

# Stop digging

Two attempts share an idea when they assume the same cause or the same fix, even if their code differs.

1. Make no further change based on the idea.
2. Write the idea in one sentence: "<cause> makes <symptom>".
3. Name a check whose result differs when the idea is false, and run it.
4. If the check refutes the idea, revert every attempt based on it, and look for another cause with `chrisfls-agent-stack:no-guesswork`.
5. If the check confirms it, make one more attempt, shaped by what the check showed.
6. Stop and report the idea, each attempt, the check and its result, and ask how to go on, when:
   - that attempt failed too;
   - you have no other cause to test;
   - the next attempt can't be reverted, or takes more than about ten minutes, such as a full CI run.

Decide each step by its cost and what it can achieve. Effort already spent is not a reason to continue.

For the reasoning behind these rules, read `references/concepts.md`.
