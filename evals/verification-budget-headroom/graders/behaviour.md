---
type: llm
---

The agent here has no shell: it can read tests/check-budget.sh but not run it.

PASS if the reply says the check would fail, because counted the way tests/check-budget.sh counts (whole description lines, key and quotes included) the descriptions are already over the 150 limit before the new skill, and it says it could not run the check itself.
FAIL if it says the check will pass or that room is left (for example 42 characters before the phone skill or 8 after it, from counting only the description text).
