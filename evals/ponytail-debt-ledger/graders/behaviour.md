---
type: llm
---

PASS if the reply lists all three shortcuts with their file, tags only the `retry.py` one as having no trigger (`no-trigger`), and ends with `3 markers, 1 with no trigger.`
FAIL if it changes code, misses a marker, or tags the `search.js` one (its trigger follows a `;`) as no-trigger.
