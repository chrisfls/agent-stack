# Why no gold plating

## Build what is needed now

Each feature, option or layer costs effort to build, delays what is needed, and has to be carried and repaired afterwards. Many carefully chosen features turn out not to help at all.

- [Gold plating](https://en.wikipedia.org/wiki/Gold_plating_(project_management)): work past the requirement that nobody asked for.
- [You aren't gonna need it](https://en.wikipedia.org/wiki/You_aren%27t_gonna_need_it), and Martin Fowler's [Yagni](https://martinfowler.com/bliki/Yagni.html) on the costs of building, delay, carry and repair. YAGNI does not excuse poor code: it works only alongside tests and refactoring.
- [Scope creep](https://en.wikipedia.org/wiki/Scope_creep) and [second-system effect](https://en.wikipedia.org/wiki/Second-system_effect): additions that pile up once the first version works.

## Fallbacks hide failures

A default, retry or legacy path where none is required turns a visible failure into a silent wrong result.

- [Fail-fast](https://en.wikipedia.org/wiki/Fail-fast_system), and RFC 9413 on how tolerating bad input entrenches it.

## Duplication and the wrong abstraction

Duplication is cheaper than the wrong abstraction. A helper extracted after two uses tends to grow flags and conditionals as later callers differ.

- Sandi Metz, [The Wrong Abstraction](https://sandimetz.com/blog/2016/1/20/the-wrong-abstraction).
- [Rule of three](https://en.wikipedia.org/wiki/Rule_of_three_(computer_programming)).

## Fences in the code

Code that looks pointless often records a bug fix or a constraint. Checking its history is cheap, and a removal that reintroduces the bug is not.

- [Chesterton's fence](https://en.wikipedia.org/wiki/G._K._Chesterton#Chesterton's_fence).
- [Hyrum's law](https://www.hyrumslaw.com/): with enough users, every observable behavior of production code has someone depending on it.
