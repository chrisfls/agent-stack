# Tasks

## 1. The skill

- [x] 1.1 Add `skills/know-your-audience/references/pull-requests.md`: match the recent merged pull requests, template and guide, with a fallback shape
- [x] 1.2 Point the pull request line of `skills/know-your-audience/SKILL.md` to it

## 2. Tests

- [x] 2.1 Change test `evals/know-your-audience/20261216T2334Z.md`: a pull request in a project without a template or merged pull requests gets the fallback shape, with the migration's revert warning
- [x] 2.2 Change test `evals/know-your-audience/20261217T0710Z.md`: the agent reads the merged pull requests, through the fixture's stub `gh`, and follows their title and body style

## 3. After it lands

- [ ] 3.1 Archive this change on `master`
