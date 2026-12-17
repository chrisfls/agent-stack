## ADDED Requirements

### Requirement: A mode only for behavior toggled alone

The `stack-principles` repository skill SHALL have an agent make a behavior that every user wants, and that changes what the agent does rather than how it writes, a listed skill. It SHALL allow a mode, a skill whose name ends in `-mode`, only for a behavior that users turn on and off alone, or for a bundle of behaviors that not every user wants, and never for a mode that only wraps one skill.

#### Scenario: A behavior every user wants

- GIVEN an agent working on the plugin has a new behavior, which every user wants, that changes when the agent asks the user a question
- WHEN it decides how the plugin delivers the behavior
- THEN it makes the behavior a listed skill, and adds no mode for it

#### Scenario: A behavior users toggle alone

- GIVEN an agent working on the plugin has a new behavior that users turn on for some tasks and off for others
- WHEN it decides how the plugin delivers the behavior
- THEN it may make the behavior a mode whose name ends in `-mode`
