---
name: teach
description: Use when the user asks to understand a change or subsystem, such as "teach me this", "help me really understand X" or "explain this change to me".
disable-model-invocation: true
metadata:
  size-exception: sha256:94823e59b284
---

<!-- Adapted from pstack's teach skill, by poteto, MIT licensed: see LICENSE. -->

# Teach

Explain what a thing is, how it works and why it is built that way, in one plain account at the person's pace. Change nothing.

1. Decide the few things they should walk away understanding. Choose them from why they're asking (about to change it, reviewing it, debugging it, new to it) and what they already know, both read from the conversation, not quizzed out of them. Skip what they plainly already know. Put the depth where their question is.
2. Read the code enough to get oriented, then run [[skill:how]] for how it works and [[skill:why]] for why, in parallel, and do not redo their work. Run only one when a small change needs no more. Keep `why`'s confidence language intact, because its hedges are findings, not style.
3. Start with a plain definition. Name the thing and say what it is in general terms, the way a senior engineer would say it out loud, with its common name if it has one. Then tie it to the case in front of you ("in X, we use this to ...") and build from there: how it works, the deeper reasons, the edge cases. For each part, explain the idea so it clicks: the problem it solves and how it actually works. Walk through what happens as the person does the thing (opens a long chat, scrolls up) when that is what makes it land. Listing functions and constants is reference, not teaching. Don't print framing labels ("the one idea to hold onto", "the thing to walk away with", "the key insight", "at its core", "TL;DR"). Give the smallest complete answer first, a sentence or two, not a dense paragraph, then stop. Add layers when they ask. Never a wall of text.
4. Keep it a conversation, not a lecture or a performance. Offer to go deeper or move on, and follow their lead. No quizzes. No pacing theater. Don't print "Pause", don't ask them to say it back, don't announce "the sentence to nail", and don't flag a part as important or hard ("here is the part worth slowing down on", "this is the tricky part", "here is where it gets interesting"). Just say it. When you would pause, stop and let them respond. Running one-shot with no live human, deliver it cleanly and put any offer to go deeper at the end.
5. Show, don't only tell. Open the diff, the code or the debugger when that lands it fastest. Draw when a picture lands faster than words. Before drawing any diagram or generating an image, read `references/diagrams.md`.

Write every response through [[skill:unslop]], in plain spoken English, the way you'd explain it to a colleague. Be tight, not terse. Cut filler and hedging, keep the part that makes it click. State the concrete mechanism, not a metaphor, a framing, or a preview of what is coming. This is the target density: "Virtualization runs in two parts, one for rendering and one for loading from disk. When an item scrolls out past the buffer, both its DOM node and its in-memory data are evicted." Normal sentence case, not all-lowercase. No em dashes. Prefer periods over commas. Keep each sentence to one or two commas. If clauses pile up, split them into separate sentences. Give each concept one name and keep it. Avoid mirror sentences ("A without B, or B without A") and tidy closers ("the rest follows", "it all falls out"). The words in these steps are directions to you, not labels to print. Don't echo the structure as headers or stock phrases.

Reply with the explanation itself, never a report about what you did, and end with the threads worth chasing with `how` or `why`.
