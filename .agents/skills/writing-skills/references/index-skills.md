# Index skills

An index skill is a listed skill that routes the agent to hidden skills. `scripts/skill-index.sh <plugin root>` writes it, as `skills/<name>/SKILL.md`, from its template, `templates/<name>/SKILL.md`.

- Edit the template, never the generated file. Rerun the script after adding, removing, renaming or describing a skill that joins it. `scripts/check-sync.sh` reports an index skill that is out of date.
- In the template, `{{index}}` becomes one line per skill that joins, with its name, as `[[skill:<name>]]` when it is hidden, and its description. `{{triggers}}` in its `description` becomes all their triggers, so that the listed description covers them.
- The template tells the agent to read `../<name>/SKILL.md` from the index skill's folder, never just to read the skill. Given only a name, small models call the Skill tool, which refuses a hidden skill, and then often stop without reading the file.
- A skill joins with `index: <index skill>` under `metadata:`. A vendored skill, which cannot carry it, joins with a row in `vendor/index.tsv`.
- An index skill's `description` may be at most 1024 characters, the Agent Skills limit, because harnesses cut or refuse a longer one. `skill-index.sh` fails past it. Give a skill that joins with a long description a short trigger for the index, with `index-trigger: when <situation>` under `metadata:`, or in a fourth column of `vendor/index.tsv`, because the listed description loads in every session. Its own description keeps the full trigger.
  - A short trigger keeps every situation its description names, such as both measuring and reporting performance, and the words that set its skill apart from the other skills, listed or in the index: "when shipping a ticket or a change", not "when shipping", which also fits shipping one branch.
- A command joins an index skill only when the agent must find it without the user typing its name.
  - A situation, such as two failed attempts for `stop-digging`.
  - A request in plain words, such as a why-question for `why`.
  - A command the user only ever starts by name, such as a mode, stays out, because the index's description loads in every session.
- `engineering` is this plugin's index skill. Engineering skills, such as `no-gold-plating`, join it.
