# Research for no-gold-plating

The reasoning behind the rules of `skills/engineering-rules-of-thumb/no-gold-plating`, and where its ideas come from. No skill names this file, so agents do not load it.

## Reasoning

### Build what is needed now

Each feature, option or layer costs effort to build, delays what is needed, and has to be carried and repaired afterwards. Many carefully chosen features turn out not to help at all.

- Gold plating: work past the requirement that nobody asked for.
- You aren't gonna need it: the costs of building, delay, carry and repair. It does not excuse poor code, because it works only alongside tests and refactoring.
- Scope creep and the second-system effect: additions that pile up once the first version works.

### Fallbacks hide failures

A default, retry or legacy path where none is required turns a visible failure into a silent wrong result.

- Fail fast: tolerating bad input entrenches it, because others start to depend on it.

### Duplication and the wrong abstraction

Duplication is cheaper than the wrong abstraction. A helper extracted after two uses tends to grow flags and conditionals as later callers differ.

- The rule of three: extract at the third repetition.

### Fences in the code

Code that looks pointless often records a bug fix or a constraint. Checking its history is cheap, and a removal that reintroduces the bug is not.

- Chesterton's fence: find out why a fence stands before you remove it.
- Hyrum's law: with enough users, every observable behavior of production code has someone depending on it.

## Sources

- Martin Fowler, "Yagni": https://martinfowler.com/bliki/Yagni.html
- Fred Brooks, *The Mythical Man-Month*: the second-system effect.
- RFC 9413, on how tolerating bad input entrenches it: https://www.rfc-editor.org/rfc/rfc9413
- Sandi Metz, "The Wrong Abstraction" (2016): https://sandimetz.com/blog/2016/1/20/the-wrong-abstraction
- Hyrum's law: https://www.hyrumslaw.com/
