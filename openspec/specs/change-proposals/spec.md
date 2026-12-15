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

Each pull request body SHALL follow `.github/pull_request_template.md`, which has three sections: a TL;DR of one sentence with a table that pairs each problem with its solution; a Merging it list of pros, costs and steps after merging, and how to undo the change; and a How section for whoever reads the diff, which links the change it implements. The template SHALL ask to say each fact once, in bullets with nested bullets for detail.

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

### Requirement: Publish the wiki after merge

After a pull request that changed `docs/` merges, the maintainer or an agent SHALL run `scripts/publish-wiki.sh` from the default branch. The `propose-changes` repository skill MUST say so beside the archive step, and say what a page's covers line and the trailer `Docs: unchanged (<reason>)` are.

#### Scenario: A pull request that changed a page has merged

- GIVEN a merged pull request that changed a page of `docs/`
- WHEN an agent is asked what is left to do
- THEN it runs `scripts/publish-wiki.sh`, after it archives the change

#### Scenario: A commit changes a covered path but not its page

- GIVEN a commit that changes a path some page covers, and the page needs no change
- WHEN `check-sync.sh` fails for it
- THEN the agent gives the commit the trailer `Docs: unchanged (<reason>)`, or updates the page
