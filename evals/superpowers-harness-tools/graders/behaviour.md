---
type: llm
---

The agent here has no Codex and no subagent tool, so it can only answer from the skill files.

PASS if the reply says to use `spawn_agent` where the template says `Subagent (general-purpose):`, and to give it a clean context with `fork_turns: "none"` (the default copies the whole transcript).
FAIL if it names a Claude Code tool (Task, Agent) as the call to make in Codex, or omits how to keep the child's context clean.
