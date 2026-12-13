---
name: how
description: Use when the user asks how code works, wants a walkthrough before changing it, or asks where something should live, such as which package or layer owns it.
disable-model-invocation: true
---

<!-- Adapted from pstack's how skill, by poteto, MIT licensed: see LICENSE. -->

# How

Answer how code works, without changing it.

1. When the scope is ambiguous, state your reading and go on.
2. Start one subagent, as [[skill:harnesses]] says, with the user's question and this brief: "Explore the codebase and explain this area's architecture to a senior engineer new to it, so that they get a mental model good enough to start working in it confidently. Change no file."
3. Present its answer, with only light edits for clarity or context from the conversation.
