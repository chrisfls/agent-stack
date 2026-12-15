## MODIFIED Requirements

### Requirement: Pull request template

Each pull request body SHALL follow `.github/pull_request_template.md`, which has three sections: a TL;DR of one sentence with a table that pairs each pain point, before, with what the change does about it, after; a Merging it list of pros, costs and steps after merging, and how to undo the change; and a How section for whoever reads the diff, which links the change it implements. The template SHALL ask to say each fact once, in bullets with nested bullets for detail.

#### Scenario: A reader skims the body

- WHEN someone reads only the TL;DR, its table and Merging it
- THEN they know what the pull request changes, why, what merging it costs, and how to undo it

#### Scenario: A section does not apply

- GIVEN a change with no known cost or risk, or nothing checked by hand
- WHEN its author fills in the template
- THEN the ⚠️ bullet says "None known" or the 🧪 line is deleted, and every section stays

### Requirement: Skill-test results stay out of the body

The template SHALL NOT ask for skill-test results. They stay in the repository's results log, as the `skill-tests` spec says, and never in the pull request body. The template's optional 🧪 line SHALL hold only checks done by hand.

#### Scenario: A pull request changes a skill

- WHEN its author fills in the template
- THEN the body has no test results, and the 🧪 line, if kept, names only what was checked by hand
