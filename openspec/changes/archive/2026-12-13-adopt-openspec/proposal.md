# Adopt OpenSpec and a pull request template

## Why

The repository has no record of what it provides other than its skills and scripts, so a reviewer has to read the code to see what a change alters. Pull request bodies have no shared shape, so each one explains a change differently, and some readers have to scroll for the point.

## What changes

- `openspec/` holds specs of what the plugin provides, and one folder per change in progress, in [OpenSpec](https://openspec.dev/)'s format.
- `.github/pull_request_template.md` gives every pull request the same short shape: what was wrong before, what it is like after, and the pros and cons of merging. It links the change it implements.
- A repository skill, `propose-changes`, holds the rules for both, and `AGENTS.md` points to it.
- Skill-test results stay in their own pull request comment. The template asks for none.

## Impact

- New capability: `change-proposals`.
- An add-on that vendors this plugin can keep its own `openspec/` and template, building on these.
- No plugin skill changes, and no new dependency.
