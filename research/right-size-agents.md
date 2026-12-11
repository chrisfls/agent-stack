# Research for right-size-agents

The reasoning behind `skills/right-size-agents`. No skill names this file, so agents do not load it.

## Reasoning

- The maintainer set the model for each job on 2026-12-10: Opus medium to orchestrate threads, Opus low or Sonnet high for most coding, Opus high or Fable low for architecture, Haiku extra high, Sonnet medium or Opus low for validation by complexity, and Sonnet high to review draft messages.
- On 2026-12-11 the maintainer replaced the goal of the most value from a subscription, whose rule not to ration for weekly usage limits read as a contradiction, with the best accuracy at the speed each job needs. Each model got a strength: Haiku speed for high volume, Sonnet precision for coding, Opus attention and creativity for planning, trust and insight, and Fable the widest knowledge for the deepest insight and creativity. Coding moved from Opus low or Sonnet high to Sonnet high, validation to Opus low with Haiku for mechanical checks, and Fable gained a job of its own.
- Also on 2026-12-11: Opus low and medium are both good baselines for an orchestrator, which may start agents on cheaper or stronger models as each task needs.
