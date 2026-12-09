---
name: hardcore-unslop
description: Use when the user calls it to run unslop and also correct every AI writing pattern in a text.
disable-model-invocation: true
---

# Hardcore unslop

1. Read `chrisfls-agent-stack:unslop` and `chrisfls-agent-stack:ai-writing-patterns`. When they disagree, follow `unslop`.
2. Read the whole text once. Note its reader, its purpose and its voice.
3. Mark each break of an `unslop` rule.
4. Mark each pattern from the `ai-writing-patterns` list, in paragraphs as well as sentences. Mark a weak pattern only when other patterns are near it.
5. Read the linked file of each pattern you marked, and drop each mark whose "Keep" case applies.
6. Correct each remaining mark with the smallest edit that removes its defect.
7. Compare the result with the original. Restore any fact, name, number, quote, qualification or hedge strength that changed.
8. Read the result aloud. Undo each fix that breaks the "plain writing" rule of `ai-writing-patterns`.
9. Make one more pass at most, then return the corrected text.
   - Edit a file in place. In chat, give only the text.
