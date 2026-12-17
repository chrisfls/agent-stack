---
name: ai-writing-patterns
description: Use when correcting or reviewing AI writing patterns in prose.
disable-model-invocation: true
user-invocable: false
disable-slash-command: true
metadata:
  owner: hard-unslop
  size-exception: sha256:bc22a37cc018
---

# AI writing patterns

Each pattern is a default choice that does the job of a missing fact, reason or detail.

The goal is text that is clear and no longer than it needs to be. Getting past an AI detector is not a goal.

## Rules

- A pattern is a defect only when it repeats, outweighs what it says, or replaces substance, unless its file says otherwise.
- Patterns show how text reads, not who wrote it. Never use them to judge authorship.
- Spot patterns from the list under Patterns below. Before correcting or reporting one, read its file for its signs, fix and exceptions. Pattern N is in `references/patterns/NN-*.md`, where NN is N with a leading zero when N has one digit.
  - Read only the files of the patterns you found.
- When two patterns seem to fit, read `references/look-alikes.md`.
- Every sentence must add something the reader does not have yet. Cut the ones that do not.
- Change only what has a defect. A review can end with no change.
  - Polishing everything makes text flat and even, which is a pattern too.
- Prefer the smallest edit.
- When a fix leaves a sentence awkward, rewrite its paragraph around the main point instead of patching phrase by phrase.
- When paragraphs pad or repeat, shorten, merge or split them.
- Keep every fact, name, number, quote, qualification and hedge strength. Add nothing the source does not give.
- When a sentence needs a detail you do not have, write a simpler sentence instead of a vague one.
- Keep the writer's voice. A sample of their writing overrides these patterns.
- Report patterns in quotations, code and other people's text, but leave that text as it is.
- Replace a stock construction with a plain statement, not with another stock construction.
- A fix must read like plain writing and leave the text clearer and no longer. These break the rule:
  - Choppy fragments, forced casualness, and invented opinions or asides.
  - Rare words picked only to avoid a listed one.
  - Sentences twisted to avoid a dash, a triad or a contrast.
- Weak patterns, marked (w), are defects only next to other patterns.
- The patterns that most often survive a rewrite are 1, 2, 7, 11 and 35.

## Patterns

Numbers are stable ids. A removed pattern leaves a gap.

Staging instead of stating, where a sentence signals importance and adds no fact:

1. Not X but Y: a contrast with a claim nobody made.
2. Closers and dramatic fragments that add no fact
3. Sayings that dress an ordinary point as a deep truth
4. Teasers and run-ups before the point
5. Arguing with an objection, option or crowd that appears nowhere else
6. Telling the reader what to feel, or praising the text's own candor

Rhythm and wording, where habit shapes the sentence instead of its content:

7. Forced triads, and lists sized to a round number
8. Intensifiers and synonyms that repeat one judgment
9. Runs of sentences with the same opening
10. Even rhythm: equal sentences and paragraphs that add nothing new.
11. Dashes as the connector for everything
12. Stacked hedges (w)
13. Synonym cycling: a new word for the same thing in each sentence.
14. Hyphens everywhere, and stacks of compound modifiers (w)
15. Missing actors, objects and conditions: no actor, an "it" or "each one" that could point at several things, or a condition in a trailing purpose, such as "for the user to try it".
16. Stock transitions and filler phrases

Inflation and borrowed authority, where the fact underneath is usually right and only the dressing goes:

17. Overused AI vocabulary: "delve", "tapestry", "pivotal" and similar words.
18. Inflated significance, legacy or novelty
19. Vague connections that hide the relation
20. Trailing -ing phrases that claim a deeper meaning
21. Sales language and slogans
22. Unnamed or decorative authorities
23. Avoiding "is", "are" and "has"
24. Moral adjectives on things that have no morals

Certainty the evidence does not set, where confidence must come from the evidence, not from habit:

25. Flattery, and accepting the reader's premise untested
26. A verdict the shown evidence does not support
27. A strong claim, then a hedge that cancels it
28. A retreat to the middle after a clear conclusion

Persona instead of content:

29. Injected jokes, nicknames and fake casual voice
30. Creature metaphors for bugs
31. Stock atmosphere in fiction
32. Drift to a familiar narrative: leaving the subject for a stock political or moral story.
33. Social post kit: hashtag rows and generic recommendations.

Formatting and layout that do not fit the text:

34. Structure larger than the content
35. Decorative bold and bold-label lists
36. Decorative headings: Title Case, emoji, and horizontal rules between sections.
37. A first sentence that repeats the heading
38. Curly quotes in plain text (w)
39. A short reply sent as one block

Leftovers from the chat and the draft:

40. Chatbot greetings, praise, offers and sign-offs
41. Narrating the process instead of giving the result
42. Knowledge-limit disclaimers, and guesses posing as facts
43. Describing the previous version instead of the current one
44. Unfilled placeholders and chat tool tokens
