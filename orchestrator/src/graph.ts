import { Command, END, START, StateGraph, StateSchema, interrupt, type BaseCheckpointSaver } from "@langchain/langgraph";
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import * as z from "zod";
import { paths, settings } from "./config.ts";

export const Task = z.object({
  title: z.string(),
  brief: z.string().describe("What to change and why, naming the files"),
  verify: z.string().describe("Shell command that exits 0 only when this task works, e.g. one test file"),
});
export const Plan = z.object({
  title: z.string(),
  markdown: z.string().describe("The full plan document"),
  tasks: z.array(Task).min(1),
});
export const Review = z.object({
  approved: z.boolean(),
  findings: z.array(z.string()).describe("Issues that must be fixed before this is done"),
});
export type Task = z.infer<typeof Task>;
export type Plan = z.infer<typeof Plan>;
export type Review = z.infer<typeof Review>;
export type Answer = { question: string; answer: string };

/** What the graph calls out to; workers.ts backs these with models, tests with fakes. */
export interface Deps {
  root: string;
  brainstorm(input: { request: string; answers: Answer[]; feedback: string | null }): Promise<{
    question: string | null;
    topic: string | null;
    spec: string | null;
  }>;
  plan(input: { spec: string; feedback: string | null }): Promise<Plan>;
  implement(input: { plan: Plan; task: Task }): Promise<string>;
  debug(input: { task: Task; failure: string }): Promise<string>;
  review(input: { plan: Plan }): Promise<Review>;
  /** Runs a command the user already approved as part of the plan. */
  shell(command: string): Promise<{ ok: boolean; output: string }>;
}

const State = new StateSchema({
  request: z.string(),
  answers: z.array(z.object({ question: z.string(), answer: z.string() })).default([]),
  question: z.string().nullable().default(null),
  feedback: z.string().nullable().default(null),
  spec: z.string().nullable().default(null),
  specFile: z.string().nullable().default(null),
  plan: Plan.nullable().default(null),
  planFile: z.string().nullable().default(null),
  taskIndex: z.number().default(0),
  attempts: z.number().default(0),
  failure: z.string().nullable().default(null),
  reviewRounds: z.number().default(0),
  summary: z.string().nullable().default(null),
  outcome: z.enum(["done", "stopped"]).nullable().default(null),
});

const FIX = "Address review findings";
const REPAIR = "Fix checks that a later task broke";
/** Every planned task's command, so a fix can't break earlier work. */
const allChecks = (plan: Plan) => [...new Set(plan.tasks.filter((t) => t.title !== FIX && t.title !== REPAIR).map((t) => t.verify))].join(" && ");
const today = () => new Date().toISOString().slice(0, 10);
const slug = (s: string) => s.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");

/**
 * The contract's workflow as a graph: brainstorm (asking one question at a time) -> approve spec -> plan ->
 * approve plan -> implement and verify each task (debug on failure) -> review. It ends only on an approved
 * review or when a cap in config/config.json is hit, so no run can claim done with a failing check.
 */
export function buildGraph(deps: Deps, checkpointer: BaseCheckpointSaver) {
  const save = (dir: string, name: string, text: string) => {
    mkdirSync(join(deps.root, dir), { recursive: true });
    writeFileSync(join(deps.root, dir, name), text);
    return join(dir, name);
  };
  // Resume with true to go on, or with text to send the step back with it as feedback.
  const approval = (file: string | null, next: string, back: string) => {
    const reply = interrupt({ kind: "approve", file });
    return reply === true ? new Command({ goto: next }) : new Command({ goto: back, update: { feedback: String(reply) } });
  };
  const current = (s: { plan: Plan | null; taskIndex: number }) => s.plan!.tasks[s.taskIndex];

  return new StateGraph(State)
    .addNode("brainstorm", async (s) => {
      const r = await deps.brainstorm({ request: s.request, answers: s.answers, feedback: s.feedback });
      if (!r.spec) return { question: r.question ?? "What should this change do?" };
      const specFile = save(paths.specs, `${today()}-${slug(r.topic ?? s.request)}-design.md`, r.spec);
      return { question: null, feedback: null, spec: r.spec, specFile };
    })
    // Asking lives in its own node: a resumed node re-runs from its start, and this one has no model call to repeat.
    .addNode("ask", (s) => {
      const answer = String(interrupt({ kind: "question", text: s.question }));
      return { answers: [...s.answers, { question: s.question!, answer }], question: null };
    })
    .addNode("approveSpec", (s) => approval(s.specFile, "writePlan", "brainstorm"), { ends: ["writePlan", "brainstorm"] })
    .addNode("writePlan", async (s) => {
      const plan = await deps.plan({ spec: s.spec!, feedback: s.feedback });
      const planFile = save(paths.plans, `${today()}-${slug(plan.title)}.md`, plan.markdown);
      return { plan, planFile, feedback: null, taskIndex: 0, attempts: 0 };
    })
    .addNode("approvePlan", (s) => approval(s.planFile, "implement", "writePlan"), { ends: ["implement", "writePlan"] })
    .addNode("implement", async (s) => ({ summary: await deps.implement({ plan: s.plan!, task: current(s) }) }))
    // verification-before-completion as code: the task's own command decides, not the model's claim.
    .addNode("verify", async (s) => {
      const r = await deps.shell(current(s).verify);
      return r.ok ? { taskIndex: s.taskIndex + 1, attempts: 0, failure: null } : { attempts: s.attempts + 1, failure: r.output };
    })
    .addNode("debug", async (s) => ({ summary: await deps.debug({ task: current(s), failure: s.failure! }) }))
    // A later task can break an earlier one, so every check runs again before the review.
    .addNode("checkAll", async (s) => {
      const verify = allChecks(s.plan!);
      const r = await deps.shell(verify);
      if (r.ok) return {};
      const repair = { title: REPAIR, brief: `\`${verify}\` fails:\n${r.output}`, verify };
      return { plan: { ...s.plan!, tasks: [...s.plan!.tasks, repair] } };
    })
    .addNode("review", async (s) => {
      const review = await deps.review({ plan: s.plan! });
      if (review.approved) return { outcome: "done" as const };
      const findings = review.findings.join("\n");
      if (s.reviewRounds >= settings.maxReviewRounds) return { outcome: "stopped" as const, failure: findings };
      // Findings become one more task, checked by every planned task's command.
      const fix = { title: FIX, brief: findings, verify: allChecks(s.plan!) };
      return { reviewRounds: s.reviewRounds + 1, plan: { ...s.plan!, tasks: [...s.plan!.tasks, fix] } };
    })
    .addNode("stop", () => ({ outcome: "stopped" as const }))
    .addEdge(START, "brainstorm")
    .addConditionalEdges("brainstorm", (s) => (s.question ? "ask" : "approveSpec"))
    .addEdge("ask", "brainstorm")
    .addEdge("writePlan", "approvePlan")
    .addEdge("implement", "verify")
    .addConditionalEdges("verify", (s) =>
      s.failure === null
        ? s.taskIndex < s.plan!.tasks.length ? "implement" : "checkAll"
        : s.attempts >= settings.maxAttempts ? "stop" : "debug",
    )
    .addEdge("debug", "verify")
    .addConditionalEdges("checkAll", (s) => (s.taskIndex < s.plan!.tasks.length ? "implement" : "review"))
    .addConditionalEdges("review", (s) => (s.outcome ? END : "implement"))
    .addEdge("stop", END)
    .compile({ checkpointer });
}
