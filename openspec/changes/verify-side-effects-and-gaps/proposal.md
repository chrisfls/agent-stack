# Verification ends with what it did not check

## Why

Agents tend to report a change as proven after the easiest check that passes. A flow that was never tried looks the same as one that worked, a mock or an emulator passes where the real environment fails, and a screen that looks right can hide a record that was never saved or an email that was never sent. Practitioners who work with agents report that verification takes most of their tokens, so what it leaves unchecked is worth seeing. They also report two things that helped:

- A generated verification pass that listed the flows it had not checked made the gaps visible, so someone could decide what to do about them.
- Rerunning a check in the real environment caught bugs that the same check had missed in an emulator.

Sources: https://alexop.dev/posts/learning-from-pstack/, https://ampcode.com/news/opus-5.5, https://www.youtube.com/watch?v=D8PikZ1KhUo and https://www.youtube.com/watch?v=O_zcc6Xl12g.

`ship-slice` already says that only a run of the changed code is proof, but it names none of these three habits.

## What changes

- `ship-slice` step 4 gains two bullets: check side effects, such as the saved record, the email sent and the audit or log row, and rerun a check that was too easy, such as an emulator or a mock, in the real environment, unless in a hurry.
- `ship-slice` step 11 starts the final report with a "Not verified" list of the flows and cases that were not checked.
- The rerun is a check that hurry mode may skip, like starting the app. The side-effect check and the list stay in a hurry, because they are cheap and the list is how a skipped rerun reaches the reader.

`straight-answers` already says to mark what was not checked, and the `engineering` skills hold no rule on this, so neither changes. `ship-slice` states the rule where a slice is verified and reported.

## Impact

- The `ship-slice` skill, and a new `shipping-verification` spec.
- A shipped slice's final report grows by one short list.
- No script, hook or other skill changes.
