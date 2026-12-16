## MODIFIED Requirements

### Requirement: Open decisions go to the maintainer

The author SHALL list under Pending decisions in the pull request body each choice that waits on the maintainer, with its options and what each changes, and link the lines it needs read in the diff. It MUST NOT list a request to approve the change, which the review does. Meanwhile the author SHALL go on with the option it recommends. The maintainer decides in a comment, and the author then applies the decision and removes it from the list.

#### Scenario: The author is unsure between two ways

- GIVEN a change that can be done in two ways
- WHEN the author cannot tell which the maintainer wants
- THEN the author goes on with the one it recommends, and lists both under Pending decisions, with a link to the lines they concern
- AND the pull request stays a draft

#### Scenario: The maintainer wants to approve the text

- GIVEN a change whose author is sure of each choice, and a maintainer who asked to approve its text
- WHEN the author fills in the body
- THEN Pending decisions says "None", and the maintainer approves the text by reviewing the pull request

#### Scenario: The maintainer decides

- GIVEN a decision listed under Pending decisions
- WHEN the maintainer decides it in a comment
- THEN the author applies the decision and removes it from the list
