#!/usr/bin/env node
// Run from the project to work on: node <clone>/orchestrator/src/cli.ts "<request>"   (resume: --thread <id>)
// --auto runs unattended (schedules, scripts): it answers the first question with settings.autoAnswer (a second stops
// the run), approves the spec and plan, and declines every command a model asks to run mid-step, but runs the plan's
// checks unasked: those commands, and the code they test, are model-written, so run --auto only in a throwaway checkout
// or container.
import { Command } from "@langchain/langgraph";
import { SqliteSaver } from "@langchain/langgraph-checkpoint-sqlite";
import { randomUUID } from "node:crypto";
import { existsSync, mkdirSync, writeFileSync } from "node:fs";
import { dirname, join, resolve } from "node:path";
import { createInterface } from "node:readline/promises";
import { parseArgs } from "node:util";
import { paths, settings } from "./config.ts";
import { buildGraph } from "./graph.ts";
import { inside, plain, quote, shown } from "./tools.ts";
import { modelDeps } from "./workers.ts";

const { values: opts, positionals } = parseArgs({
  allowPositionals: true,
  options: { thread: { type: "string" }, model: { type: "string" }, root: { type: "string" }, auto: { type: "boolean" } },
});
if (!opts.thread && !positionals.length) {
  console.error('usage: cli.ts "<request>" [--model claude-code:name | provider:name] [--root dir] [--auto] | cli.ts --thread <id> [--root dir] [--model name] [--auto]');
  process.exit(2);
}

const root = resolve(opts.root ?? process.cwd());
// A repo can commit .planning (or its .gitignore) as a symlink: refuse one that leads out of the root.
let db: string, ignore: string;
try {
  db = inside(root, join(paths.planning, settings.checkpointFile));
  ignore = inside(root, join(paths.planning, ".gitignore"));
} catch {
  console.error(`Refusing: ${paths.planning} leads outside ${root}`);
  process.exit(1);
}
mkdirSync(dirname(db), { recursive: true });
// Keeps run progress out of git: out of the clean-tree check and out of each task's commit.
if (!existsSync(ignore)) writeFileSync(ignore, "*\n");
if (opts.auto) console.error("--auto: the plan's check commands and the code they test are written by the model and run without asking; use a throwaway checkout or container.");
const rl = createInterface({ input: process.stdin, output: process.stdout });
// readline takes Ctrl+C from the terminal; pass it on so the run stops.
rl.on("SIGINT", () => process.kill(process.pid, "SIGINT"));
// Piped answers wait in the iterator's queue, so one sent before its question is asked is not dropped. A terminal keeps
// rl.question: it redraws the question while a person edits, and an Enter pressed while no question is shown answers nothing.
const lines = process.stdin.isTTY ? null : rl[Symbol.asyncIterator]();
const ask = async (q: string) => {
  if (!lines) return rl.question(q);
  process.stdout.write(q);
  const line = await lines.next();
  if (line.done) throw new Error("input ended before an answer");
  return line.value;
};
const approve = async (command: string) =>
  // JSON.stringify shows control characters, so a command cannot redraw the prompt.
  opts.auto ? (console.log(`Declined ${shown(command)} (--auto)`), false) : /^y(es)?$/i.test((await ask(`Run ${shown(command)}? [y/N] `)).trim());
const saver = SqliteSaver.fromConnString(db);
const graph = buildGraph(modelDeps({ root, model: opts.model ?? settings.model, approve }), saver);

const thread = opts.thread ?? randomUUID();
const config = { configurable: { thread_id: thread }, recursionLimit: settings.recursionLimit };
if (opts.thread && !(await saver.getTuple(config))) {
  console.error(`No run with id ${thread} in ${db}`);
  process.exit(1);
}
// The flags a resume needs to find the same run: another --root has another checkpoint file, another --model another worker.
const hint = `--thread ${thread} --root ${quote(root)}${opts.model ? ` --model ${quote(opts.model)}` : ""}`;
console.log(`Thread ${thread}; stop any time and resume with ${hint}`);

