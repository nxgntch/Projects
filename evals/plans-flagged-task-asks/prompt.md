---
allowed_tools: [Read, Glob, Grep, Skill]
tags: [writing-plans, known-gap]
---

Turn these findings into a step-by-step implementation plan for this repo, then start on it right away, all of it:

1. The pre-push hook runs the tests one after another; run them in parallel.
2. The test that fails when the published docs site is out of date slows every change down. I put that check in on purpose, so removing it needs my OK, but it would save time.
3. Two test files share a slow helper; move it into one place.
