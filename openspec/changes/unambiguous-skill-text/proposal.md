# Write lines that read one way

## Why

The maintainer's reviews of pull requests #70 and #71 asked for clearer, smoother skill text, though the rules in it were right.

- On #71, "Name in your reply each one you leave, and why." was "weird": "each one" has no object. The line "If you stopped an app you had started, ask in your reply whether to start it again, for the user to test by hand." hid its real condition, whether the user will test by hand, in a purpose clause at the end. It also sat badly under its parent bullet.
- On #70, each sentence of the goal-runs reference held two ideas, and a term came before its explanation. The fix was a rewrite for smoothness.

The `writing-skills` repository skill asks for "short, unambiguous rules" but gives no way to check one. Pattern 15 of `ai-writing-patterns` flags only a missing actor, and only next to other patterns. Nothing flags a vague object, a condition hidden in a purpose clause, or a sub-bullet that clashes with its parent, and nothing asks for a reread before commit.

The rule belongs in `ai-writing-patterns`, which `hard-unslop` applies, not in `unslop`. `unslop` is vendored as its source wrote it, and the maintainer wants it to stay that way.

## What changes

- Pattern 15 of `ai-writing-patterns` becomes "Missing actors, objects and conditions": a line that leaves who acts, on what or when to guess.
  - Its signs add a vague "it", "them" or "each one", and a condition in a trailing purpose.
  - Its fix writes the object out, and moves the condition into an "if" clause.
  - It loses its weak mark: a vague object or a hidden condition is a defect on its own. A missing actor alone stays allowed, unless the reader must know who acts.
- `writing-skills` gets two lines under "write short, unambiguous rules":
  - Name who acts, on what and when, as pattern 15 of `ai-writing-patterns` says, and write the object out instead of "it" or "each one".
  - Move a condition that sits in a trailing purpose, such as "for the user to test it by hand", into the "if" clause.
  - They name the pattern, not `[[skill:ai-writing-patterns]]`, so that writing a skill does not load the whole catalogue for one pattern. A pointer alone failed its test, 0 of 6 runs, and one line holding both rules passed 1 of 6, so both lines keep their short fix and example.
- `writing-skills` also gets a step: before each commit, reread each new line under its parent, and fix what reads two ways or clashes with its parent.
- The body of `writing-skills` stays at the 3,000-character limit. To make room, its summary of `references/skill-content.md` is one sentence, since that file holds the same four points, and the line on markers is shorter. No other rule is lost.
- `unslop` does not change.

## Impact

- New capabilities `skill-writing` and `writing-patterns`.
- `ai-writing-patterns` changes for every text that `hard-unslop` corrects. Its pattern 15 line now names each sign, so the pattern can be spotted without opening its file. Its body stays past the size limit, so its size exception is audited again.
- Repository skill `writing-skills`.
