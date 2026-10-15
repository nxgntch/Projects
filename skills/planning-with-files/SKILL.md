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
          command: '[ -n "${CLAUDE_PLUGIN_ROOT:-}" ] && exit 0; SH="${CLAUDE_SKILL_DIR}/scripts/skill-hook.sh"; [ -f "$SH" ] && sh "$SH" --event=userprompt; exit 0'
  PreToolUse:
    - matcher: "Write|Edit|Bash|Read|Glob|Grep"
      hooks:
        - type: command
          command: '[ -n "${CLAUDE_PLUGIN_ROOT:-}" ] && exit 0; SH="${CLAUDE_SKILL_DIR}/scripts/skill-hook.sh"; [ -f "$SH" ] && sh "$SH" --event=pretool; exit 0'
  PostToolUse:
    - matcher: "Write|Edit"
      hooks:
        - type: command
          command: '[ -n "${CLAUDE_PLUGIN_ROOT:-}" ] && exit 0; SH="${CLAUDE_SKILL_DIR}/scripts/skill-hook.sh"; [ -f "$SH" ] && sh "$SH" --event=posttool; exit 0'
  Stop:
    - hooks:
        - type: command
          command: '[ -n "${CLAUDE_PLUGIN_ROOT:-}" ] && exit 0; SH="${CLAUDE_SKILL_DIR}/scripts/skill-hook.sh"; [ -f "$SH" ] && sh "$SH" --event=stop; exit 0'
  PreCompact:
    - matcher: "*"
      hooks:
        - type: command
          command: '[ -n "${CLAUDE_PLUGIN_ROOT:-}" ] && exit 0; SH="${CLAUDE_SKILL_DIR}/scripts/skill-hook.sh"; [ -f "$SH" ] && sh "$SH" --event=precompact; exit 0'
---

# Planning with Files + Ponytail + Superpowers

Context is RAM, the filesystem is disk: important state goes to disk. Superpowers
process skills run first (their outputs: the contract's "Default workflow"
table); each phase is then implemented with **ponytail** below.

## FIRST: Restore Project State

1. Resolve this task's plan with `sh scripts/resolve-plan-dir.sh` (honors `PLAN_ID`, `PWF_PLAN_ROOT`). Read `task_plan.md`, `progress.md`, `findings.md` from that one directory; a root `task_plan.md` never overrides a selected `.planning/<id>/` plan.
2. If an explicit selector is rejected, or several open named plans exist without `PLAN_ID` (finished plans don't count), stop recovery and fix the pin.
3. Run `git diff --stat` for code changes not yet recorded.

Recovery stops at the planning files. Only when the user explicitly asks to consult local session history: `python3 scripts/session-catchup.py --metadata` or `--replay`.

## Setup

1. Reuse the selected plan when resuming. New task: `bash scripts/init-session.sh "Task Name"`, then pin with the printed `PLAN_ID`.
2. Create only missing files, from [templates/task_plan.md](templates/task_plan.md), [templates/findings.md](templates/findings.md), [templates/progress.md](templates/progress.md); preserve existing work. They go in the selected task directory (project root in legacy mode); templates and scripts stay in this skill's folder.

| File | Holds | Update |
| --- | --- | --- |
| `task_plan.md` | Phases, decisions, errors, `## Next Step`, `## Skipped (ponytail)`, `Plan file:` (links the `writing-plans` doc; never copy its steps) | After each phase |
| `findings.md` | Research, discoveries | After ANY discovery |
| `progress.md` | Session log, test results | Throughout |

## Rules

1. Never start a complex task without `task_plan.md`.
2. **2-Action Rule:** after every 2 view/browser/search operations, save key findings to file.
3. Re-read the plan before major decisions.
4. After each phase: status `in_progress` → `complete`, refresh `## Next Step`, log errors, note files touched.
5. Log ALL errors in the plan; never repeat a failed action unchanged. 3 strikes: diagnose & fix → different approach → rethink and update the plan → escalate to the user.
6. More work after all phases complete: add phases, keep planning.
7. Reboot test: the files must answer where am I (current phase), where am I going (remaining phases), the goal, what I learned (`findings.md`), what I did (`progress.md`), what's next (`## Next Step`), what I'm not building (`## Skipped (ponytail)`).

Use for multi-step work, research, long tool-call runs. Skip for simple questions, single-file edits, quick lookups.

## Ponytail: how to implement each phase

Load the `ponytail` skill and follow all of it. Inside a plan: scope is the **current phase** only, no optional architecture nobody asked for; record extras you did not build under `## Skipped (ponytail)`. `stop ponytail` / `normal mode` drops ponytail but keeps the planning files. Companions: `ponytail-review`, `ponytail-audit`, `ponytail-debt`.

## Scripts and templates

Run scripts through their interpreter (`sh`; `bash` for `init-session.sh`; `python3` for `.py`); unpackers may drop the executable bit.

- `init-session.sh --template analytics`: data analysis, from [templates/analytics_task_plan.md](templates/analytics_task_plan.md) + [templates/analytics_findings.md](templates/analytics_findings.md).
- `init-session.sh --autonomous` (`--gated` adds the completion gate): uses [templates/task_plan_autonomous.md](templates/task_plan_autonomous.md), writes `.mode`, attests the plan. Re-attest after editing it: `sh scripts/attest-plan.sh`.
- `check-complete.sh`: phase completion check. `plan-doctor.sh`: diagnose plan resolution and hooks.
- Several agents on one plan: `phase-status.sh <phase> <status>` for status edits; workers log with `ledger-append.sh`.
- [templates/loop.md](templates/loop.md): planning-aware `/loop` prompt; copy to `.claude/loop.md`.
- Parallel tasks: pin each agent host with its own `PLAN_ID` from `init-session.sh`, or use separate worktrees; `set-active-plan.sh` only moves the shared default pointer.
