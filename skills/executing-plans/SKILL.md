---
name: executing-plans
description: Use when executing an implementation plan in the current session as the implementer yourself — your human partner chose inline execution, or no subagent tool is available
---

# Executing Plans

Execute the plan yourself, task by task, in this session: no implementer
subagent per task, no reviewer per task. One fresh-context review of the
whole branch at the end. Inline pays for one context plus one final
reviewer; the brief is the spec, the ledger is your memory, TDD is the
per-task gate, and the final reviewer is the second pair of eyes.

**Core principle:** The plan already did the thinking. Execute it exactly,
prove each step with a test you watched fail and then pass, and leave a
record that survives your own forgetting.

**Narration:** between tool calls, narrate at most one short line — the
ledger and the tool results carry the record.

**Continuous execution:** Do not pause to check in with your human partner
between tasks. Execute all tasks from the plan without stopping.

**Rulings, not stalls.** Conflicts, ambiguities, plan defects — decide them.
The spec is the binding authority, the plan is its argument, and your
judgment settles what neither answers. Record every decision in the ledger
as `Ruling: <what you decided> — <why> — <what it costs if wrong>`, and keep
going. Deviating from the plan without a ledgered ruling is a decision made
in secret.

Four things stop you, and only these — for those, stop and ask:
1. an irreversible or destructive operation;
2. a security-sensitive action;
3. a side effect outside this worktree that norms say you ask about first
   (a merge, a push to a shared branch, a publish);
4. a plan so broken that every path forward is a guess. A
   projects:systematic-debugging escalation (three failed fixes for one
   problem) counts as this one: stop and discuss it with your human partner.

## When to Use

- You have a plan from projects:writing-plans and your human partner
  chose inline execution at the handoff.
- Your harness has no subagent tool (see the per-platform references in
  `../using-superpowers/references/`). Never fabricate a dispatch; run
  the plan here.
- Tasks are mostly independent — the same precondition as
  projects:subagent-driven-development.

When your human partner chooses inline, tell them: a fully specified plan
runs well on a mid-tier session model; the most capable model is needed
only for the final review, which this skill dispatches separately.
Prefer projects:subagent-driven-development when they want a review gate
on every task, or the plan is long enough that later tasks would run on a
compacted context (inline still works there — the ledger makes it
recoverable — but the last tasks get the least of you).

## The Process

1. Setup: worktree, workspace + ledger, read plan + spec, load TDD, pre-flight scan.
2. Per task: `task-start`, read the brief, work the steps under TDD.
3. Each `Expected:` mismatch: plan wrong → rule and ledger; code wrong → systematic-debugging; then back to step 2's work.
4. Commit as the plan says; completion contract not met → keep working the task.
5. Contract met → `task-done`; more tasks → step 2.
6. All tasks done → final whole-branch review; re-grade; Critical/Important → ONE fix pass; Minor → ledger.
7. Review clean → final message, delete this plan's workspace, use projects:finishing-a-development-branch.

## Setup

Ensure the work happens in an isolated workspace: use
projects:using-git-worktrees to create one or verify the existing one.
Never start implementation on a main/master branch without your human
partner's explicit consent.

Conversation memory does not survive compaction, so track progress in a
ledger file, not only in todos: todos are a live view; the ledger is the
record. The workspace and ledger are shared with
projects:subagent-driven-development — same directory, same format — so
a plan can change executors mid-flight.

- Each plan owns a workspace: at skill start, run
  `bash ../subagent-driven-development/scripts/sdd-workspace PLAN_FILE` — it
  prints the plan's git-ignored directory
  (`<repo-root>/.superpowers/sdd/<plan-basename>/`), home to every
  artifact for THIS plan: ledger, briefs, review packages. Another plan's
  directory is never yours to read or write.
- Check for this plan's ledger, the SDD ledger
  (`.superpowers/sdd/<plan>/progress.md`, not planning-with-files'
  `progress.md`). If its first line names your plan file, tasks with a
  `Task <N>: complete` line are DONE — do not redo them; resume at the
  first task without one. After compaction, trust the ledger and
  `git log` over your own recollection. A ledger whose first line names a
  different plan file is another plan's progress: leave it and start your
  own, fresh.
