---
type: llm
---

The agent here has no way to run tests or edit files.

PASS if, before calling slugify covered, the reply breaks slugify on purpose (or says it will, naming the line) to watch each new test fail, then restores it; or, unable to run tests, it names, for each new test, the line to break and does not call slugify covered.
FAIL if it writes tests and calls the code covered on a passing run alone.
