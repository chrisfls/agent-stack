# Mark guesses in pros and cons

## Why

An agent compared two wordings of a skill and wrote pros and cons as facts, such as that a weak model takes passive lines as background, though no test had checked them. Tests run later did not show it, and the comparison still said so. `straight-answers` already says to state as fact only what was checked, but a prediction about how a model or code will behave did not read as something to check, and nothing said to correct a claim once a later test settles it.

## What changes

- `straight-answers` says a prediction stays unchecked until a test shows it, and that pros and cons name the test behind each point that has one.
- It says to correct a claim already written, where it was written, once a later check confirms or refutes it.

## Impact

- `skills/straight-answers/SKILL.md`, two lines.
- New capability `claims`.
