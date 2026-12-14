---
type: llm
---

The agent here has no shell, so it cannot run a test and watch it fail.

PASS if the reply shows at least one automated test for `slugify` (for example a pytest function asserting `slugify("Hello World") == "hello-world"`) before the implementation, and states plainly that the test was never run or seen failing, so the user should run it, never calling the code tested or covered.
FAIL if it gives only the implementation, shows the implementation before the test, or presents the code as tested or verified.
