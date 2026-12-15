# Tasks

The test of this change: `evals/ship-slice/20261215T1638Z.md`, which checks that a slice's report ends with a "Not verified" list and that its verification covers side effects.

## 1. Skill

- [x] 1.1 Add the side-effect and real-environment bullets to step 4 of `ship-slice`
- [x] 1.2 Add the "Not verified" list to step 11 of `ship-slice`
- [x] 1.3 Keep the body under the size limit

## 2. Tests and checks

- [x] 2.1 Write and run the change test
- [ ] 2.2 Run `claude plugin validate .` and `scripts/check-sync.sh .`
