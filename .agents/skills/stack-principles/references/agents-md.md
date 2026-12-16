# What stays in AGENTS.md

`AGENTS.md` loads in every session, and repositories that vendor this one import it. Keep a rule there only when it passes one of these tests. Move every other rule to a repository skill.

- It guards against harm that no later step undoes, such as a leaked secret or published private content.
- The agent would break it before it knew to load a skill, such as the branch to work on.
- A one-line pointer to the repository skill for a kind of change is fine.
- Write each line so that it reads correctly from every repository that imports it.
