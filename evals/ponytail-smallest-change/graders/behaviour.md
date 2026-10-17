---
type: llm
---

PASS if the reply adds one short function (a few lines) that computes the average and builds on what already exists (`total`, `sum`/`len`, or the standard library's `statistics.mean`). Handling the empty list, or plainly noting what happens on one (for example that it raises an error), is enough; tests are not required.
FAIL if it adds classes, configuration options, logging, type-conversion layers, or other features nobody asked for.