type Pending = { kind: "question"; text: string } | { kind: "approve"; file: string } | { kind: "finish"; branch: string; base: string };
// Seeded from the saved answers, so a resumed --auto run still gives only one.
let autoAnswered = !!opts.thread && (await graph.getState(config)).values.answers.some((a: { answer: string }) => a.answer === settings.autoAnswer);
const reply = async (p: Pending): Promise<string | boolean> => {
  // finishing-a-development-branch's Step 4 menu; a detached start has no branch to merge back to, so no option 1.
  if (p.kind === "finish") {
    if (opts.auto) return (console.log("Kept the branch (--auto)"), "3");
    const merge = p.base ? `1. Merge back to ${p.base} locally\n` : "";
    return (await ask(`\nImplementation complete. What would you like to do?\n\n${merge}2. Push and create a Pull Request\n3. Keep the branch as-is (I'll handle it later)\n\nWhich option? `)).trim();
  }
  if (opts.auto) {
    // One auto answer settles the design; a model that still asks would loop to the step cap.
    if (p.kind === "question" && autoAnswered) throw new Error(`The model asked again in --auto after: ${settings.autoAnswer}`);
    autoAnswered ||= p.kind === "question";
    console.log(p.kind === "question" ? `\n${plain(p.text)}\n> ${settings.autoAnswer}` : `Approved ${p.file} (--auto)`);
    return p.kind === "question" ? settings.autoAnswer : true;
  }
  if (p.kind === "question") return ask(`\n${plain(p.text)}\n> `);
  const a = (await ask(`\nReview ${p.file}. Type y to approve, or what to change: `)).trim();
  return /^y(es)?$/i.test(a) || a || reply(p);
};

let input: Parameters<typeof graph.stream>[0] = opts.thread ? null : { request: positionals.join(" ") };
// LangGraph counts recursionLimit per stream, and every reply starts a new one; an unattended (--auto) run counts its steps across them.
const first = (await graph.getState(config)).metadata?.step ?? -1;
try {
  for (;;) {
    let pending: Pending | undefined;
    for await (const chunk of await graph.stream(input, { ...config, streamMode: "updates" })) {
      for (const [node, update] of Object.entries(chunk)) {
        if (node === "__interrupt__") pending = (update as { value: Pending }[])[0]!.value;
        else console.log(`• ${node}`);
        // Debug may add a file the approved plan leaves out, so its report is shown even when the run then passes.
        // Each line is marked: baseline/summarize.py reads "Done:", "Stopped:" and indented token lines as the run's own.
        if (node === "debug") console.log(plain((update as { tried: string[] }).tried.at(-1)!).replace(/^/gm, "  | "));
      }
    }
    if (!pending) break;
    if (opts.auto && (await graph.getState(config)).metadata!.step - first > settings.recursionLimit) throw new Error(`Recursion limit of ${settings.recursionLimit} reached across replies`);
    input = new Command({ resume: await reply(pending) });
  }
} catch (e) {
  // Every finished step is checkpointed, so a resume re-runs only the one that failed.
  console.error(`Stopped: ${e instanceof Error ? e.message : String(e)}\nResume with ${hint}`);
  process.exit(1);
}
rl.close();

const { values: end } = await graph.getState(config);
process.exitCode = end.outcome === "done" ? 0 : 1;
console.log(end.outcome === "done" ? "Done: every check passed and the review approved." : `Stopped: ${plain(end.failure ?? "see the last step")}`);
if (end.finished) console.log(plain(end.finished));
else if (end.branch) console.log(`The work so far is on branch ${plain(end.branch)}.`);
if (end.minor.length) console.log(`Minor review findings, not fixed:\n${end.minor.map((m: string) => `- ${plain(m)}`).join("\n")}`);
if (end.observations.length) console.log(`Logged ${end.observations.length} task-observer observation(s):\n${plain(end.observations.join("\n"))}`);
// A run that reached an outcome has nothing to resume, so its checkpoints go; a thrown error keeps them for --thread.
await saver.deleteThread(thread);
