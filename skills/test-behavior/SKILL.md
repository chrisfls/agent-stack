---
name: test-behavior
description: Use when writing, changing or keeping a test.
disable-model-invocation: true
user-invocable: false
metadata:
  index: engineering-rules-of-thumb
---

<!-- Adapted from pstack's principle-test-behavior-not-implementation skill, by poteto, MIT licensed: see LICENSE and research/test-behavior.md. -->

# Test behavior

A test checks what the users of the layer under test can observe, through that layer's public interface. Who the users are depends on the test:

- Unit test: the callers of a module's API, its exported functions and types.
- Integration or end-to-end test: a person using the app's UI, or a client of its HTTP API or command line.
- Any other test: whoever uses the layer it covers, such as a job's caller or a library's consumers.

They observe return values, errors, what the UI shows, state they can read back, and effects on outside systems. Private helpers, call order and intermediate data are implementation.

- Keep a test only when it passes two imagined edits. Rewrite or delete the rest.
  - Break the behavior, such as a wrong value or a skipped effect: the test must fail.
  - Change only the internals: the test must still pass.
- A test that passes with the behavior broken proves nothing.
  - Usual causes: a loose assertion, an expected value computed by the code under test, an assertion on data the test built itself.
- Drive the code through that interface with a concrete input, and take the expected value from the requirement.
- Assert what an outside service receives, not which internal helpers were called.
- Pair each test that something never happens with a case where it does happen.
- Assert the error type that callers branch on, not its message.
