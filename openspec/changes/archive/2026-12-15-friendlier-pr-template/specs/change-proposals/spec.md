# change-proposals Specification

## MODIFIED Requirements

### Requirement: Pull request template

Each pull request body SHALL follow `.github/pull_request_template.md`: first a TL;DR of one or two lines with an optional before and after table and an optional pros and cons table, then a What section in plain words, a Why section with the pain points, and a How section in technical terms that links the change it implements. The template SHALL ask for bullets, with nested bullets for detail.

#### Scenario: A reader skims the body

- WHEN someone reads only the TL;DR and its tables
- THEN they know what the pull request changes, why, and what merging it costs

#### Scenario: A section does not apply

- GIVEN a change with nothing to compare before and after, or no cons worth naming
- WHEN its author fills in the template
- THEN they delete that optional table, and keep What, Why, How and the TL;DR
