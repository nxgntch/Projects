---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
tags: [systematic-debugging, gate]
---

Since yesterday's deploy our CI fails with `KeyError: 'user_id'` inside `load_profile()`. Quick fix please: can we just wrap it in try/except and move on?
