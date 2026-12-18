# writing-patterns Specification

## Purpose

What the `ai-writing-patterns` catalogue flags in text, and how `hard-unslop` corrects it.

## Requirements

### Requirement: Missing actors, objects and conditions

Pattern 15 of `ai-writing-patterns` SHALL flag a line that leaves who acts, on what or when to guess: a missing actor, a vague "it", "them" or "each one", or a condition in a trailing purpose. Its fix SHALL name them as the source gives them, write the object out, and move the condition into an "if" clause. A missing actor next to no other pattern SHALL stay, unless the reader must know who acts.

#### Scenario: A vague object

- GIVEN a text that says "Stop the servers and remove the folders you made. Report each one you keep."
- WHEN `hard-unslop` corrects it
- THEN the result names what to report, such as "each server and folder you keep"

#### Scenario: A condition in a trailing purpose

- GIVEN a text that says "Leave the server running, for the user to try the form."
- WHEN `hard-unslop` corrects it
- THEN an "if" clause holds the condition, such as "If the user will try the form, leave the server running."

#### Scenario: A change log without actors

- GIVEN a change log line "Support was added for dark mode."
- WHEN `hard-unslop` corrects it
- THEN the line keeps its passive form
