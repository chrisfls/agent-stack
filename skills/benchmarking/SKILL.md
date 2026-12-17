---
name: benchmarking
description: Use when measuring performance, or before reporting a speedup or a regression.
disable-model-invocation: true
user-invocable: false
disable-slash-command: true
metadata:
  index: engineering
  index-trigger: when measuring or reporting performance
---

<!-- Adapted from pstack's benchmark-checklist skill, by poteto, MIT licensed: see LICENSE. -->

# Benchmarking

Vet every performance number before you report it or act on it. Answer the two checks below for every number, and each question in `references/questions.md` for every number that is not a rough figure, with evidence from a run, not from reading the code.

- Numbers: a pull request's before and after, a regression, or a choice between libraries or settings.
- Hill-climbs: work toward a target, such as a page load under 1 s, over several changes or pull requests. Read `references/hill-climb.md` first.

When the user asks for a rough figure, one run and the two checks are enough. Say that it was one run. A choice between options is never a rough figure.

## Every number

- Did anything fail? Count errors and non-success responses, and check that outputs are correct, not only present. Rejections tend to be fast, and timeouts and retries slow. Add an error count to a script that has none.
- Did the work happen? Confirm that it ran inside the timed region: the request reached the server, the rows were written, the bytes were read, and the code used the result. Lazy code and timeouts give numbers for work that never ran.
  - Lazy code: a generator nobody iterates, a promise nobody awaits, a result the JIT drops.
  - Removed work: a change that deleted or skipped what it was meant to speed up. Suspect it in a cut near 100%, and run the old tests, from before the change, on the new code.

## Before the first run

- Write the claim you expect to make, as you would report it. The questions test that sentence.
  - "Export is 30% faster at p50 on the 60k-row dataset."
- Read the measurement script, and note what it times, counts and leaves out.
- Check the machine's load with `uptime`, against its core count: `nproc` on Linux, `sysctl -n hw.ncpu` on macOS. If it is busy, find out what runs. If you cannot stop it, alternate the sides so that both get the same noise, and say so in the report.
- Unless the user asked for a rough figure, read `references/questions.md`.

## Report

- Lead with the verdict: faster, slower, no measurable difference, or inconclusive.
- Give the number with its unit, the run count, the range and the limiter, in the unit and concurrency the user describes, as well as any per-request median or mean.
  - "p50 41 ms → 33 ms, median of 7 runs per side, range 32 to 35 ms after, bound by JSON parsing on one core."
- Report inconclusive, and name the gap, when you claim a difference but cannot name its limiter, when a side ran untuned, or when you could not answer both checks in "Every number".
- Put one main number in a pull request's description, and the runs, range and limiter evidence in a linked file or notes.
