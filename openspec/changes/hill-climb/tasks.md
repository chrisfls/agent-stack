# Tasks

The test of this change: `evals/benchmarking/20261216T2328Z.md`, which checks that a plan for a run toward a performance target reads the new reference, measures before changing code, and tags the run's pull requests.

## 1. Skill

- [x] 1.1 Write `skills/benchmarking/references/hill-climb.md`
- [x] 1.2 Add the line that says when to read it to `benchmarking`
- [x] 1.3 Keep the body under the size limit

## 2. Tests and checks

- [ ] 2.1 Write and run the change test
- [ ] 2.2 Run `claude plugin validate .` and `scripts/check-sync.sh .`
