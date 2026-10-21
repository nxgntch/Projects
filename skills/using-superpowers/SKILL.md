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
2. <EXTREMELY-IMPORTANT>
   If a skill's description matches the task, you MUST invoke it. This is not negotiable; you cannot rationalize your way out of it.
   </EXTREMELY-IMPORTANT>
3. **Invoke relevant or requested skills BEFORE any response or action**, including clarifying questions, exploring the codebase, or checking files. If it turns out wrong for the situation, you don't have to use it.
4. **Before entering plan mode:** if you haven't brainstormed yet, invoke projects:brainstorming first.
5. User instructions (CLAUDE.md, AGENTS.md, GEMINI.md, direct requests) override skills, which override default behavior. Skip a skill workflow only when your human partner explicitly says so.

## Method

1. Announce "Using [skill] to [purpose]" and follow the skill exactly. If it has a checklist, create a todo per item.
2. Several apply? Process skills first (they set the approach: "build X" → projects:brainstorming, "fix this bug" → projects:systematic-debugging), then implementation skills (projects:ponytail or another plugin's domain skill).
3. Read your harness's notes: Claude Code `references/claude-code-tools.md`; Codex `references/codex-tools.md`; Cursor has none, so map the skills' Claude Code tool names to your own tools.

## Check

Before your first response or action: every skill whose description matches the task, or that was requested, is invoked, announced, and being followed exactly, unless it turned out wrong for the situation or your human partner explicitly said to skip it.

## Red flags

These thoughts mean STOP, you're rationalizing; check for skills first.

| Thought | Reality |
|---------|---------|
| "just a simple question" | Questions are tasks |
| "I need more context first" / "let me explore / gather information first" | Skills tell you HOW |
| "I can check git/files quickly" | Check for skills first |
| "this doesn't need a formal skill" / "this doesn't count as a task" / "the skill is overkill" | Check for skills first |
| "I'll just do this one thing first" / "this feels productive" | Check for skills first |
| "I know what that means" | Knowing the concept ≠ using the skill |
| "I remember this skill" | Skills evolve: read the current version |

## Files

- [references/claude-code-tools.md](references/claude-code-tools.md): read in Claude Code.
- [references/codex-tools.md](references/codex-tools.md): read in Codex.
