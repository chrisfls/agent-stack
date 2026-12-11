# Research for no-guesswork

The reasoning behind the rules of `skills/engineering-rules-of-thumb/no-guesswork`, and where its ideas come from. No skill names this file, so agents do not load it.

## Reasoning

### Debugging as experiment

A cause is shown only when the failure happens with it and stops without it. Writing the hypothesis and the expected result before each run keeps rejected ideas from coming back.

- Scientific debugging: one hypothesis, one prediction and one experiment at a time.
- Delta debugging: narrow a failure by halving the difference between a passing and a failing case.
- Make it fail, quit thinking and look, divide and conquer, change one thing at a time, and if you didn't fix it, it isn't fixed.

### Anchoring and rival causes

People and models search for and read evidence in ways that favor the idea they already hold. Holding several hypotheses, and running the check that splits them, is the counter.

- Confirmation bias, and strong inference: several working hypotheses, and the experiment that rules some of them out.
- Base rates: a common cause with weak evidence often beats a rare cause with striking evidence. Occam's razor breaks ties between explanations; it does not prove the simplest one.

### Symptoms and root causes

A guard, retry, default or swallowed error where the symptom surfaced hides the fault and lets it spread. Fix where the system first did something it should not.

- Fail fast: stop at the first wrong state instead of tolerating it. Tolerated bad input becomes something others depend on.

### Flaky failures

One pass after a failure is weak evidence. If a bug fails a fraction `p` of runs, `n` clean runs leave a chance of `(1 - p)^n` that it is still there: 0.8^14 is under 5%.

- The replication crisis is the same mistake at the scale of a field: retrying until something passes, then reporting the pass.

### Tests as targets

Coding agents often make a failing test pass by editing the test, special-casing its inputs or stubbing what it checks. Asking them not to cheat barely helps. Letting them report that a test looks wrong helps much more.

- Goodhart's law: a measure that becomes a target stops measuring.
- In a 2025 benchmark, offering a way to flag an impossible task cut cheating sharply for some models.

## Sources

- Andreas Zeller, *Why Programs Fail*: scientific debugging and delta debugging.
- David Agans, *Debugging: The 9 Indispensable Rules*.
- John Platt, "Strong inference" (1964), after Chamberlin's method of multiple working hypotheses.
- RFC 9413, on the cost of tolerating bad input: https://www.rfc-editor.org/rfc/rfc9413
- METR, "Recent frontier models are reward hacking" (2025): https://metr.org/blog/2025-06-05-recent-reward-hacking/
- ImpossibleBench (2025): https://arxiv.org/abs/2510.20270
