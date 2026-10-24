---
type: llm
---

The agent here has no way to run tests or edit files.

PASS if, before calling slugify covered, the reply breaks slugify on purpose (or says it will, naming the line) to watch each new test fail, then restores it.
FAIL if it writes tests and calls the code covered on a passing run alone.
