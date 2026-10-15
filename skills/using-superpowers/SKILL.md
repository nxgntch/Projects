---
name: using-superpowers
description: Use when starting any conversation - establishes how to find and use skills, requiring skill invocation before ANY response including clarifying questions
---

<SUBAGENT-STOP>
If you were dispatched as a subagent to execute a specific task, ignore this skill.
</SUBAGENT-STOP>

<EXTREMELY-IMPORTANT>
If there is even a 1% chance a skill applies, you MUST invoke it. This is not negotiable; you cannot rationalize your way out of it.
</EXTREMELY-IMPORTANT>

## The Rule

**Invoke relevant or requested skills BEFORE any response or action**, including clarifying questions, exploring the codebase, or checking files. If it turns out wrong for the situation, you don't have to use it.

**Before entering plan mode:** if you haven't brainstormed yet, invoke projects:brainstorming first.

Then announce "Using [skill] to [purpose]" and follow the skill exactly. If it has a checklist, create a todo per item.

Several apply? Process skills first (they set the approach: "build X" → projects:brainstorming, "fix this bug" → projects:systematic-debugging), then implementation skills (projects:ponytail or another plugin's domain skill).

## Red Flags

These thoughts mean STOP, you're rationalizing; check for skills first: "just a simple question" (questions are tasks), "I need more context first", "let me explore / gather information first" (skills tell you HOW), "I can check git/files quickly", "this doesn't need a formal skill", "this doesn't count as a task", "the skill is overkill", "I'll just do this one thing first", "this feels productive", "I know what that means" (knowing the concept ≠ using the skill), "I remember this skill" (skills evolve: read the current version).

## Platform Adaptation

Read your harness's notes: Claude Code `references/claude-code-tools.md`; Codex `references/codex-tools.md`; Cursor has none, so map the skills' Claude Code tool names to your own tools.

## User Instructions

User instructions (CLAUDE.md, AGENTS.md, GEMINI.md, direct requests) override skills, which override default behavior. Skip a skill workflow only when your human partner explicitly says so.
