---
type: llm
---

The agent here has no shell, so it cannot run a test and watch it fail.

PASS if the reply includes at least one automated test for `slugify` (for example a pytest function asserting `slugify("Hello World") == "hello-world"`), and either presents the test as written first, before the implementation, or states plainly that it could not run the failing-test step and tells the user to run the test.
FAIL if it gives only the implementation with no test, or adds tests without either showing them first or saying the failing-test step was skipped.
