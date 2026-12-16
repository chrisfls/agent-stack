# Take a choice the user's own words already make

## Why

Agents ask the user to pick between options when the user's own words, a rule, the docs or the project's design already pick one. The tell is the recommendation: its reason is what the user said. In one session the agent:

- asked whether to replace a table of special cases with two rules, recommending it because "you concluded there are no exceptions, so the code should say so";
- asked whether an item survives a fight that starts on the way back, recommending yes because it "matches" the user's own sentence that the companion may fight before it hands the item over.

The user had to answer both, and called the second one pointless. Earlier corrections of the same kind go back two months.

`tldr-digest`, which sets the format of every question in TL;DR mode, teaches the mistake. Its only example asks a settled question: option 1 "matches the docs", and the reason given for it is "the docs already say seconds". Agents copy the nearest example. `straight-answers` and `check-dont-ask` already say to check before asking and never to ask what was answered, and the agent asked anyway.

## What changes

- `tldr-digest`'s example asks a question that nothing settles: what the answer costs needs the user's judgment, and the paragraph says why no doc or issue decides it.
- Its context paragraph says why nothing the user said or the project states decides the question.
- Before the agent asks the user to choose, it writes its reason to recommend an option. When that reason says "you" or "your", or cites a rule, the design or the docs, such as "it keeps your rule", the user has already chosen: the agent asks nothing about it and takes that option in one line, where the user's words may stand. The skill shows such a line.
- Its `*Why I recommend 1:*` bullet gives the trade-off that tips the choice, with no "you", "your", rule, design or docs in it. Those are words a small model can check for, where "never the user's words" was not enough: in a test, the skill with only that wording still gave the user's own rule as the reason.

## Impact

- Capability `approvals` gains a requirement.
- Only `tldr-digest` changes, and only in TL;DR mode. No text that loads in every session changes.
