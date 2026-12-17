# Write skill lines that read one way

## Why

The maintainer's reviews of pull requests #70 and #71 asked for clearer, smoother skill text, though the rules in it were right.

- On #71, "Name in your reply each one you leave, and why." was "weird": "each one" has no object. The line "If you stopped an app you had started, ask in your reply whether to start it again, for the user to test by hand." hid its real condition, whether the user will test by hand, in a purpose clause at the end. It also sat badly under its parent bullet.
- On #70, each sentence of the goal-runs reference held two ideas, and a term came before its explanation. The fix was a rewrite for smoothness.

The `writing-skills` repository skill asks for "short, unambiguous rules" but gives no way to check one. `unslop` names the actor (rule 29) and asks for one idea per sentence (rule 28), and `ai-writing-patterns` has missing actors. Neither covers a vague object, a condition hidden in a purpose clause, or a sub-bullet that clashes with its parent, and neither asks for a reread before commit.

## What changes

- `writing-skills` has two more lines under "write short, unambiguous rules", and a reread step:
  - Name who acts, on what and when, as `unslop` rule 29 says, and write the object out instead of "it" or "each one".
  - Move a condition that sits in a trailing purpose, such as "for the user to test it by hand", into the "if" clause.
  - Before each commit, reread each new line under its parent, and fix what reads two ways or clashes with its parent.
- Its body stays under the 3,000-character limit, at 2,985. To make room, its summary of `references/skill-content.md` is one sentence, since that file holds the same four points, and the line on markers is shorter. No other rule is lost.

## Impact

- New capability `skill-writing`.
- Repository skill `writing-skills` only. Nothing the plugin installs changes.
