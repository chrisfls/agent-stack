# Research for pre-commit-checks

The reasoning behind the rules of `skills/pre-commit-checks`. No skill names this file, so agents do not load it.

Renamed from `preflight-checks` on 2026-12-11, at the maintainer's request.

## Reasoning

- A push that breaks the build or a deploy is almost as bad as lost work.
- Split out of `keep-work-pushed` on 2026-12-10, when the maintainer asked for one responsibility per knowledge skill: losing work and breaking a shared environment are separate harms.
