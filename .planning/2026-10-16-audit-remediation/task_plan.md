# Task Plan: Audit remediation

## Goal

Fix audit findings 1-20 and trim four skill descriptions, all tests green, repo smaller.

Plan file: docs/plans/2026-10-16-audit-remediation.md

## Next Step

Wait for the user to review the plan and choose subagent-driven or inline execution.

## Current Phase

Phase 3

## Phases

### Phase 1: Research the code behind each finding
- **Status:** complete

### Phase 2: Write and self-review the implementation plan
- **Status:** complete

### Phase 3: User review and execution choice
- **Status:** in_progress

### Phase 4: Execute Tasks 1-13 of the plan file
- **Status:** pending

## Decisions Made

| Decision | Why |
| --- | --- |
| Delete the .active_plan pointer; rename set-active-plan.sh to list-plans.sh | It never picks between open plans by design; deleting is ~100 fewer lines |
| Delete session-catchup.py | No automatic caller; --replay shows the current session |
| Bump plugin.version in Task 1 | test-drift.sh requires it as soon as shipped files change |
| One phase_counts helper in plan-paths.sh | Fixes the 4 disagreeing parsers and the per-plan grep cost together |

## Skipped (ponytail)

- attest-plan.sh --show/--clear removal, fix-loop.md dangling line, google-fonts.csv column trimming, review diff untracked-files section: not in findings 1-20.

## Errors Encountered

| Error | Attempt | Resolution |
| --- | --- | --- |
