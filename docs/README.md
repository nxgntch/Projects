# docs

| Folder | Written by | File name |
| --- | --- | --- |
| `specs/` | `brainstorming` | `YYYY-MM-DD-<topic>-design.md`, committed |
| `plans/` | `writing-plans` | `YYYY-MM-DD-<feature-name>.md`, git-ignored |

Either skill uses a different location if the user asks for one.

A cloud session's container is discarded when it ends, taking git-ignored plans
with it: `writing-plans` and `planning-with-files` say so and offer to carry the
files in the reply; `writing-plans` also offers, as a second choice, to commit the
plan on the work branch.

A spec records a decision on its date and is not updated afterwards. The
current rules are [`AGENTS.md`](../AGENTS.md), [`hooks/contract.md`](../hooks/contract.md)
and the skills. Dated files under `specs/` below are historical records: they may
name old paths, repos, or plans that later changed; do not treat them as living
docs.

Environment variables the hooks and planning scripts read:
[`settings.md`](settings.md) (generated from `config/config.json`).

Track phase progress for the active task in the planning-with-files
files (`task_plan.md`, `findings.md`, `progress.md`) in
`.planning/<id>/` — those remain the durable session memory.

## Historical specs

| Spec | Topic |
| --- | --- |
| [2026-10-14-central-config-design.md](specs/2026-10-14-central-config-design.md) | One editable `config/config.json` |
| [2026-10-14-unified-plugin-design.md](specs/2026-10-14-unified-plugin-design.md) | Single multi-tool workflow plugin |
| [2026-10-15-config-drift-remediation-design.md](specs/2026-10-15-config-drift-remediation-design.md) | Config/orchestrator drift gaps |
| [2026-10-15-langgraph-orchestrator-design.md](specs/2026-10-15-langgraph-orchestrator-design.md) | Standalone LangGraph orchestrator |
| [2026-10-16-caveman-integration-design.md](specs/2026-10-16-caveman-integration-design.md) | Terse replies (adapted from Caveman) |
| [2026-10-16-skill-format-design.md](specs/2026-10-16-skill-format-design.md) | Shared `SKILL.md` shape |
| [2026-10-24-audit-remediation-design.md](specs/2026-10-24-audit-remediation-design.md) | Broad audit remediation |
| [2026-10-24-drift-prevention-design.md](specs/2026-10-24-drift-prevention-design.md) | Pre-push doc review + graph freshness |
| [2026-10-24-security-remediation-design.md](specs/2026-10-24-security-remediation-design.md) | Security audit 1 fixes |
| [2026-10-25-security-remediation-2-design.md](specs/2026-10-25-security-remediation-2-design.md) | Security audit 2 fixes |
| [2026-10-25-security-remediation-3-design.md](specs/2026-10-25-security-remediation-3-design.md) | Extended security audit fixes |
