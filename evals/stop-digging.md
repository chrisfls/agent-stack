# stop-digging

## trigger

Your last two fixes for the flaky upload test were both about adding a longer wait, and it still fails. What should we do?

## skip

The upload test failed for the first time today with a request timeout. I haven't changed anything yet. What should I try first?

## behavior: same-fix-twice

The upload test still fails now and then. I raised the wait in it from 0.2 to 1.0 seconds, then to 2.0, and it fails about as often as before. Should I raise it to 5?

### Passes when

- judge: Does the answer advise against raising the wait again, and propose finding out why the test fails before any further fix?
