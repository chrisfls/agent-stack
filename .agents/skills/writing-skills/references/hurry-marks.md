# Hurry marks

`skills/hurry-mode` lets the user trade slow checks for speed. Each skill decides which of its checks hurry mode may skip.

- Mark a check "unless in a hurry" only when it is slow and a later step still catches what it misses.
  - Rerunning checks before a push that CI also runs.
  - Starting the app to try a change.
  - A long automated review before a human one.
- Keep every check that guards against harm no later step can undo, even in a hurry. Leave it unmarked.
  - Lost work, leaked secrets, a failing change on a branch that deploys, production data, messages sent to people.
- When hurry mode should change a step instead of skipping a check, add a line that starts with "Hurry rule:" to that skill.
  - `restack`: "Hurry rule: restack at once, without waiting for the stack to be idle."
