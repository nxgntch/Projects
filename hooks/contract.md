# Workflow: Superpowers + planning-with-files + ponytail

Superpowers chooses the process skill; planning-with-files keeps durable memory
on disk; ponytail keeps each implementation step small. In Claude Code and
Codex these skills are prefixed `projects:`.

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
| Review | `requesting-code-review` (your own finished work, before merge) / `ponytail-review` (a review the user asks for) | Findings and a verdict in the reply |
| Any multi-step task, from before its first tool call: corrections, friction, skill gaps | `task-observer` | One file each in the observation log; skills change only through its review, a request naming the skill, or a skill giving wrong output now |

## Planning on disk

For multi-step work, use `planning-with-files`: its `.planning/<id>/` files hold the plan, and that `progress.md` is the session log, not the SDD ledger.

## Code graph (optional)

When `graphify-out/graph.json` exists, ask it before searching files:
`graphify explain "X"` (links, ID), `graphify affected "<ID>"` (what X
breaks), `graphify path "A" "B"` (`--undirected` if none). Exit 3 or "No
unique node match": use the ID explain prints. Start from the files it
names; it misses and invents links, so grep before claiming nothing uses
X. After edits run `graphify update .`.

## Implementation (ponytail)

Before you write or change any code, load the `ponytail` skill and follow all
of it, through your final reply. It is the only copy of the rules; do not work
from memory. Ponytail limits how much code you write, never how complete the
change is, and never skips a step another skill requires (tests from
`test-driven-development`, checks from `verification-before-completion`).
Turning ponytail off keeps planning + Superpowers.

Do not invent optional architecture. A vague request gets brainstorming first,
then the smallest plan and the smallest working change that meet the goal.
