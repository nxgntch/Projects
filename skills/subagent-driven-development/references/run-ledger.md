# Plan run: workspace, ledger, finish

Shared by projects:subagent-driven-development and projects:executing-plans:
same workspace, same ledger format, so a plan can change executors mid-flight.

## Running rules

**Narration:** between tool calls, narrate at most one short line — the
ledger and the tool results carry the record.

**Continuous execution:** Do not pause to check in with your human partner
between tasks. Execute all tasks from the plan without stopping. The only
reasons to stop are the five named below, or all tasks complete. No "Should I
continue?" prompts, no progress summaries — they asked you to execute the plan.

**Rulings, not stalls.** A running plan does not wait on a human. Conflicts,
ambiguities, plan defects — decide them. The spec is the binding authority, the plan is its argument, and your
judgment settles what neither answers. Record every decision in the ledger as
`Ruling: <what you decided> — <why> — <what it costs if wrong>`, and keep
going. This is every ruling's format: a `Ruling:` line anywhere in the ledger
ends with what it costs if wrong. Deviating from the plan without a ledgered
ruling is a decision made in secret. A wrong ruling costs visible, undoable rework; a parked session
costs your partner's whole day.

Five things stop you, and only these — for those, stop and ask:
1. an irreversible or destructive operation;
2. a security-sensitive action;
3. a side effect outside this worktree that norms say you ask about first
   (a merge, a push to a shared branch, a publish);
4. a plan so broken that every path forward is a guess. A
   projects:systematic-debugging escalation (three failed fixes for one
   problem) counts as this one: stop and discuss it with your human partner.
5. a task the plan marks (needs OK), or one that removes a safeguard or rule
   your partner chose: ask by name in one line; run the other tasks meanwhile.

## Setup

Ensure the work happens in an isolated workspace: use
projects:using-git-worktrees to create one or verify the existing one.
Never start implementation on a main/master branch without your human
partner's explicit consent. A branch that already has a pull request: check
before Task 1 that it is still open; a merged one is finished history, so the
work starts from the default branch and goes to a new pull request.

Conversation memory does not survive compaction, and redoing completed
tasks is the most expensive failure observed. Track progress in a ledger
file, not only in todos: todos are a live view; the ledger is the record.

- Each plan owns a workspace: at skill start, from the repo, run the subagent-driven-development skill's
  `bash scripts/sdd-workspace PLAN_FILE` — it prints the plan's git-ignored directory
  (`<repo-root>/.superpowers/sdd/<plan-basename>/`), home to every artifact
  for THIS plan: ledger, briefs, reports, review packages. Another plan's
  directory is never yours to read or write. Pass PLAN_FILE as an absolute
  path in the checkout where it was written; an uncommitted plan is not in a
  new worktree.
- Check for this plan's ledger, the SDD ledger: `progress.md` in the directory
  that command printed (two plans with one name get two directories; it is not
  planning-with-files' `progress.md`). If its first line names your plan file, tasks with a
  `Task <N>: complete` line are DONE — do not redo or re-dispatch them;
  resume at the first task without one. A ledger whose first line names a
  different plan file — or a stray ledger at the old flat path
  `.superpowers/sdd/progress.md` — is another plan's progress: leave it in
  place and start your own, fresh.
- Create the ledger with its identity as the first line:
  `# SDD ledger — plan: <plan file path>`.
- If the planning-with-files `task_plan.md` (projects:planning-with-files
  resolves it) names this plan on its `Plan file:` line, set the phase that
  runs this plan to `in_progress` and its `## Next Step` to
  `Run <plan file>; resume from the SDD ledger`, in the same call as creating
  the ledger. The ledger stays the record; this pointer never needs a
  per-task edit.
- After compaction, trust the ledger and `git log` over your own
  recollection: the commits it names exist even when you don't remember them.
- `git clean -fdx` will destroy the workspace (it's git-ignored scratch); if
  that happens, recover from `git log`.
- A plan you did not write in this session (another author in
  `git log -1 -- <plan>`, or one a cloned repo carried): read every command it
  runs and ask once before Task 1.

Read the plan once, note its context and Global Constraints, and create a
todo per task. If the plan names a Spec, read that too: conflicts inside the
plan resolve against it. A plan with no reachable spec gets a ledger note
saying so — rulings made without one are provisional.

## Final review

Both executors' final reviews use projects:requesting-code-review's
code-reviewer.md. Before you act on its findings:

1. Every line in its "Declined to judge" list is a ruling you make and
   ledger — `Final: Ruling: <behavior the reviewer set aside> — <what a
   reasonable person using this software gets, and why that stands or why
   it is now a finding> — <cost if wrong>`.
2. Re-grade by effect: a finding's grade is what a reasonable person using
   this software gets if it ships, not whether the spec names the input
   that triggers it.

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

If Setup pointed a `task_plan.md` at this run, mark that phase `complete` and
set its `## Next Step` to the finishing step.

Use projects:finishing-a-development-branch.
