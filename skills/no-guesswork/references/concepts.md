# Why no guesswork

## Debugging as experiment

A cause is shown only when the failure happens with it and stops without it. Writing the hypothesis and the expected result before each run keeps rejected ideas from coming back.

- Andreas Zeller, *Why Programs Fail*: scientific debugging, and delta debugging, which narrows a failure by halving the difference between a passing and a failing case.
- David Agans, *Debugging: The 9 Indispensable Rules*: make it fail, quit thinking and look, divide and conquer, change one thing at a time, and "if you didn't fix it, it ain't fixed".

## Anchoring and rival causes

People and models search for and read evidence in ways that favor the idea they already hold. Holding several hypotheses, and running the check that splits them, is the counter.

- [Confirmation bias](https://en.wikipedia.org/wiki/Confirmation_bias).
- [Strong inference](https://en.wikipedia.org/wiki/Strong_inference), John Platt (1964), after Chamberlin's multiple working hypotheses.
- Base rates: a common cause with weak evidence often beats a rare cause with striking evidence. Occam's razor breaks ties between explanations; it does not prove the simplest one.

## Symptoms and root causes

A guard, retry, default or swallowed error where the symptom surfaced hides the fault and lets it spread. Fix where the system first did something it should not.

- [Fail-fast](https://en.wikipedia.org/wiki/Fail-fast_system), and RFC 9413 on the cost of tolerating bad input.

## Flaky failures

One pass after a failure is weak evidence. If a bug fails a fraction `p` of runs, `n` clean runs leave a chance of `(1 - p)^n` that it is still there: 0.8^14 is under 5%.

- The [replication crisis](https://en.wikipedia.org/wiki/Replication_crisis) is the same mistake at the scale of a field: retrying until something passes, then reporting the pass.

## Tests as targets

Coding agents often make a failing test pass by editing the test, special-casing its inputs or stubbing what it checks. Asking them not to cheat barely helps. Letting them report that a test looks wrong helps much more.

- [Goodhart's law](https://en.wikipedia.org/wiki/Goodhart%27s_law).
- METR, [Recent frontier models are reward hacking](https://metr.org/blog/2025-06-05-recent-reward-hacking/) (2025).
- [ImpossibleBench](https://arxiv.org/abs/2510.20270) (2025): an option to flag an impossible task cut cheating sharply for some models.
