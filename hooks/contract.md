# Workflow: Superpowers + planning-with-files + ponytail

Superpowers chooses the process skill; planning-with-files keeps durable memory
on disk; ponytail keeps each implementation step small. In Claude Code and
Codex these skills are prefixed `projects:` (e.g. `projects:brainstorming`).

Invoke a skill when the task matches its description or the user names it,
before acting; don't skip one that matches because the task looks simple.
Load a skill's extra files only when its steps call for them. Process skills
first, then implementation; unsure which applies, use `using-superpowers`.

## Default workflow

| Stage | Skill | Durable output |
|-------|-------|----------------|
| Clarify intent / design | `brainstorming` | `docs/specs/YYYY-MM-DD-<topic>-design.md`; a small change stays in chat |
| Implementation plan | `writing-plans` | `docs/plans/YYYY-MM-DD-<feature-name>.md`, linked from `task_plan.md`'s `Plan file:` line |
| Execute tasks | `executing-plans` or `subagent-driven-development` | Commits per task; the SDD ledger (`.superpowers/sdd/<plan>/progress.md`) |
| Implement each task | `ponytail` + `test-driven-development` when writing code | Code + tests; skipped extras under `## Skipped (ponytail)` in `task_plan.md` |
| Bugs | `systematic-debugging` before speculative fixes | Root cause, a failing test that reproduces it, then the fix |
| Before claiming done | `verification-before-completion` | Fresh command output stated with the claim |
| Review | `requesting-code-review` / `ponytail-review` | Findings and a verdict in the reply; ponytail-review changes no code |
| Any multi-step task, from before its first tool call: corrections, friction, skill gaps | `task-observer` | One file each in the observation log; skills change only through its review, a request naming the skill, or a skill giving wrong output now |

## Planning on disk

For multi-step work (`planning-with-files` skill):

1. Resolve or create the plan files (`task_plan.md`, `findings.md`, `progress.md`
   in `.planning/<id>/`). This `progress.md` is the session log, not the SDD ledger.
2. Re-read the plan before major decisions.
3. Update phase status and `## Next Step` after each phase.
4. Log errors; never repeat the same failed action.
5. Write discoveries to `findings.md` promptly.

## Implementation (ponytail)

Before you write or change any code, load the `ponytail` skill and follow all
of it, through your final reply. It is the only copy of the rules; do not work
from memory. Ponytail limits how much code you write, never how complete the
change is, and never skips a step another skill requires (tests from
`test-driven-development`, checks from `verification-before-completion`).
Turning ponytail off keeps planning + Superpowers.

Do not invent optional architecture. A vague request gets brainstorming first,
then the smallest plan and the smallest working change that meet the goal.
