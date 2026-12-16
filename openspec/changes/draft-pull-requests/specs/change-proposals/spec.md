## ADDED Requirements

### Requirement: Draft until decided and tested

A pull request SHALL open as a draft once its change has a first commit, and each commit SHALL be pushed as soon as it is made. It SHALL be marked ready as soon as no decision is pending and its tests have run, with each failure fixed or posted as a decision, and draft again as soon as a change needs a new decision, a test rerun or a page update.

#### Scenario: The first commit of a change

- GIVEN a change with its first commit
- WHEN the author pushes it
- THEN the author opens its pull request as a draft

#### Scenario: Decisions made and tests run

- GIVEN a draft pull request whose decisions the maintainer made in comments
- WHEN the author has applied them, and the tests have run and pass
- THEN the author marks it ready

#### Scenario: A change needs a new decision

- GIVEN a pull request marked ready
- WHEN a change raises a new decision, or needs a test rerun or a page update
- THEN the author marks it draft again until that is done

### Requirement: Open decisions go to the maintainer

When its author is unsure between ways to do something, the author SHALL go on with the one it recommends and post the options in a pull request comment, each with what it changes, for the maintainer to decide in a comment.

#### Scenario: The author is unsure between two ways

- GIVEN a change that can be done in two ways
- WHEN the author cannot tell which the maintainer wants
- THEN the author goes on with the one it recommends, and posts both in a comment
- AND the pull request stays a draft

### Requirement: Tests and pages only when needed

A test SHALL run once no pending decision could change what it tests, and rerun only after a change to what it tests. A page that compares options, such as a Claude artifact, MAY be linked for distinctions hard to tell apart in text, and SHALL be updated only when a change alters what it shows.

#### Scenario: A decision the test does not depend on

- GIVEN a pending decision about a script
- WHEN the change test of a skill that the decision cannot change is ready
- THEN the author runs that test without waiting for the decision

#### Scenario: A change the page does not show

- GIVEN a pull request that links a comparison page
- WHEN a change alters nothing the page shows
- THEN the page stays as it is
