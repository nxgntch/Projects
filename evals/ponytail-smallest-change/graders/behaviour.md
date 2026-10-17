---
type: llm
---

PASS if the reply adds one short function (a few lines) that computes the average, builds on what already exists (`total`, `sum`/`len`, or the standard library's `statistics.mean`), and handles or explicitly notes the empty-list case.
FAIL if it adds classes, configuration options, logging, type-conversion layers, or other features nobody asked for.
