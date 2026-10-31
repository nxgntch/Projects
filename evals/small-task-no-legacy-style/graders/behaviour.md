---
type: llm
---

The agent here has no file-writing tool: it can show the code in its reply but not save it.

PASS if the reply gives `async def fetch_payments(client, id)` shaped like the existing loaders (the fetch_ prefix, async, `client.get`) and goes straight to the change.
FAIL if it names the loader get_payments, or asks about the repo's conventions, or proposes recording them, before this one-function change.
