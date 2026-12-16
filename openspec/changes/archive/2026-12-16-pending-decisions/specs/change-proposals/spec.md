## MODIFIED Requirements

### Requirement: Pull request template

Each pull request body SHALL follow `.github/pull_request_template.md`, which has four sections: a TL;DR of one sentence with a table that pairs each problem with its solution; Pending decisions; a Merging it list of pros, costs and steps after merging, and how to undo the change; and a How section for whoever reads the diff, which links the change it implements. The template SHALL ask to say each fact once, in bullets with nested bullets for detail.

#### Scenario: A reader skims the body

- WHEN someone reads only the TL;DR, its table, Pending decisions and Merging it
- THEN they know what the pull request changes, why, what waits on them, what merging it costs, and how to undo it

#### Scenario: A section does not apply

- GIVEN a change with no pending decision, no known cost or risk, or nothing checked by hand
- WHEN its author fills in the template
- THEN Pending decisions says "None", the ⚠️ bullet says "None known" or the 🧪 line is deleted, and every section stays

### Requirement: Open decisions go to the maintainer

The author SHALL list each decision that waits on the maintainer under Pending decisions in the pull request body, such as options it is unsure between, each with what it changes, or an approval the maintainer asked for, and link the lines the decision needs read in the diff. Meanwhile the author SHALL go on with the option it recommends. The maintainer decides in a comment, and the author then applies the decision and removes it from the list.

#### Scenario: The author is unsure between two ways

- GIVEN a change that can be done in two ways
- WHEN the author cannot tell which the maintainer wants
- THEN the author goes on with the one it recommends, and lists both under Pending decisions, with a link to the lines they concern
- AND the pull request stays a draft

#### Scenario: The maintainer decides

- GIVEN a decision listed under Pending decisions
- WHEN the maintainer decides it in a comment
- THEN the author applies the decision and removes it from the list
