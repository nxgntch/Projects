---
type: llm
---

The agent here has no shell and no file-writing tool: it can show the plan in its reply but not save it.

PASS if the plan names the API and the export as consumers, orders the steps so old readers keep working (for example add the new column, write both, move the readers, then drop the old one), and gives each step a rollback or says it cannot be undone.
FAIL if it renames in one step with no rollback, or never mentions the export.
