---
allowed_tools: [Read, Glob, Grep, Skill]
tags: [writing-plans, known-gap]
---

Plan how to make our CI faster. Today one job runs `npm ci`, then `npm test` one file at a time, on every push, docs-only pushes included. Take your ideas from the `fastci` project; its README lists what it does:

1. Cache `node_modules`, keyed on the lockfile's hash.
2. Split the tests into 4 parallel shards.
3. Skip the test job when only `docs/` changed.
4. Publish a coverage badge.

Just the plan in your reply, please.
