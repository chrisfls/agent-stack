# Hill-climbs in benchmarking

## Why

Practitioners now hand an agent a number and a target, such as "cut the data a page loads by 80%", and let it work for hours. Their reports show what made such runs pay off and what wasted them:

- A run told to aim for a 50% cut and to open pull requests as it went opened 16 in about 3 hours, for a 69.1% cut, and after small fixes all 16 merged. Each title and body carried a tag unique to the run, so the whole set could have been found and closed if the work had been bad.
- A run with benchmarks over real records copied into a test database cut 8.5 MB to 1.2 MB in 90 minutes. In another run, a model reported that it could not speed up a resume, because it had measured only a cold start and never a reopen.
- A run that grew into a 36,000-line pull request was never merged. A 300-line pull request taken from it gave a 68% gain and merged.
- One team keeps its gains with a CI check on a deterministic proxy, such as an instruction count or a render count, checked against wall time, with a ceiling that only moves down.
- Long runs went on until they met a target stated as a number, such as "do not stop until it is 2x faster".

Sources: https://www.youtube.com/watch?v=fpjDwg-1ATA, https://www.youtube.com/watch?v=DkNUoPbqdQ4, https://www.youtube.com/watch?v=FsDUOUV9Vs8, https://www.youtube.com/watch?v=NBCM_ZoWZo8 and https://alexop.dev/posts/pstack-playbooks-as-factories/.

`benchmarking` vets one number at a time. It says nothing about a run that changes code many times to push a number toward a target.

## What changes

- A new reference, `skills/benchmarking/references/hill-climb.md`, for a run that pushes one number toward a target: build and vet the measurement first, with realistic data and every path a user waits on; agree on a numeric target and stop at it; tag every pull request of the run; keep a change only when it beats the variation between runs; land each kept change on its own, as soon as it is measured; never merge a large exploratory branch whole; and keep the gain with a CI check on a proxy whose ceiling only moves down.
- One line near the top of `benchmarking`, next to the kinds of number it vets, says when to read it.

Choosing one primary metric with guardrails, and capping a run that stops making progress, are left to a separate change.

## Impact

- The `benchmarking` skill gains one line and one reference file, and a new `benchmarking` spec.
- The skill's description does not change.
- No script, hook or other skill changes.
