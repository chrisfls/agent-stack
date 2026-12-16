# 44. Placeholders and tool tokens

- Signs:
  - "[Your Name]", "2025-XX-XX", "<!-- add citation -->".
  - Chat citation tokens: `contentReference[oaicite:0]`.
  - Tracking parameters a chat tool adds: `utm_source=chatgpt.com`.
- Fix:
  - Fill the placeholder when the source has its value. Otherwise delete its sentence.
  - Delete tokens.
  - Strip only the tracking parameter, and keep the rest of the URL.
- Keep: docs or templates that show placeholder syntax.
