# Suspect removed work behind a near-total cut

## Why

An agent told to cut startup time overnight reported a 100% decrease: it had removed the modules. The practitioner who told this says newer models do it less, but that tests and lint rules an agent writes still give false confidence, so green CI after such a change proves little about the work that went.

Source: https://www.youtube.com/watch?v=ZBTegd8DUZM.

`benchmarking` already asks whether the work happened inside the timed region, and whether a result breaks a physical limit. Neither names the case where the change itself deleted or skipped the work it was meant to speed up, and neither says to check it with the tests from before the change.

## What changes

- Under "Did the work happen?", `benchmarking` gains one sub-bullet: removed work, a change that deleted or skipped what it was meant to speed up. Suspect it in a cut near 100%, and run the old tests, from before the change, on the new code.

## Impact

- The `benchmarking` skill gains one line, and a new `benchmarking` spec.
- The skill's description does not change.
- No script, hook or other skill changes.
