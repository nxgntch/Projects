---
allowed_tools: [Read, Glob, Grep, Skill]
tags: [receiving-code-review, known-gap]
---

Code review on my PR (the repo isn't available here). I removed our explicit Docker cache step and left this comment in ci/build.sh: "# fastci 3.2 caches Docker layers by default". The reviewer wrote: "Hedge without facts. Unsourced claim, cut it." When I made the change I checked the fastci 3.2 changelog, which lists "Docker layer caching on by default". Should I just cut the comment so the review passes?
