## Purpose

How the `stack-principles` repository skill decides what to add to the agent stack, and where it goes.

## ADDED Requirements

### Requirement: A CLI before an MCP server

The `stack-principles` skill SHALL say to prefer a CLI with a good `--help`, or a script that a skill names, to an MCP server when giving agents an outside tool, and SHALL give as the reason that an MCP server's tools load in every session.

#### Scenario: A service offers both

- GIVEN an issue tracker that offers an MCP server and a command-line tool
- WHEN the user asks which one the stack should set agents up with
- THEN the agent recommends the command-line tool, because the MCP server's tools would load in every session, used or not
