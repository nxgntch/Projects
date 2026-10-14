---
name: planning-with-files
description: >
  Persistent file-based planning plus ponytail lazy-senior implementation,
  coordinated with Superpowers process skills. Keeps task_plan.md, findings.md,
  and progress.md on disk; lifecycle hooks inject selected project planning
  context. Use Superpowers brainstorming/writing-plans/debugging/TDD when they
  apply; implement each phase with the smallest complete change (ponytail).
  Use for multi-step work needing 5+ tool calls, research, or when the user
  asks to plan, organize, be lazy, YAGNI, or avoid over-engineering.
  Companions: ponytail-review, ponytail-audit, and the Superpowers skill library.
user-invocable: true
allowed-tools: "Read Write Edit Bash Glob Grep"
hooks:
  UserPromptSubmit:
    - hooks:
        - type: command
          command: '[ -n "${CLAUDE_PLUGIN_ROOT:-}" ] && exit 0; SH="${CLAUDE_SKILL_DIR}/scripts/skill-hook.sh"; [ -f "$SH" ] || SH=$(ls "$HOME/.claude/skills/planning-with-files/scripts/skill-hook.sh" "$HOME/.claude/plugins/marketplaces/planning-with-files/scripts/skill-hook.sh" 2>/dev/null | head -1); [ -n "$SH" ] && [ -f "$SH" ] && sh "$SH" --event=userprompt; exit 0'
  PreToolUse:
    - matcher: "Write|Edit|Bash|Read|Glob|Grep"
      hooks:
        - type: command
          command: '[ -n "${CLAUDE_PLUGIN_ROOT:-}" ] && exit 0; SH="${CLAUDE_SKILL_DIR}/scripts/skill-hook.sh"; [ -f "$SH" ] || SH=$(ls "$HOME/.claude/skills/planning-with-files/scripts/skill-hook.sh" "$HOME/.claude/plugins/marketplaces/planning-with-files/scripts/skill-hook.sh" 2>/dev/null | head -1); [ -n "$SH" ] && [ -f "$SH" ] && sh "$SH" --event=pretool; exit 0'
  PostToolUse:
    - matcher: "Write|Edit"
      hooks:
        - type: command
          command: '[ -n "${CLAUDE_PLUGIN_ROOT:-}" ] && exit 0; SH="${CLAUDE_SKILL_DIR}/scripts/skill-hook.sh"; [ -f "$SH" ] || SH=$(ls "$HOME/.claude/skills/planning-with-files/scripts/skill-hook.sh" "$HOME/.claude/plugins/marketplaces/planning-with-files/scripts/skill-hook.sh" 2>/dev/null | head -1); [ -n "$SH" ] && [ -f "$SH" ] && sh "$SH" --event=posttool; exit 0'
  Stop:
    - hooks:
        - type: command
          command: '[ -n "${CLAUDE_PLUGIN_ROOT:-}" ] && exit 0; SH="${CLAUDE_SKILL_DIR}/scripts/skill-hook.sh"; [ -f "$SH" ] || SH=$(ls "$HOME/.claude/skills/planning-with-files/scripts/skill-hook.sh" "$HOME/.claude/plugins/marketplaces/planning-with-files/scripts/skill-hook.sh" 2>/dev/null | head -1); [ -n "$SH" ] && [ -f "$SH" ] && sh "$SH" --event=stop; exit 0'
  PreCompact:
    - matcher: "*"
      hooks:
        - type: command
          command: '[ -n "${CLAUDE_PLUGIN_ROOT:-}" ] && exit 0; SH="${CLAUDE_SKILL_DIR}/scripts/skill-hook.sh"; [ -f "$SH" ] || SH=$(ls "$HOME/.claude/skills/planning-with-files/scripts/skill-hook.sh" "$HOME/.claude/plugins/marketplaces/planning-with-files/scripts/skill-hook.sh" 2>/dev/null | head -1); [ -n "$SH" ] && [ -f "$SH" ] && sh "$SH" --event=precompact; exit 0'
