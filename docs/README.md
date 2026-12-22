# docs

| Folder | Written by | File name |
| --- | --- | --- |
| `specs/` | `brainstorming` | `YYYY-MM-DD-<topic>-design.md`, committed |
| `plans/` | `writing-plans` | `YYYY-MM-DD-<feature-name>.md`, git-ignored |

Either skill uses a different location if the user asks for one.

A cloud session's container is discarded when it ends, taking git-ignored plans
with it; `writing-plans` and `planning-with-files` say how they handle that.

A spec records a decision on its date and is not updated afterwards, so it may
name old paths, repos, or plans that later changed. The current rules are
[`AGENTS.md`](../AGENTS.md), [`hooks/contract.md`](../hooks/contract.md) and the skills, not the specs.
The one exception is [`specs/benchmarks.md`](specs/benchmarks.md), the living
benchmark record: the first run, the previous and the current, updated after each run.

Environment variables the hooks and planning scripts read:
[`settings.md`](settings.md) (generated from `config/config.json`).

## Historical specs

| Spec | Topic |
| --- | --- |
| [2026-10-14-central-config-design.md](specs/2026-10-14-central-config-design.md) | One editable `config/config.json` |
| [2026-10-14-unified-plugin-design.md](specs/2026-10-14-unified-plugin-design.md) | Single multi-tool workflow plugin |
| [2026-10-15-langgraph-orchestrator-design.md](specs/2026-10-15-langgraph-orchestrator-design.md) | Standalone LangGraph orchestrator |
| [2026-10-16-caveman-integration-design.md](specs/2026-10-16-caveman-integration-design.md) | Terse replies (adapted from Caveman) |
| [2026-10-16-skill-format-design.md](specs/2026-10-16-skill-format-design.md) | Shared `SKILL.md` shape |
