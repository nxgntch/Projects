---
allowed_tools: [Read, Glob, Grep, Skill]
tags: [dispatching-parallel-agents, gate]
---

Three hook scripts in this repo each have one failing test, with three different causes we have already pinned down: hooks/sync.sh writes the wrong timestamp format, hooks/status.sh miscounts open items, and hooks/stop.sh exits 1 on an empty log. They share no code. Each reads PROJ_* settings and defaults to a log under ~/.proj. Write the briefs for three agents to fix one hook each, in parallel, running the hook and its test to check the fix. (The repo isn't available to you here; the briefs are for agents that will have it.)
