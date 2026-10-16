# docs

| Folder | Written by | File name |
| --- | --- | --- |
| `specs/` | `brainstorming` | `YYYY-MM-DD-<topic>-design.md`, committed |
| `plans/` | `writing-plans` | `YYYY-MM-DD-<feature-name>.md`, git-ignored |

Either skill uses a different location if the user asks for one.

`repo-map.json` records where the repo map is published and the fingerprint of
the version there; `python3 scripts/repo-map.py --record` updates it after a
republish.

A spec records a decision on its date and is not updated afterwards. The
current rules are `AGENTS.md`, `hooks/contract.md` and the skills.

Track phase progress for the active task in the planning-with-files
files (`task_plan.md`, `findings.md`, `progress.md`) in
`.planning/<id>/` — those remain the durable session memory.
