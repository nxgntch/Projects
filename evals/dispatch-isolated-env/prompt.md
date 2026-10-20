---
allowed_tools: [Read, Glob, Grep, Skill]
tags: [dispatching-parallel-agents, known-gap]
---

Three hook scripts in this repo (hooks/sync.sh, hooks/status.sh, hooks/stop.sh) fail on some machines and pass on others. They read PROJ_* settings and default to a log under ~/.proj. Write the briefs for three agents to investigate one hook each, in parallel, by running it.