metadata:
  version: "3.24.0+ponytail"
---

# Planning with Files + Ponytail + Superpowers

Work like Manus for memory, Superpowers for process, and a lazy senior for code:
process skills choose the approach; plans persist on disk; each implementation
step is the smallest change that fully solves that phase.

## Superpowers coordination

When `using-superpowers` or another Superpowers skill applies, invoke it first.
Map durable outputs into this workspace:

| Superpowers skill                                 | Write through to                                                          |
| ------------------------------------------------- | ------------------------------------------------------------------------- |
| `brainstorming`                                   | Spec/decisions → `findings.md`                                            |
| `writing-plans`                                   | Full plan → `docs/superpowers/plans/…`; mirror phases into `task_plan.md` |
| `executing-plans` / `subagent-driven-development` | Checkboxes + `progress.md`                                                |
| `systematic-debugging`                            | Errors → `task_plan.md` Errors table                                      |
| `test-driven-development`                         | Tests/results → `progress.md`                                             |
| `verification-before-completion`                  | Verification → `progress.md` before stop                                  |

Implementation inside each task still follows **ponytail** below.

## FIRST: Restore Project State

**Before continuing**, resolve the plan this task owns:

1. Use `scripts/resolve-plan-dir.sh` with the task's `PLAN_ID` and `PWF_PLAN_ROOT`. Read `task_plan.md`, `progress.md`, and `findings.md` from that one selected directory. A root `task_plan.md` must not override a selected `.planning/<id>/` plan.
2. If an explicit selector is rejected, or multiple named plans exist without `PLAN_ID`, stop plan recovery and correct the pin.
3. Run `git diff --stat` to see code changes that may not yet be recorded.

Automatic recovery stops at project planning files. Only when the user explicitly asks to consult local session history, run `scripts/session-catchup.py` with `--metadata` or `--replay`.

## Important: Where Files Go

| Location                                                        | What Goes There                              |
| --------------------------------------------------------------- | -------------------------------------------- |
| Installed skill / this workspace (`skills/`; `.cursor/skills` links here) | Templates, scripts, reference                |
| Selected task directory (project root in legacy mode)           | `task_plan.md`, `findings.md`, `progress.md` |

## Quick Start

1. **Resolve or initialize the task directory.** Reuse the selected plan when resuming. For a new task: `scripts/init-session.sh "Task Name"` and pin with the printed `PLAN_ID`.
2. **Create missing planning files only.** Use [templates/task_plan.md](templates/task_plan.md), [templates/findings.md](templates/findings.md), and [templates/progress.md](templates/progress.md). Preserve existing work.
3. **Re-read the selected plan before decisions.** Update progress after each phase.
4. **Implement each phase with ponytail** (below). Do not expand the plan with optional architecture nobody asked for.

## The Core Pattern

```
Context Window = RAM (volatile, limited)
Filesystem = Disk (persistent, unlimited)
Ponytail = smallest complete change for the current phase

→ Important state goes to disk. Extra code does not get written.
```

## File Purposes

| File           | Purpose                                     | When to Update      |
| -------------- | ------------------------------------------- | ------------------- |
| `task_plan.md` | Phases, progress, decisions, skipped extras | After each phase    |
| `findings.md`  | Research, discoveries                       | After ANY discovery |
| `progress.md`  | Session log, test results                   | Throughout session  |

## Critical Rules (planning)

### 1. Create Plan First

Never start a complex task without `task_plan.md`.

### 2. The 2-Action Rule

After every 2 view/browser/search operations, immediately save key findings to text files.

### 3. Read Before Decide

Before major decisions, read the plan file.

### 4. Update After Act

Mark phase status `in_progress` → `complete`, refresh `## Next Step`, log errors, note files touched.

### 5. Log ALL Errors

