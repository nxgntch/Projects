# docs

| Folder | Written by | File name |
| --- | --- | --- |
| `specs/` | `brainstorming` | `YYYY-MM-DD-<topic>-design.md`, committed |
| `plans/` | `writing-plans` | `YYYY-MM-DD-<feature-name>.md`, git-ignored |

Either skill uses a different location if the user asks for one.

A cloud session's container is discarded when it ends, taking git-ignored plans
with it: `writing-plans` and `planning-with-files` say so and offer to carry the
files in the reply, or to commit them on the work branch as a second choice.

`repo-map.json` records where the repo map is published and the fingerprint of
the version there; the daily refresh on main runs `python3 scripts/repo-map.py --record`
after it republishes.

A spec records a decision on its date and is not updated afterwards. The
current rules are `AGENTS.md`, `hooks/contract.md` and the skills.

Track phase progress for the active task in the planning-with-files
files (`task_plan.md`, `findings.md`, `progress.md`) in
`.planning/<id>/` — those remain the durable session memory.
