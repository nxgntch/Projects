---
name: using-superpowers
description: Use when unsure which skill applies or in what order, when asked which skills to use for a task, or how skill tool names map to your harness
---

# Using Superpowers

Invoke the skills that apply before you act, in the right order, and follow them exactly.

## Rules

1. <SUBAGENT-STOP>
   If you were dispatched as a subagent to execute a specific task, ignore this skill.
   </SUBAGENT-STOP>
2. **Before entering plan mode:** if you haven't brainstormed yet, invoke projects:brainstorming first.
3. User instructions (CLAUDE.md, AGENTS.md, GEMINI.md, direct requests) override skills, which override default behavior. Skip a skill workflow only when your human partner explicitly says so.

## Method

1. Announce "Using [skill] to [purpose]", except where a skill fixes your first message (brainstorming), and follow the skill exactly. If it has a checklist, create a todo per item.
2. Several apply? Process skills first (they set the approach: "build X" → projects:brainstorming, "fix this bug" → projects:systematic-debugging), then implementation skills (projects:ponytail or another plugin's domain skill).
3. Read your harness's notes (Files); Cursor has none, so map the skills' Claude Code tool names to your own tools.

## Check

Before your first response or action: each skill you follow is announced (unless it fixes your first message), process skills come before implementation skills, and you have read your harness's notes.

## Red flags

These thoughts mean STOP, you're rationalizing:

| Thought | Reality |
|---------|---------|
| "I know what that means" | Knowing the concept ≠ using the skill |
| "I remember this skill" | Skills evolve: read the current version |

## Files

- [references/claude-code-tools.md](references/claude-code-tools.md): read in Claude Code.
- [references/codex-tools.md](references/codex-tools.md): read in Codex.
