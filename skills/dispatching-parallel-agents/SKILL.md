---
name: dispatching-parallel-agents
description: Use when facing 2+ independent tasks that can be worked on without shared state or sequential dependencies, including writing briefs for agents to run in parallel; not for executing an implementation plan (projects:subagent-driven-development)
---

# Dispatching Parallel Agents

**Core principle:** Dispatch one agent per independent problem domain and let them work concurrently.

## Rules

1. Each agent gets exactly the context you construct for it, never your session's context or history; this keeps them focused and preserves your own context for coordination.
2. Are the problems related (fixing one might fix others)? Have a single agent (or yourself) investigate them together first.
3. Independent, but they share state (edit the same files, use the same resources) and would interfere? Dispatch sequential agents.
4. Independent and parallel-safe? Dispatch in parallel. Good fits: 3+ test files failing with different root causes; subsystems broken independently; each problem understandable without the others.
5. Don't dispatch in parallel for exploratory debugging (you don't know what's broken yet) or when understanding requires seeing the full system state.
6. Cap how many agents run at once (about 10; seen once: ~25 background agents hit the account's rate limit and were killed mid-task). Dispatch the rest in waves as earlier ones finish. When the remaining usage is unknown, start with 2-3 and widen only after one finishes.

## Method

1. **Identify independent domains.** Group failures by what's broken (e.g. tool approval flow, batch completion, abort), so fixing one can't affect another.
2. **Write focused agent tasks.** Each gets a specific scope (one test file or subsystem), a clear goal (make these tests pass), constraints (don't change other code), and expected output (summary of what it found and fixed). A good prompt is:
   - **Focused:** one problem domain ("Fix agent-tool-abort.test.ts", not "Fix all the tests").
   - **Self-contained:** paste the error messages and test names; the agent doesn't know where to look.
   - **Constrained:** e.g. "Do NOT change production code" or "Fix tests only", or it may refactor everything.
   - **Isolated:** an agent that runs the project's scripts or hooks runs them with the project's settings unset and HOME and caches in a temp folder: `env -i HOME="$(mktemp -d)" PATH="$PATH" <command>` (or through the project's test harness); a temp HOME alone leaves inherited settings such as `PWF_OBSERVE_ROOT` pointing at live state. Run installs before it, and add back by name only what the command needs (a proxy and its CA file, a toolchain's home, Git Bash's `MSYS` and Windows' `SYSTEMROOT`), never a `PWF_*` setting; "don't edit files" does not stop a script from writing the live state its environment points at.
   - **Restartable:** the agent writes its work to disk as it goes, so one killed by a rate limit resumes from what is there instead of starting over.
   - **Specific about output:** ask for the root cause and the changes, not just "fix it".

   ```markdown
   Fix the 3 failing tests in src/agents/agent-tool-abort.test.ts:

   1. "should abort tool with partial output capture" - expects 'interrupted at' in message
   2. "should handle mixed completed and aborted tools" - fast tool aborted instead of completed
   3. "should properly track pendingToolCount" - expects 3 results but gets 0

   These are timing/race condition issues. Read the test file, identify the root cause
   (timing issue or actual bug), then fix by replacing arbitrary timeouts with event-based
   waiting, fixing bugs in the abort implementation, or adjusting expectations if behavior changed.

   Do NOT just increase timeouts - find the real issue.

   Return: Summary of what you found and what you fixed.
   ```

3. **Dispatch in parallel.** Before the first dispatch, read `../using-superpowers/references/<harness>-tools.md` (Cursor has none). Issue each wave's dispatches (Rule 6) in the same response; multiple calls in one response run in parallel, one per response runs sequentially.

   ```text
   Subagent (general-purpose): "Fix agent-tool-abort.test.ts failures"
   Subagent (general-purpose): "Fix batch-completion-behavior.test.ts failures"
   Subagent (general-purpose): "Fix tool-approval-race-conditions.test.ts failures"
   ```

4. **Review and integrate.** Read each summary; check whether agents edited the same code; run the full suite; spot-check, since agents can make systematic errors; then integrate.

## Check

Before you integrate: you read each summary, checked whether agents edited the same code, ran the full suite, and spot-checked for systematic errors.

Before you dispatch: every agent that runs project scripts has that isolated environment, and no more agents than Rule 6's cap are running.
