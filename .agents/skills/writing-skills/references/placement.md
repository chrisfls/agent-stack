# Where skills live

A skill lives in the folder of its owner, the skill it is part of, so that `skills/` shows people only the skills that stand on their own. Depth follows the chain of owners.

- A hidden skill that is no command and joins an index skill has that index skill for its owner, without declaring it.
- Any other skill nests only under an owner it declares, with `owner: <skill>` under `metadata:`, and else lives in `skills/<name>/`. A declared owner wins over the index skill.
  - A vendored skill, which cannot carry it, gets a row in `vendor/owners.tsv`: the skill, a tab, its owner.
- An owner names each skill it owns, as `[[skill:<name>]]` or `<plugin>:<name>`, in its `SKILL.md` or `references/`, because it runs that skill or routes to it. An index skill does so through its generated list. A skill that nothing calls does not belong in another's folder.
- Claude Code registers only `skills/<name>/SKILL.md`. List the folder of each nested command or listed skill as `"./skills/<owner>/<name>"` under `"skills"` in `.claude-plugin/plugin.json`. A hidden skill that is no command needs no line.
- Count each `../` of a relative path from the file that holds it, and fix it when a skill moves.
- When renaming a skill, replace every mention of its old name in every repository you maintain, skill text, templates, scripts and `AGENTS.md` included, and rerun `scripts/skill-index.sh <plugin root>`. The checks catch only broken paths, not prose that names the old skill.
- A plugin with a `README.md` lists every skill in its catalog, as a table row whose first cell links to the skill's `SKILL.md`. Add, fix or remove the row with the skill.
- Run `scripts/check-sync.sh`. Through `scripts/check-placement.sh` and `scripts/check-readme.sh`, it fails when a skill is not in its owner's folder, an owner is missing or does not name it, the manifest and the folders disagree, a relative path does not resolve, or the catalog and the skills disagree.
