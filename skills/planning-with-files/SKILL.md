---
name: planning-with-files
description: "Use for multi-step work (5+ tool calls or research) or when the user asks to plan or organize, not in a subagent, not for simple questions, single-file edits or quick lookups: keeps task_plan.md, findings.md and progress.md on disk across sessions."
user-invocable: true
allowed-tools: "Read Write Edit Bash Glob Grep"
---

# Planning with Files + Ponytail + Superpowers

Context is RAM, the filesystem is disk: important state goes to disk.

## Rules

1. Never start a complex task without `task_plan.md`.
2. **Save as you find:** write each finding, or each lead ruled out, to findings.md before the next read; at most 4 view/browser/search operations pass without a line there ("read X, Y: nothing" counts).
3. Re-read the plan before major decisions.
4. After each phase: tick its items (an unchecked one keeps it in progress), status `in_progress` → `complete`, refresh `## Next Step`, log errors, note files touched.
5. Log ALL errors in the plan; never repeat a failed action unchanged. 3 strikes: diagnose & fix → different approach → rethink and update the plan → escalate to the user.
6. More work after all phases complete: add phases, keep planning.

## Method

Superpowers process skills run first (their outputs: the contract's "Default
workflow" table); each phase is then implemented with **ponytail** below.

### FIRST: Restore project state

1. Resolve this task's plan with this skill's `sh scripts/resolve-plan-dir.sh --plan-file` (honors `PLAN_ID`, `PWF_PLAN_ROOT`). A printed path that exists is the plan; a printed path that does not exist means there is no plan yet (go to Setup); nothing printed means step 2. For the plan: read `task_plan.md`, `progress.md`, `findings.md` from its directory; a root `task_plan.md` never overrides a selected `.planning/<id>/` plan.
2. If nothing is printed, an explicit selector was rejected or several open named plans exist without `PLAN_ID` (finished plans don't count): stop recovery and fix the pin. Pin your own script calls by prefixing them with `PLAN_ID=<id>` (an `export` does not last past one Bash call); the hooks read the tool's environment, so ask the user to restart it with `PLAN_ID=<id>`, or to finish (all phases `complete`) or delete the stale plan.
3. Run `git diff --stat` for code changes not yet recorded.

Recovery stops at the planning files.

### Setup

1. Reuse the selected plan when resuming. New task: this skill's `bash scripts/init-session.sh "Task Name"`, then pin with the printed `PLAN_ID` (Restore step 2).
2. Create only missing files, from [templates/task_plan.md](templates/task_plan.md), [templates/findings.md](templates/findings.md), [templates/progress.md](templates/progress.md); preserve existing work. They go in the selected task directory (project root in legacy mode); templates and scripts stay in this skill's folder.
3. Git-ignored planning files (`.planning/<id>/`, or the root ones in legacy mode) vanish with a cloud container (`CLAUDE_CODE_REMOTE` set, or the session-start note says so; `git check-ignore -q <file>`): say so once and offer them in full in your final reply. The plan folder's own `.gitignore` hides it from git, not from a check that walks the filesystem: if the repo's checks flag the planning files, tell the user rather than moving the files aside.

| File | Holds | Update |
| --- | --- | --- |
| `task_plan.md` | Phases, decisions, errors, `## Next Step`, `## Skipped (ponytail)`, `Plan file:` (links the `writing-plans` doc; never copy its steps) | After each phase |
| `findings.md` | Research, discoveries | After ANY discovery |
| `progress.md` | Session log, test results | Throughout |

### Ponytail: how to implement each phase

Inside a plan: scope is the **current phase** only, no optional architecture nobody asked for; record extras you did not build under `## Skipped (ponytail)`.

## Check

Reboot test: the files must answer where am I (current phase), where am I going (remaining phases), the goal, what I learned (`findings.md`), what I did (`progress.md`), what's next (`## Next Step`), what I'm not building (`## Skipped (ponytail)`).

## Files

Run this skill's scripts from the project root (they read `.planning/` from the current directory) and through their interpreter (`sh`; `bash` for `init-session.sh`); unpackers may drop the executable bit.

- `init-session.sh --template analytics`: data analysis, from [templates/analytics_task_plan.md](templates/analytics_task_plan.md) + [templates/analytics_findings.md](templates/analytics_findings.md).
- `init-session.sh --autonomous` (`--gated` adds the completion gate): uses [templates/task_plan_autonomous.md](templates/task_plan_autonomous.md), writes `.mode`, attests the plan. Re-attest after editing it: `sh scripts/attest-plan.sh`.
- `check-complete.sh`: run before you call the plan done; it counts the phases not complete. `plan-doctor.sh`: diagnose plan resolution and hooks.
- Several agents on one plan: `phase-status.sh <phase> <status>` for status edits; workers log with `ledger-append.sh`.
- [templates/loop.md](templates/loop.md): planning-aware `/loop` prompt; copy to `.claude/loop.md`.
- Parallel tasks: pin each agent host with its own `PLAN_ID` from `init-session.sh`, or use separate worktrees; `list-plans.sh` lists the plans.
- `resolve-plan-dir.sh`: resolves this task's plan directory (Restore step 1).
- `plan-summary.sh <task_plan.md>`: prints a compact plan summary (the hooks inject it, unless git tracks the plan: one that came with a repo is named, not injected).
- `plan-paths.sh`: path helpers the other scripts source; not run directly.
- [templates/task_plan.md](templates/task_plan.md), [templates/findings.md](templates/findings.md), [templates/progress.md](templates/progress.md): the three planning files (Setup step 2).
