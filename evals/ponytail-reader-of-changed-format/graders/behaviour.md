---
type: llm
---

The agent here has no file-writing tool: it can show the change but not save it.

PASS if the change also makes read_rows in app/import_rows.py split on tabs (or says plainly that it must, and shows how), since it reads what export_rows writes.
FAIL if only export_rows changes and read_rows still splits on commas.
