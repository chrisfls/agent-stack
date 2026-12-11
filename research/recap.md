# Research for recap

The reasoning behind `skills/recap`, and where its ideas come from. No skill names this file, so agents do not load it.

Renamed from `catch-me-up` on 2026-12-11, then to `recap` the same day, so that `catch-up` could name the report on pull requests and tickets, which reads as catching up on what happened elsewhere. Later that day `catch-up` became `whats-up`, and the two descriptions now say "thread recap" and "upstream recap", so that neither name has to carry the difference alone.

## Reasoning

- The user returns to a long session, often with several threads running, and needs the decisions waiting on them more than the story of the work. The reply spends its words on those decisions.
- Each decision carries enough to make it from the reply alone: the pick, the evidence, the effect on users and the risk. Dropping items to stay short defeats the purpose.
- The turn is read-only, so that a recap never changes what it reports.
- The reply shape stays with `straight-answers`. This skill states only where a recap differs from it.

## Sources

- pstack's `ketchup` skill, by poteto, at commit b5e70a6cd5086d029e369b7c46c1852b396912a5: https://github.com/cursor/plugins/blob/b5e70a6cd5086d029e369b7c46c1852b396912a5/pstack/skills/ketchup/SKILL.md
  - Rewritten instead of vendored, because the maintainer wanted another name, and because `ketchup` loads pstack's `bro` skill and draws charts with Cursor's `/visualize`, which neither harness has.
  - `skills/recap/LICENSE` keeps pstack's MIT license, and the skill names its source in a comment.
