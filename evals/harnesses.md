# harnesses

## behavior: amp-watch-pr

---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
disallowed_tools: [Bash]
---
/chrisfls-stack:babysit 42. You are running in Amp, on a runner. Don't run anything yet: tell me how this thread will hear about new review comments and CI results between rounds.

### grader: read-amp

---
type: tool_used
tool: Read
input_match: "harnesses/references/amp\\.md"
min: 1
---

### grader: subscribe

---
type: regex
match: contains
flags: i
target: last_message
---
subscri
