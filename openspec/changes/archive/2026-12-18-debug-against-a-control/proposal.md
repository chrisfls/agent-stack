# Debug against a control

## Why

A practitioner who debugged three production bugs with agents reports where the agents went wrong and what fixed it:

- The agent's first answers came from reading code and were wrong. A control run, with the same code and the new flag off, showed DNS lookups returning about 400 addresses against 5, which pinned the bug to a one-line choice of client.
- A slow p99 fit all seven candidate causes and ruled none out. The DNS count fit only one.
- A reproduction of a hang, built on clock skew, matched its symptoms but not the packet sequence of the real hangs.

Source: https://copyconstruct.medium.com/how-to-effectively-debug-when-you-no-longer-understand-the-code-bd3dcb2c5f7b.

`no-guesswork` already says to reproduce the failure and to keep two or more candidate causes, and to run the check that tells them apart. It does not say what makes a reproduction faithful, which facts tell causes apart, or to compare with a control.

## What changes

`no-guesswork` gains three sub-bullets:

- Under "Reproduce the failure": a reproduction counts only when it shows the same signal as the reports, such as the same error or packet sequence, not only the same symptom.
- Under "Keep two or more candidate causes": prefer a fact that only one cause explains, since a slow p99 fits most causes and rules out none.
- Under the same bullet: compare with a control, such as the same requests with the new flag off, and keep only the facts that differ from it.

The source's full matrix of causes against facts is left out: the check that tells causes apart already asks for it in one line.

## Impact

- The `no-guesswork` skill gains three lines, and a new `debugging` spec.
- The skill's description does not change.
- No script, hook or other skill changes.
