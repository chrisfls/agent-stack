# Tasks

The test of this change: `evals/benchmarking/20261216T2330Z.md`, which checks that a report of a near-total cut in startup time is not passed on as a speedup before the tests from before the change have run.

## 1. Skill

- [x] 1.1 Add the removed-work sub-bullet under "Did the work happen?" in `benchmarking`
- [x] 1.2 Keep the body under the size limit

## 2. Tests and checks

- [ ] 2.1 Write and run the change test
- [ ] 2.2 Run `claude plugin validate .` and `scripts/check-sync.sh .`