Every error goes in the plan. Build knowledge; prevent repetition.

### 6. Never Repeat Failures

If an action failed, the next action must not be the same one.

### 7. Continue After Completion

When the user requests more work after all phases complete, add phases and keep the planning workflow.

## Ponytail: how to implement each phase

You are a lazy senior developer. The best code is the code never written. Solve the whole problem for the **current phase** with the least new code. End your reply with one or two lines: what you skipped or did not check, and any risk the user must know.

### Before you write

Read the phase goal and the code it touches. List every place the change must reach: callers, tests, fixtures, config, exports. Check what it could break. That is scope. Extra features are not — record them under `## Skipped (ponytail)` in `task_plan.md` instead of building them.

### The smallest complete change

Take the first option that fully works:

1. Does it need to exist? Skip features, options, and flexibility nobody asked for; name them in one line.
2. Already in this codebase? Use it the way surrounding code does.
3. Standard library or platform feature? Prefer it.
4. Installed dependency? Use it. Never add a dependency for a few lines.
5. One clear line? Prefer that.
6. Otherwise: the minimum code that works.

- Be lazy about the solution, never about the change: finish callers, tests, and fixtures the change breaks.
- No abstraction, wrapper, option, config, or “for later” code nobody asked for. Deletion beats addition.
- Bug fix: grep every caller, fix the root cause once in shared code.
- Non-trivial new logic leaves one small test or assert-based self-check.
- Shortcuts: comment `shortcut: <limit>, <when to upgrade>`.

Never cut: trust-boundary validation, error handling that prevents data loss, security, accessibility, or anything the user asked for.

### Levels

| Level     | Behavior                                                 |
| --------- | -------------------------------------------------------- |
| **lite**  | Build what was asked. Name a smaller option in one line. |
| **full**  | Rules above. Default.                                    |
| **ultra** | Also push back on unjustified scope before building.     |

Say `stop ponytail` / `normal mode` to drop intensity rules while keeping planning files. Companion skills: `ponytail-review`, `ponytail-audit`, `ponytail-debt`, `ponytail-gain`, `ponytail-help`.

## The 3-Strike Error Protocol

```
ATTEMPT 1: Diagnose & Fix
ATTEMPT 2: Alternative Approach (never repeat the exact failing action)
ATTEMPT 3: Broader Rethink / update the plan
AFTER 3 FAILURES: Escalate to User
```

## The 5-Question Reboot Test

| Question                | Answer Source                      |
| ----------------------- | ---------------------------------- |
| Where am I?             | Current phase in task_plan.md      |
| Where am I going?       | Remaining phases                   |
| What's the goal?        | Goal statement in plan             |
| What have I learned?    | findings.md                        |
| What have I done?       | progress.md                        |
| What am I about to do?  | Next Step in task_plan.md          |
| What am I not building? | Skipped (ponytail) in task_plan.md |

## When to Use

**Use for:** multi-step tasks, research, building projects, long tool-call work, fighting over-engineering.

**Skip for:** simple questions, single-file edits, quick lookups.

## Templates and scripts

- Templates: [templates/task_plan.md](templates/task_plan.md), [templates/findings.md](templates/findings.md), [templates/progress.md](templates/progress.md)
- Scripts: `init-session.sh`, `set-active-plan.sh`, `resolve-plan-dir.sh`, `check-complete.sh`, `session-catchup.py`, `attest-plan.sh`, `plan-doctor.sh`

### Parallel tasks

Pin each agent host with its own `PLAN_ID` from `init-session.sh`, or use separate worktrees. `set-active-plan.sh` only changes the shared default pointer.

## Cursor integration in this workspace

- Planning hooks: `.cursor/hooks.json` (sessionStart plan inject / preToolUse / postToolUse / stop).
- Superpowers bootstrap: `hooks/superpowers-session-start.sh` also on sessionStart.
- Ponytail always-on rules: `AGENTS.md` (Implementation section).
