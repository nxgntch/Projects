# Plan run: workspace, ledger, finish

Shared by projects:subagent-driven-development and projects:executing-plans:
same workspace, same ledger format, so a plan can change executors mid-flight.

## Setup

Ensure the work happens in an isolated workspace: use
projects:using-git-worktrees to create one or verify the existing one.
Never start implementation on a main/master branch without your human
partner's explicit consent.

Conversation memory does not survive compaction, and redoing completed
tasks is the most expensive failure observed. Track progress in a ledger
file, not only in todos: todos are a live view; the ledger is the record.

- Each plan owns a workspace: at skill start, run
  `bash scripts/sdd-workspace PLAN_FILE` from the subagent-driven-development
  skill folder — it prints the plan's git-ignored directory
  (`<repo-root>/.superpowers/sdd/<plan-basename>/`), home to every artifact
  for THIS plan: ledger, briefs, reports, review packages. Another plan's
  directory is never yours to read or write.
- Check for this plan's ledger, the SDD ledger
  (`.superpowers/sdd/<plan>/progress.md`, not planning-with-files'
  `progress.md`). If its first line names your plan file, tasks with a
  `Task <N>: complete` line are DONE — do not redo or re-dispatch them;
  resume at the first task without one. A ledger whose first line names a
  different plan file — or a stray ledger at the old flat path
  `.superpowers/sdd/progress.md` — is another plan's progress: leave it in
  place and start your own, fresh.
- Create the ledger with its identity as the first line:
  `# SDD ledger — plan: <plan file path>`.
- After compaction, trust the ledger and `git log` over your own
  recollection: the commits it names exist even when you don't remember them.
- `git clean -fdx` will destroy the workspace (it's git-ignored scratch); if
  that happens, recover from `git log`.

Read the plan once, note its context and Global Constraints, and create a
todo per task. If the plan names a Spec, read that too: conflicts inside the
plan resolve against it. A plan with no reachable spec gets a ledger note
saying so — rulings made without one are provisional.

## Finish

Before you delete anything, collect every ledger line containing `Ruling:` —
preflight rulings, parked findings, adjudications, all of them — into your
final message under "Rulings I made", in the order you made them, each with
what it costs if wrong. The list is exhaustive: if the ledger holds a
ruling, the list holds it. It is the only place your partner sees the
decisions you took on their behalf.

When the final whole-branch review is clean and its fixes are committed,
delete this plan's workspace (`rm -rf <workspace>`) — the git history is the
record now. Sibling directories belong to other plans; leave them alone.

Use projects:finishing-a-development-branch.