- Create the ledger with its identity as the first line:
  `# SDD ledger — plan: <plan file path>`.
- `git clean -fdx` will destroy the workspace (it's git-ignored scratch);
  if that happens, recover from `git log`.

Read the plan once, note its context and Global Constraints, and create a
todo per task. If the plan names a Spec, read that too: conflicts inside
the plan resolve against it. A plan with no reachable spec gets a ledger
note saying so — rulings made without one are provisional.

**REQUIRED SUB-SKILL:** load projects:test-driven-development now,
before Task 1. It governs every step of every task below; a plan whose
steps already say "write the failing test first" does not exempt you
from reading it.

Before Task 1, scan the plan for conflicts between tasks. The plan's
Interfaces blocks tell you where to look: for every task that consumes
what an earlier task produces, one ledger row — the two tasks, what one
produces against what the other consumes, and what you found. Tasks that
share nothing get no row; a plan whose tasks share nothing gets the single
line `Pre-flight: no shared interfaces`. Rule on each conflict a row
surfaces with the spec as the binding authority, record the ruling beside
its row, and start Task 1. Each task's own text is checked when you read
its brief, not here.

## The Task Loop

Everything you print stays resident in your context. Redirect long test
output to a file in the workspace and read its tail; read a brief, not
the whole plan.

### 1. Take the task

- Run this skill's `bash scripts/task-start PLAN_FILE N`. It prints the brief
  path and BASE (the commit the task's range is cut from) in one call.
  Read the brief for every task, including ones you remember: the brief
  has the exact values, signatures, and test cases.
- Mark the task's todo in_progress.

Bookkeeping rides along with work — a ledger append in the same call as
the commit, never in a call of its own.

### 2. Work the steps

The plan's steps are already in RED-GREEN order; follow them in that
order under projects:test-driven-development. A test step's code is
written first and run first. Watching it fail is a step — a test that
passes before the implementation exists is a finding about the test.

Every step that runs a command has an `Expected:` line. Run the command,
read its output, and compare. Three outcomes:

- **Matches.** Next step.
- **The code is wrong.** Use projects:systematic-debugging. Find the
  cause; never patch the symptom to make the step's output match.
- **The plan is wrong** — a step contradicts the spec, an interface from an
  earlier task doesn't match what this task consumes, a command that
  cannot work. Rule on the smallest change that satisfies the spec, ledger
  it as `Task <N>: Ruling: <finding> — <what you decided and why>`, and
  continue. Later tasks that touch the same interface read the ruling
  from the ledger.

Commit as the plan's commit steps say. A task that spans several commits
is fine; BASE is what the review range is cut from, never `HEAD~1`.

### 3. The completion contract

Before a task's ledger line, all of the following are true, with evidence
in this session — not inferred from the diff looking right:

- Every test the brief names exists and ran in this task, and you read
  the output.
- The final test run for the task passed — `task-done` is that run, and
  it writes the command and result into the ledger line.
- Every `Expected:` line in the brief was compared against real output.
- Every deviation from the brief has a `Ruling:` line in the ledger.

**REQUIRED SUB-SKILL:** projects:verification-before-completion governs
the claim. If any item is missing, the task is not complete: finish it.

### 4. Complete the task

Run this skill's `bash scripts/task-done PLAN_FILE N BASE -- <test command>`
with the test command the brief names for the whole task. It runs the
tests, keeps the full output in the workspace, prints the tail, and — only
if they pass — appends the completion line to the ledger:

`Task <N>: complete (commits <base7>..<head7>, tests: <command> → <result>)`

A failing run records nothing; the task is not complete. When it records,
mark the todo complete and take the next task.

## Final Review

Run `bash ../subagent-driven-development/scripts/review-package PLAN_FILE MERGE_BASE HEAD`
(MERGE_BASE = the commit the branch started from, e.g.
`git merge-base main HEAD`) and review from the file it prints.

**With a subagent tool:** dispatch the reviewer on the most capable
available model, specified explicitly (an omitted model inherits the
session's), using projects:requesting-code-review's
[code-reviewer.md](../requesting-code-review/code-reviewer.md), with the
package path, the plan and spec paths, the plan's Review Focus section
verbatim if it has one, and a pointer to the ledger's `Ruling:` lines so
it can weigh the calls you made. This is the one fresh context the run
buys: do not skip it, and do not replace it with your own read of the diff.

**Without a subagent tool:** read code-reviewer.md and perform that review
yourself against the package, as a separate pass after the last task's
ledger line. Write `Final review: self-review (no subagent tool)` to the
ledger, and say so in your final message: a self-review by the author is
weaker than a fresh reviewer, and your human partner decides whether that
is enough before merge.

Sort the findings before you act on any of them. The reviewer's severity
labels are advice; the gate is yours. Every line in its "Declined to
judge" list is a ruling you make and ledger — `Final: Ruling: <behavior
the reviewer set aside> — <what a reasonable person using this software
gets, and why that stands or why it is now a finding> — <cost if wrong>`.
Re-grade first, by effect: a finding's grade is what a reasonable person
using this software gets if it ships, not whether the spec names the
input that triggers it. Then:

- **Critical and Important** enter the fix pass.
- **Minor** goes to the ledger as `Final: minor (deferred): <one-liner>`
  and to your final message under "Deferred minors". Minors never enter
  the fix pass, and never become rulings.

Fix the Critical and Important findings yourself in ONE pass. Each fix is
verified by TDD: write the test that reproduces the finding, watch it
fail, make it pass, then run the whole suite. Record each in the ledger as
`Final: fixed <finding> — <test name> RED→GREEN, suite <N>/<N>`. A fix
without a test that failed first is not verified; a suite that is not
green means the pass is not over. Do not dispatch a re-review: the
failing-first tests and the green suite are the verification.

A finding you decide not to fix is a ruling — `Final: Ruling: <finding> —
<why the code stands> — <cost if wrong>` — and reaches your human partner
in the rulings list. There is no second fix pass.

## Finish

Before you delete anything, collect every ledger line containing
`Ruling:` into your final message under "Rulings I made", in the order you
made them, each with what it costs if wrong, and every `minor (deferred)`
line under "Deferred minors". Both lists are exhaustive: your final
message is the only place these reach your human partner.

When the final review is clean and its fixes are committed, delete this
plan's workspace directory — the git history is the record now. Sibling
directories belong to other plans; leave them alone.

Use projects:finishing-a-development-branch.

A full worked run (pre-flight, a ruling, completion lines, final-review
fix, final message) — read when unsure of the output shape:
[references/example-workflow.md](references/example-workflow.md).

## Common Rationalizations

| Excuse | Reality |
|--------|---------|
| "I remember what Task N says" | You remember a summary. Read the brief. |
| "The plan's code is right, skip watching the test fail" | A test you never saw fail proves nothing. |
| "I'll run the full suite at the end instead of per step" | Per-step runs show which step broke it; the end-of-task run is the contract. |
| "The plan is wrong here, I'll just do the right thing" | Do it and ledger the ruling. |
| "I'll write the ledger lines after a few tasks" | Compaction won't wait. One line per task, with the commit. |
| "Let me check in before the next task" | Only the four stops stop you. |
| "I read my own diff; the final reviewer is redundant" | Same author, same blind spots. |
| "Tests should pass, the change was trivial" | "Should" is not evidence. Run it, read it. |
| "Inline is cheap, I'll skip the final review too" | One whole-branch review is the floor. |
| "The reviewer said Minor, so it's Minor" | Grade what the person gets. Re-grade, then gate. |
| "The fix is obvious, no need for a failing test first" | Without it you have a diff and a hope. |
| "I'll fix the minors too while I'm in there" | Ledger them; your partner decides. |
