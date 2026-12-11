# Sources of correct

The reasoning and sources behind `skills/correct`. No skill names this file, so agents do not load it.

- pstack's `correct` skill, in the `cursor/plugins` repository, `pstack/skills/correct/SKILL.md` at commit b5e70a6cd5086d029e369b7c46c1852b396912a5. It finds the mistakes agents repeat in a repository and fixes each at the highest level: architecture, types, a lint whose error names the fix, a test, then docs.
  - `skills/correct/LICENSE` keeps pstack's MIT license, and the skill names its source in a comment.
- Types and lints become scripts, hooks and permissions, because the stack is Markdown and Bash.
- Its test level becomes the past mistake a new check must fail on, because the stack tests scripts in sandboxes and has no unit or model tests.
- Its rule table and its exceptions with an expiry are left out. Skills ban tables, and the stack's checks have no per-line exceptions.
- The skill opens an issue instead of changing the stack, because most users of a plugin cannot commit to it. A maintainer who can may override that step in their own add-on.
