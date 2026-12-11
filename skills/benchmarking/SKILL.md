---
name: benchmarking
description: Use when measuring performance, or before reporting a speedup or a regression.
disable-model-invocation: true
user-invocable: false
metadata:
  index: engineering-rules-of-thumb
---

<!-- Adapted from pstack's benchmark-checklist skill, by poteto, MIT licensed: see LICENSE and research/benchmarking.md. -->

# Benchmarking

Vet every performance number before you report it or act on it, such as a pull request's before and after, a regression, or a choice between libraries or settings. Answer each question in `references/questions.md` with evidence from a run, not from reading the code.

When the user asks for a rough figure, one run is enough. Still answer questions 4 and 7, and say that it was one run. A choice between options is never a rough figure.

## Before the first run

- Write the claim you expect to make, as you would report it, such as "export is 30% faster at p50 on the 60k-row dataset". The questions test that sentence.
- Read the measurement script, and note what it times, counts and leaves out.
- Check the machine's load with `uptime`, against its core count: `nproc` on Linux, `sysctl -n hw.ncpu` on macOS. If it is busy, find out what runs. If you cannot stop it, alternate the sides so that both get the same noise, and say so in the report.
- Read `references/questions.md`.

## Report

- Lead with the verdict: faster, slower, no measurable difference, or inconclusive.
- Give the number with its unit, the run count, the range and the limiter, such as "p50 41 ms → 33 ms, median of 7 runs per side, range 32 to 35 ms after, bound by JSON parsing on one core".
- Report inconclusive, and name the gap, when you claim a difference but cannot name its limiter, when a side ran untuned, or when you could not answer questions 4 and 7.
- Put one main number in a pull request's description, and the runs, range and limiter evidence in a linked file or notes.
