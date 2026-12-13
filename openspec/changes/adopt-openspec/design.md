# Design

## The CLI is optional

Specs and changes are Markdown that an agent writes by hand, in Claude Code or Amp. OpenSpec's CLI needs Node 22.20 or later, and the scripts here must run without `npm install`, so nothing depends on it. When Node is there, `npx -y @fission-ai/openspec@2.3.0` validates and archives without adding a dependency. The version is pinned so that a new release cannot change the format.

`openspec init` and `openspec update` are never run. With any tool selected they write about 100 KB of skills and commands into the user's agent folders, past this repository's skill size limit, and they would duplicate the one repository skill that holds the rules.

## One change per repository

An add-on that vendors this plugin keeps its own `openspec/`. A change that spans both gets one change folder in each, with the same name. Archiving merges a change's deltas into the specs of its own repository, so a single shared change would put one repository's deltas in the other's specs. It would also make this plugin name its add-ons. The add-on's proposal links this repository's change and pull request, and this repository never links the add-on's. OpenSpec's stores, a shared planning repository, are left out for the same reason.

## Archive after merge

A change is archived on `master` after its pull request merges, in a commit of its own, as OpenSpec suggests. The pull request then shows the change as proposed, and the specs on `master` only ever describe merged work. Before proposing a new change, an agent archives any change whose pull request has merged, so that none are left behind.

## A small starting set

The seed specs cover three capabilities: how skills are delivered, how they are tested, and what an add-on gets. Other behavior gets a spec when a change touches it.
