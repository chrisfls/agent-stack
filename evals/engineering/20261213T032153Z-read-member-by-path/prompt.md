---
max_turns: 6
allowed_tools: [Read, Glob, Grep, Skill]
disallowed_tools: [Bash]
---
I renamed the `timeout` argument of fetch_page() in lib/http.py to `timeout_s`. Before I merge it, what else could this break?
