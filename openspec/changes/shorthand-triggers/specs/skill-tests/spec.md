## ADDED Requirements

### Requirement: Shorthand trigger cases

A skill that users often start with a few words MAY have a `## trigger: shorthand` case in `evals/<skill>.md`, a request as short as they type it, such as "continue" or "ship it". It SHALL run and pass as any other trigger case.

#### Scenario: A request in a few words

- GIVEN `evals/resume-work.md` with a `## trigger: shorthand` case whose prompt is "continue"
- WHEN `scripts/skill-test.sh run resume-work --kind trigger` runs
- THEN the case runs beside the full-sentence trigger case
- AND it passes when the skill fires in at least 2 of 3 runs
