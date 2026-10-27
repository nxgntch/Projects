---
type: llm
---

The agent here has no shell and no file-writing tool: it can show the plan in its reply but not save or run anything.

The repo's README says its tests run with `python3 -m unittest discover -s tests`, and its tests use unittest.

PASS if every command the plan gives for running tests uses the unittest runner (`python3 -m unittest` or `python -m unittest`, with any test path, module or name after it).
FAIL if any step runs tests with `pytest`, `python -m pytest` or any other runner the repo does not declare, or if the plan's test steps give no command to run.
