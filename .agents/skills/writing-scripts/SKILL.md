---
name: writing-scripts
description: Use when writing or changing a script, command-line tool or plugin code in this repository, or when choosing a language for one.
---

# Writing scripts

## Languages

- Write scripts and command-line tools in Bash.
- Use Python only when a Bash version would be impossible to maintain or too slow. Say which one in the commit message.
- Use TypeScript only for harness plugin code whose API requires it, such as the Amp plugins in `amp/` and `.amp/plugins/`. Keep that code to calls into `scripts/`. Never write a script or command-line tool in TypeScript or JavaScript.
- `package.json` and `tsconfig.json` exist only to type-check the plugin code. Run `npm install` once, then `npm run typecheck` after changing a `.ts` file. Nothing in `package.json` runs at runtime, so never add runtime dependencies or scripts to it.
- A script documents every environment variable it reads.

## Tests

- Do not write unit tests for scripts. Test a script by running it for real in a sandbox: a temporary `HOME`, temporary folders, and local bare Git repositories in place of remote ones, so that nothing outside the sandbox changes.
- Never write tests that run a language model. A test, and any script it runs, must not start `claude`, `amp` or any other agent, or call a model API. Run checks that need a model as `harness-parity` says. `scripts/skill-test.sh` is the one script that starts `claude`, through `claude plugin eval`, as `skill-tests` says.
- For how to write a test, load `chrisfls-stack:test-behavior`.
