# Acting on observations

Load this before any action Rule 1 of `SKILL.md` allows: resolving, dismissing, fixing or citing an observation, or changing a skill.

- Read the full body before resolving, dismissing, fixing or citing; a title is an index entry. A fix you did not make resolves an entry point by point, naming the line that covers each.
- Set `status: actioned`, `resolved:` and `resolution:` (what was done, where it now lives) in the same turn. A fix that lands as ordinary work, or is found already in place, closes the entry the same way.
- Applied only part of a multi-skill entry? Mark it `actioned` with a `resolution:` naming the parts applied, and in the same turn log a carrier observation holding the rest (only the outstanding skills in `skill:`, the original's id, the substance).
- **Where changes go.** This plugin's skills: on a branch of its repository, following its AGENTS.md, bumping the plugin version and running its tests; merging installs the change. Any other skill: a staged copy under `skill-updates/<date>/<skill>/` built from a fresh read of the live file, plus an entry in `skill-updates/PENDING.md`; the user installs it. Check `PENDING.md` for the same skill first. Never edit an installed copy, and never use a harness's skill-save control: it writes the installed copy, possibly over a staged one.
