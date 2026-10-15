# Standalone orchestrator on TypeScript, LangChain.js and LangGraph.js

## Intent

The owner wants the workflow built and orchestrated with TypeScript on Node.js,
LangChain.js and LangGraph.js, using "the best and most efficient methods".

## Decisions (made on the owner's behalf)

- **Add, don't replace.** The plugin keeps working in Claude Code, Codex and
  Cursor, which run their own agent loop. `orchestrator/` is a second runner
  for the same workflow, where LangGraph owns the loop.
- **Skills stay the single source.** Each step's system prompt is read at run
  time from `skills/`; `orchestrator.prompts` in `config/config.json` maps
  steps to skill files. No rule text is copied.
- **The contract becomes a graph.** brainstorm ⇄ ask → approve spec → write
  plan → approve plan → (implement → verify → debug on failure) per task →
  review. Edges enforce the order instead of prose asking the model to.
- **Verification is code.** Each planned task carries a `verify` command; the
  graph runs it and moves on only when it exits 0. Review findings become one
  more task, checked by every planned task's command.
- **Stop gate = the graph shape.** It reaches the end only on an approved
  review, or stops at `maxAttempts` / `maxReviewRounds`. `recursionLimit`
  bounds any run.
- **Durable state = a checkpointer.** `SqliteSaver` at
  `.planning/orchestrator.sqlite` in the target project saves state after every
  step; `--thread <id>` resumes. Specs and plans are still saved under
  `paths.specs` / `paths.plans`.
- **Human in the loop = `interrupt()`.** Questions and spec/plan approvals
  pause the graph durably. Every command the model wants to run asks the
  user first. Verify commands don't ask, because the user approved them in
  the plan.
- **Models through LangChain.** `createAgent` with `provider:model` strings;
  the default is in config, and `--model` switches (e.g. Ollama).
- **No build step.** Node 22.18+ runs `.ts` directly (type stripping); `tsc`
  only typechecks. Tests use fake steps, so CI needs no API key.

## Not now

- Porting the planning-with-files shell/Python scripts; the plugin still needs
  them in the three tools.
- Parallel task workers (`Send`): planned tasks usually depend on each other.
- Commits per task and tracing setup (LangSmith works through its own env vars).
