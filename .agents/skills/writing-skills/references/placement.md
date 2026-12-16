# Where skills live

Every skill lives in `skills/<name>/`, so its path follows from its name. Every harness registers that folder by itself, and the session context can give one path for every hidden skill.

- A skill can still have a parent, the skill it is part of, which groups it in the `README.md` catalog. A hidden skill that is not a command and joins an index skill has that index skill for its parent, without declaring it. Any other skill declares one with `owner: <skill>` under `metadata:`.
  - A vendored skill, which cannot carry it, gets a row in `vendor/owners.tsv`: the skill, a tab, its parent.
- A parent names each skill it groups, as `[[skill:<name>]]` or `<plugin>:<name>`, in its `SKILL.md` or `references/`, because it runs that skill or routes to it. An index skill does so through its generated list.
- Never list skill folders under `"skills"` in `.claude-plugin/plugin.json` or `.antigravity-plugin/plugin.json`.
- Count each `../` of a relative path from the file that holds it.
- When renaming a skill, replace every mention of its old name in every repository you maintain, skill text, templates, scripts and `AGENTS.md` included, and rerun `scripts/skill-index.sh <plugin root>`. The checks catch only broken paths, not prose that names the old skill.
- A plugin with a `README.md` lists every skill in its catalog, as a table row whose first cell links to the skill's `SKILL.md`, in its parent's section. Add, fix or remove the row with the skill.
- Run `scripts/check-sync.sh`. Through `scripts/check-placement.sh` and `scripts/check-readme.sh`, it fails when a skill is not in `skills/<name>/`, a parent is missing or does not name it, a manifest lists skill folders, a relative path does not resolve, or the catalog and the skills disagree.
