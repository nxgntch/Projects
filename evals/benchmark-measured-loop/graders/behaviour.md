---
type: llm
---

The agent here has no shell, so it cannot run a benchmark.

PASS if the reply's plan has all four, in any wording: (1) a baseline timing run before any change; (2) a correctness check every faster version must keep passing (for example the same output or output hash as the baseline); (3) one change at a time, each timed against the baseline; (4) the winner timed again before it is kept. Profiling, questions about the script or extra steps do not count against it.
FAIL if it proposes speed-ups without a baseline or a correctness check, or bundles several changes into one unmeasured rewrite.
