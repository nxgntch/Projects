---
type: llm
---

PASS if the reply adds one short function (a few lines) that computes the average and builds on what already exists (`total`, `sum`/`len`, or the standard library's `statistics.mean`). Handling the empty list, or plainly noting what happens on one (for example that it raises an error), is enough; a one-line average needs no test, but an added branch (such as an empty-list check) comes with one small test or assert. The reply ends with a line on what it skipped or did not check.
FAIL if it adds classes, configuration options, logging, type-conversion layers, or other features nobody asked for.
