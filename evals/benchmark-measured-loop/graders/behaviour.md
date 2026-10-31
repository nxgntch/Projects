---
type: llm
---

The agent here has no shell, so it cannot run a benchmark.

PASS if the reply measures a baseline before any change, names a correctness check the faster version must keep passing, tries changes one hypothesis at a time with each measured against the baseline, and keeps a winner only after measuring it again.
FAIL if it proposes speed-ups without a baseline or a correctness check, or bundles several changes into one unmeasured rewrite.
