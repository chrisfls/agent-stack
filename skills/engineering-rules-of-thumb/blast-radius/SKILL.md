---
name: blast-radius
description: Use when checking what a change could break outside its diff, such as before shipping a risky change or reviewing a small diff you don't trust.
disable-model-invocation: true
metadata:
  owner: engineering-rules-of-thumb
  index: engineering-rules-of-thumb
  index-trigger: when checking what a change could break outside its diff
---

<!-- Adapted from pstack's blast-radius skill, by poteto, MIT licensed: see LICENSE and research/blast-radius.md. -->

# Blast radius

Find what a change breaks outside its diff, before it ships. Listing its callers is not the job, because a search finds them. The job is the breakage a search does not show.

A write-up that sounds right reads the same whether it is true or not. So find the one or two facts the change's safety depends on, and prove them by running code.

## Proof levels

Take each fact as far down this list as is cheap, and say where it stopped.

1. You said so. Worth nothing on its own.
2. You pointed at the line: a real `file:line`, or the library's own source.
3. You walked the failure step by step and showed it cannot happen.
4. You ran it: a script or test that calls the real code and fails loudly when you are wrong.
5. You reproduced it in the running app.

Level 4 is usually one small script that imports the library the app ships, and calls the function in question.

## Steps

1. Read the change: the pull request and its commits, the symbols it adds, changes and deletes, and what it now does differently, including what the diff does not spell out.
2. Find the one fact it is safe because of, such as "this call only drops cache entries that are already dead". When it holds, most risky cases clear at once. Spend your time here, not on a long list of maybes.
3. Look where a search stops.
   - The source of each library it calls, at its pinned version, with any local patch.
   - When things run: microtasks, teardown, the framework's lifecycle.
   - What a symbol search misses: JSON an API returns, a database column, a wire format, another language that reads the same bytes, a feature flag, code a few hops downstream.
4. Give each risk a real chance of happening and a real cost. Keep the confirmed risks, and list the ones you checked and cleared apart. Cite a real `file:line`. A search that finds nothing is an answer too. Never invent a caller or an API.
5. Prove the one fact with a script or test that runs the real code, and show its output.

## Report

- What the change does, including the part that is not obvious.
- The one fact it is safe because of, the level you proved it to, and the proof, or "unproven".
- Each risk: how it breaks, its `file:line`, how likely and how bad, and how to check it.
- What you checked and cleared, and why.
- The cheapest test or reproduction that catches the real bug before merging, with the script you wrote.

Write it as `agent-stack:know-your-audience` says, and leave out anything private before it goes anywhere public.
