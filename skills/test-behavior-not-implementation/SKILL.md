---
name: test-behavior-not-implementation
description: Use when writing, changing or keeping a test.
disable-model-invocation: true
metadata:
  index: engineering-rules-of-thumb
---

# Test behavior, not implementation

A test checks what the code's users can observe through its interface: return values, errors, state they can read back, and effects on outside systems. Private helpers, call order and intermediate data are implementation.

- Keep a test only when it passes two imagined edits. Rewrite or delete the rest.
  - Break the behavior, such as a wrong value or a skipped effect: the test must fail.
  - Change only the internals: the test must still pass.
- A test that passes with the behavior broken proves nothing.
  - Usual causes: a loose assertion, an expected value computed by the code under test, an assertion on data the test built itself.
- Drive the code through its public interface with a concrete input, and take the expected value from the requirement.
- Assert what an outside service receives, not which internal helpers were called.
- Pair each test that something never happens with a case where it does happen.
- Assert the error type that callers branch on, not its message.
