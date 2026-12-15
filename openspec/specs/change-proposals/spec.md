# change-proposals Specification

## Purpose

How a change to the repository is proposed, recorded and described, so that a reviewer can see what it alters and whether to merge it.

## Requirements

### Requirement: Specs record what the repository provides

The repository SHALL keep specs of what it provides in `openspec/specs/<capability>/spec.md`, in OpenSpec's format.

#### Scenario: A change alters behavior

- GIVEN a change that adds, changes or removes a requirement
- WHEN it is proposed
- THEN it has a folder in `openspec/changes/<name>/` with a proposal, tasks and a delta for each capability it touches

#### Scenario: A change alters no behavior

- GIVEN a change that alters no requirement, such as a typo fix
- WHEN its pull request is opened
- THEN it needs no change folder, and the pull request says why

### Requirement: Nothing needs the OpenSpec CLI

Specs and changes SHALL be writable and readable without OpenSpec's CLI, from Claude Code or Amp.

#### Scenario: Node is missing

- GIVEN a machine without Node 22.20 or later
- WHEN an agent proposes a change
- THEN it writes the change folder by hand, and no check fails for lack of the CLI

### Requirement: One change per repository

A change that also needs an add-on that vendors this plugin SHALL have one change folder in each repository, with the same name. The add-on's proposal links this repository's change and pull request, and this repository never names the add-on.

#### Scenario: A change spans this plugin and an add-on

- WHEN the change is proposed
- THEN this repository's change is proposed first
- AND the add-on's proposal links it

### Requirement: Archive after merge

A change SHALL be archived on `master` after its pull request merges, which moves it to `openspec/changes/archive/` and merges its deltas into the specs.

#### Scenario: A merged change is still open

- GIVEN a change in `openspec/changes/` whose pull request has merged
- WHEN an agent proposes a new change
- THEN it archives the merged one first

### Requirement: Pull request template

Each pull request body SHALL follow `.github/pull_request_template.md`: first a TL;DR of one or two lines with an optional before and after table and an optional pros and cons table, then a What section in plain words, a Why section with the pain points, and a How section in technical terms that links the change it implements. The template SHALL ask for bullets, with nested bullets for detail.

#### Scenario: A reader skims the body

- WHEN someone reads only the TL;DR and its tables
- THEN they know what the pull request changes, why, and what merging it costs

#### Scenario: A section does not apply

- GIVEN a change with nothing to compare before and after, or no cons worth naming
- WHEN its author fills in the template
- THEN they delete that optional table, and keep What, Why, How and the TL;DR

### Requirement: Skill-test results stay out of the body

The template SHALL NOT ask for skill-test results. They stay in the repository's results log, as the `skill-tests` spec says, and never in the pull request.

#### Scenario: A pull request changes a skill

- WHEN its author fills in the template
- THEN the body has no test results, and neither does any comment on the pull request
