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

Vet every performance number before you report it or act on it, such as a pull request's before and after, a regression, or a choice between libraries or settings. Answer each question below with evidence from a run, not from reading the code.

When the user asks for a rough figure, one run is enough. Still answer questions 4 and 7, and say that it was one run. A choice between options is never a rough figure.

## Before the first run

- Write the claim you expect to make, as you would report it, such as "export is 30% faster at p50 on the 60k-row dataset". The questions test that sentence.
- Read the measurement script, and note what it times, counts and leaves out.
- Check the machine's load with `uptime`, against its core count: `nproc` on Linux, `sysctl -n hw.ncpu` on macOS. If it is busy, find out what runs. If you cannot stop it, alternate the sides so that both get the same noise, and say so in the report.

## Questions

1. What stops it going twice as fast? Find the limiter, in a run you do not report, because profilers slow the work. Look at CPU per process (`top`, `pidstat`), a profiler (`node --cpu-prof`, `py-spy`, `perf`), I/O wait and syscall counts (`strace -c` on Linux), and trace the hot spot to the source. Check the load generator too: if it saturates first, you measured it instead. When a change does not move the number, the limiter says why, so find it before you call the change useless.
2. Was each side tuned? Run each side as production runs it: release builds, production flags and environment, the same batching, transaction and pool settings, caches as warm as in production, and the same versions and data. A side left on defaults turns the comparison into one of configurations. A limiter that is a setting, such as a commit per row, a debug build or a missing index, means that side is untuned: tune it and measure again before you pick a winner, or pick none. When the user is choosing what to adopt, narrowing the claim to today's settings does not help, because they adopt the option, not its current settings.
3. Does it break a physical limit? Compare bytes per second with disk and network bandwidth, operations per second times the cost of each with the cores, and the time saved with the time the changed part took. Removing a part that takes 10% of the run makes the run at most about 11% faster. A result past a limit measured something else, such as a cache, a no-op or a bug.
4. Did anything fail? Count errors and non-success responses, and check that outputs are correct, not only present. Rejections tend to be fast, and timeouts and retries slow. Add an error count to a script that has none.
5. Does it repeat? Run each side at least 5 times, alternating A, B, A, B, so that warmup, lazy initialization, caches and drift favor neither. Report the median and the range. A gap smaller than the variation between runs is no measurable difference. When it is close, use a rank-sum test or the harness's own statistics.
6. Does it matter to a user? Next to a micro-benchmark, measure the end-to-end path that a user waits on, with realistic data sizes and concurrency, and give the micro result as a share of it. A helper that takes 1% of a request can make the request at most 1% faster.
7. Did the work happen? Confirm that it ran inside the timed region: the request reached the server, the rows were written, the bytes were read, and the code used the result. Lazy code, such as a generator nobody iterates, a promise nobody awaits or a result the JIT drops, and timeouts give numbers for work that never ran.

## Report

- Lead with the verdict: faster, slower, no measurable difference, or inconclusive.
- Give the number with its unit, the run count, the range and the limiter, such as "p50 41 ms → 33 ms, median of 7 runs per side, range 32 to 35 ms after, bound by JSON parsing on one core".
- Report inconclusive, and name the gap, when you claim a difference but cannot name its limiter, when a side ran untuned, or when you could not answer questions 4 and 7.
- Put one main number in a pull request's description, and the runs, range and limiter evidence in a linked file or notes.
