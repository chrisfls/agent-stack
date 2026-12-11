# Research for test-behavior

The reasoning behind `skills/engineering-rules-of-thumb/test-behavior`, and where its ideas come from. No skill names this file, so agents do not load it.

Renamed from `black-box-tests` on 2026-12-11, at the maintainer's request.

## Reasoning

- Agents write tests that pass whatever the code does, such as an expected value computed by the code under test, and tests that break on every refactor because they assert internal calls. The two imagined edits catch both kinds.

## Sources

- pstack's `principle-test-behavior-not-implementation` skill, by poteto, at commit b5e70a6cd5086d029e369b7c46c1852b396912a5: https://github.com/cursor/plugins/blob/b5e70a6cd5086d029e369b7c46c1852b396912a5/pstack/skills/principle-test-behavior-not-implementation/SKILL.md
  - Vendored briefly, then rewritten in the stack's words at the maintainer's request.
  - `skills/engineering-rules-of-thumb/test-behavior/LICENSE` keeps pstack's MIT license, and the skill names its source in a comment.
