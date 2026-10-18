import { Command, MemorySaver } from "@langchain/langgraph";
import { SqliteSaver } from "@langchain/langgraph-checkpoint-sqlite";
import { execFileSync, execSync, spawn, spawnSync } from "node:child_process";
import { mkdirSync, mkdtempSync, readFileSync, readdirSync, symlinkSync, writeFileSync } from "node:fs";
import { createServer } from "node:http";
import type { AddressInfo } from "node:net";
import { tmpdir } from "node:os";
import { basename, dirname, join } from "node:path";
import { expect, test, vi } from "vitest";
import * as z from "zod";
import { parseSettings, paths, repo, settings, skillNames, type Step } from "../src/config.ts";
import { allChecks, buildGraph, slug, Task, type Deps, type Observation } from "../src/graph.ts";
import { changes, inside, observationFile, shell, writeObservation } from "../src/tools.ts";
import { claudeCodeArgs, claudeCodeEnv, modelDeps, usage } from "../src/workers.ts";

type Shell = Deps["shell"];
/** check-1 and check-2 joined the way every task's check runs before the review. */
const J = "(check-1\n) && (check-2\n)";

/** The file-name format docs/README.md gives a folder, e.g. `YYYY-MM-DD-<topic>-design.md`, as a regex. */
function documentedName(folder: "specs" | "plans") {
  const row = readFileSync(new URL("../../docs/README.md", import.meta.url), "utf8").match(new RegExp(`^\\| \`${folder}/\`.*\\| \`([^\`]+)\``, "m"));
  const format = row![1].replace(/[.]/g, "\\.").replace("YYYY-MM-DD", "\\d{4}-\\d\\d-\\d\\d").replace(/<[^>]+>/g, "[a-z0-9-]+");
  return new RegExp(`^${format}$`);
}
const cleanRepo: Shell = async (c) => ({ ok: true, output: c === "git rev-parse HEAD" ? "base-sha\n" : "" });

// Git commands go to `git` (logged in `gits`) so `calls` shows only the workflow's own steps and checks.
function setup(overrides: Partial<Deps> = {}, git: Shell = cleanRepo) {
  const calls: string[] = [];
  const gits: string[] = [];
  const observed: Parameters<Deps["observe"]>[0][] = [];
  const deps: Deps = {
    root: mkdtempSync(join(tmpdir(), "orchestrator-")),
    brainstorm: async ({ answers, feedback }) => {
      calls.push("brainstorm");
      return answers.length
        ? { question: null, topic: "Dark mode", spec: `spec ${feedback ?? ""}`, notes: null, design: null }
        : { question: "Which pages?", topic: null, spec: null, notes: null, design: null };
    },
    plan: async () => {
      calls.push("plan");
      return { title: "Dark mode", markdown: "plan", constraints: "", tasks: [{ title: "t1", brief: "b1", verify: "check-1" }, { title: "t2", brief: "b2", verify: "check-2" }] };
    },
    implement: async ({ task }) => (calls.push(`implement ${task.title}`), "ok"),
    debug: async () => (calls.push("debug"), "fixed"),
    review: async () => (calls.push("review"), { findings: [] }),
    shell: async (command) => (calls.push(`shell ${command}`), { ok: true, output: "" }),
    observe: async (input) => (observed.push(input), []),
    ...overrides,
  };
  const checks = deps.shell;
  deps.shell = (c, seconds) => (c.startsWith("git ") ? (gits.push(c), git(c)) : checks(c, seconds));
  const graph = buildGraph(deps, new MemorySaver());
  const config = { configurable: { thread_id: "t" }, recursionLimit: settings.recursionLimit };
  type Paused = { __interrupt__?: { value: unknown }[] };
  const step = async (input: unknown) => ((await graph.invoke(input as never, config)) as Paused).__interrupt__?.[0]?.value;
  // Answers the one question and approves the spec and the plan.
  const toApprovedPlan = async () => {
    await step({ request: "add dark mode" });
    await step(new Command({ resume: "all" }));
    await step(new Command({ resume: true }));
    return step(new Command({ resume: true }));
  };
  const outcome = async () => (await graph.getState(config)).values;
  const pending = async () => (await graph.getState(config)).next;
  return { deps, calls, gits, observed, step, toApprovedPlan, outcome, pending };
}

test("asks, waits for both approvals, runs and checks every task, and ends on an approved review", async () => {
  const { deps, calls, step, outcome } = setup();
  expect(await step({ request: "add dark mode" })).toEqual({ kind: "question", text: "Which pages?" });
  expect(await step(new Command({ resume: "all" }))).toMatchObject({ kind: "approve" });
  expect(await step(new Command({ resume: "cover settings too" }))).toMatchObject({ kind: "approve" });
  expect(await step(new Command({ resume: true }))).toMatchObject({ kind: "approve", file: expect.stringContaining(paths.plans) });
  expect(await step(new Command({ resume: true }))).toBeUndefined();

  expect((await outcome()).outcome).toBe("done");
  expect((await outcome()).spec).toBe("spec cover settings too");
  expect(calls).toEqual(["brainstorm", "brainstorm", "brainstorm", "plan", "implement t1", "shell check-1", "implement t2", "shell check-2", `shell ${J}`, "review"]);
  expect(readdirSync(join(deps.root, paths.specs))).toEqual([expect.stringMatching(documentedName("specs"))]);
  expect(readdirSync(join(deps.root, paths.plans))).toEqual([expect.stringMatching(documentedName("plans"))]);
});

test("stops, never reviewing, when a task's check keeps failing", async () => {
  const { calls, toApprovedPlan, outcome } = setup({ shell: async () => ({ ok: false, output: "1 failed" }) });
  expect(await toApprovedPlan()).toBeUndefined();
  expect(await outcome()).toMatchObject({ outcome: "stopped", failure: "1 failed" });
  expect(calls.filter((c) => c === "debug")).toHaveLength(settings.maxAttempts - 1);
  expect(calls).not.toContain("review");
});

test("turns review findings into a fix task checked by every planned task's command", async () => {
  let rounds = 0;
  const { calls, toApprovedPlan, outcome } = setup({
    review: async () => (rounds++ ? { findings: [] } : { findings: [{ severity: "important", issue: "rename x" }] }),
  });
  await toApprovedPlan();
  expect((await outcome()).outcome).toBe("done");
  // Every check before the first review, the fix task, then its check: the same command, so it runs once.
  expect(calls.slice(-3)).toEqual([`shell ${J}`, "implement Address review findings", `shell ${J}`]);
});

test("stops when review keeps finding problems", async () => {
  const { calls, toApprovedPlan, outcome } = setup({ review: async () => ({ findings: [{ severity: "important", issue: "still wrong" }] }) });
  await toApprovedPlan();
  expect(await outcome()).toMatchObject({ outcome: "stopped", failure: "still wrong" });
  expect(calls.filter((c) => c === "implement Address review findings")).toHaveLength(settings.maxReviewRounds);
});

test("each brainstorm round gets the notes the previous round wrote", async () => {
  const seen: (string | null)[] = [];
  const { step } = setup({
    brainstorm: async ({ answers, notes }) => {
      seen.push(notes);
      return answers.length
        ? { question: null, topic: "Dark mode", spec: "spec", notes: null, design: null }
        : { question: "Which pages?", topic: null, spec: null, notes: "uses React", design: null };
    },
  });
  await step({ request: "add dark mode" });
  await step(new Command({ resume: "all" }));
  expect(seen).toEqual([null, "uses React"]);
});

test("a brainstorm round that returns no notes leaves the earlier ones for the next round", async () => {
  const seen: (string | null)[] = [];
  const { step } = setup({
    brainstorm: async ({ answers, notes }) => {
      seen.push(notes);
      return answers.length
        ? { question: null, topic: "Dark mode", spec: "spec", notes: null, design: null }
        : { question: "Which pages?", topic: null, spec: null, notes: "uses React", design: null };
    },
  });
  await step({ request: "add dark mode" });
  await step(new Command({ resume: "all" }));
  await step(new Command({ resume: "also the header" })); // spec feedback: a third round
  expect(seen).toEqual([null, "uses React", "uses React"]);
});

test("a request with no Latin letters still saves a spec and a plan under documented names", async () => {
  const { deps, toApprovedPlan } = setup({
    brainstorm: async ({ answers }) =>
      answers.length
        ? { question: null, topic: "ダークモード", spec: "spec", notes: null, design: null }
        : { question: "どのページ?", topic: null, spec: null, notes: null, design: null },
    plan: async () => ({ title: "ダークモード", markdown: "plan", constraints: "", tasks: [{ title: "t1", brief: "b1", verify: "check-1" }] }),
  });
  await toApprovedPlan();
  expect(readdirSync(join(deps.root, paths.specs))).toEqual([expect.stringMatching(documentedName("specs"))]);
  expect(readdirSync(join(deps.root, paths.plans))).toEqual([expect.stringMatching(documentedName("plans"))]);
});

test("the cli creates the planning folder's .gitignore and keeps an existing one", () => {
  const root = mkdtempSync(join(tmpdir(), "cli-")); // not a git repo, so the run stops at its first step
  mkdirSync(join(root, paths.planning));
  writeFileSync(join(root, paths.planning, ".gitignore"), "*\n!keep.md\n");
  expect(spawnSync("node", [new URL("../src/cli.ts", import.meta.url).pathname, "--root", root, "--auto", "x"]).status).toBe(1);
  expect(readFileSync(join(root, paths.planning, ".gitignore"), "utf8")).toBe("*\n!keep.md\n");
  const fresh = mkdtempSync(join(tmpdir(), "cli-"));
  expect(spawnSync("node", [new URL("../src/cli.ts", import.meta.url).pathname, "--root", fresh, "--auto", "x"]).status).toBe(1);
  expect(readFileSync(join(fresh, paths.planning, ".gitignore"), "utf8")).toBe("*\n");
});

test("file tools refuse paths outside the workspace", () => {
  expect(inside("/work", "src/a.ts")).toBe("/work/src/a.ts");
  expect(() => inside("/work", "../etc/passwd")).toThrow(/outside the workspace/);
  expect(() => inside("/work", "/etc/passwd")).toThrow(/outside the workspace/);
});

test("file tools refuse a path that a symlink inside the workspace points outside", () => {
  const root = mkdtempSync(join(tmpdir(), "inside-"));
  symlinkSync(mkdtempSync(join(tmpdir(), "outside-")), join(root, "docs"));
  mkdirSync(join(root, "src"));
  expect(inside(root, "src/new/a.ts")).toBe(join(root, "src/new/a.ts"));
  expect(() => inside(root, "docs/escaped.txt")).toThrow(/outside the workspace/);
});

test("a timed-out command is stopped with everything it started", async () => {
  const started = Date.now();
  const r = await shell(tmpdir(), "sleep 30 & wait", 1);
  expect(Date.now() - started).toBeLessThan(5000);
  expect(r.ok).toBe(false);
  expect(r.output).toMatch(/timed out after 1s/);
}, 10000);

test("a claude-code step that hangs is stopped after stepTimeoutSeconds", async () => {
  const bin = mkdtempSync(join(tmpdir(), "bin-"));
  writeFileSync(join(bin, "claude"), "#!/bin/sh\nsleep 30 & wait\n", { mode: 0o755 });
  vi.stubEnv("PATH", `${bin}:${process.env.PATH}`);
  const saved = settings.stepTimeoutSeconds;
  settings.stepTimeoutSeconds = 1;
  try {
    const deps = modelDeps({ root: tmpdir(), model: "claude-code:any", approve: async () => false });
    const started = Date.now();
    await expect(deps.plan({ spec: "s", feedback: null })).rejects.toThrow(/timed out after 1s on plan/);
    expect(Date.now() - started).toBeLessThan(5000);
  } finally {
    settings.stepTimeoutSeconds = saved;
    vi.unstubAllEnvs();
  }
}, 10000);

const validPlan = { title: "T", markdown: "m", constraints: "", tasks: [{ title: "t", brief: "b", verify: "true" }] };
/** A fake `claude` on PATH: refuses the first `refusals` calls the way the safety filter does, then answers `answer`; `prompt` is the last one it got. */
function fakeClaude(refusals: number, answer: unknown = validPlan) {
  const bin = mkdtempSync(join(tmpdir(), "bin-"));
  const refused = { is_error: true, stop_reason: "refusal", result: "API Error: safeguards flagged this message", usage: {} };
  const ok = { is_error: false, stop_reason: "end_turn", result: "", structured_output: answer, usage: {}, total_cost_usd: 0 };
  writeFileSync(
    join(bin, "claude"),
    `#!/bin/sh\ncat > "$0.prompt"\necho call >> "$0.calls"\nif [ "$(wc -l < "$0.calls")" -le ${refusals} ]; then echo '${JSON.stringify(refused)}'; exit 1; fi\necho '${JSON.stringify(ok)}'\n`,
    { mode: 0o755 },
  );
  vi.stubEnv("PATH", `${bin}:${process.env.PATH}`);
  const calls = () => readFileSync(join(bin, "claude.calls"), "utf8").trim().split("\n").length;
  const prompt = () => readFileSync(join(bin, "claude.prompt"), "utf8");
  return { deps: modelDeps({ root: tmpdir(), model: "claude-code:any", approve: async () => false }), calls, prompt };
}

test("a claude-code step the model refuses is tried once more", async () => {
  try {
    const { deps, calls } = fakeClaude(1);
    await expect(deps.plan({ spec: "s", feedback: null })).resolves.toEqual(validPlan);
    expect(calls()).toBe(2);
  } finally {
    vi.unstubAllEnvs();
  }
});

test("a claude-code step refused twice fails with the refusal's reason", async () => {
  try {
    const { deps, calls } = fakeClaude(2);
    await expect(deps.plan({ spec: "s", feedback: null })).rejects.toThrow("claude refused plan: API Error: safeguards flagged this message");
    expect(calls()).toBe(2);
  } finally {
    vi.unstubAllEnvs();
  }
});

test("re-runs every check before the review and repairs one a later task broke", async () => {
  let broken = true;
  const { calls, toApprovedPlan, outcome } = setup({
    shell: async (command) => {
      calls.push(`shell ${command}`);
      // check-1 passed in its own task, then fails once every check runs together.
      if (command === J && broken) return (broken = false), { ok: false, output: "check-1 failed" };
      return { ok: true, output: "" };
    },
  });
  await toApprovedPlan();
  expect((await outcome()).outcome).toBe("done");
  expect(calls.slice(-5)).toEqual(["shell check-2", `shell ${J}`, "implement Fix checks that a later task broke", `shell ${J}`, "review"]);
  expect(calls.filter((c) => c === "review")).toHaveLength(1);
});

test("minor review findings end the run without a fix round and are kept for the report", async () => {
  const { calls, toApprovedPlan, outcome } = setup({ review: async () => (calls.push("review"), { findings: [{ severity: "minor", issue: "a blank line went missing" }] }) });
  await toApprovedPlan();
  expect(await outcome()).toMatchObject({ outcome: "done", minor: ["a blank line went missing"] });
  expect(calls.filter((c) => c.startsWith("implement"))).toEqual(["implement t1", "implement t2"]);
});

test("the review's changes leave out the spec and plan the workflow saved", async () => {
  const root = mkdtempSync(join(tmpdir(), "changes-"));
  const git = (c: string) => execSync(`git -c user.email=t@t -c user.name=t ${c}`, { cwd: root }).toString().trim();
  git("init -q");
  git("commit -q --allow-empty -m base");
  const base = git("rev-parse HEAD");
  for (const dir of [paths.specs, paths.plans]) {
    mkdirSync(join(root, dir), { recursive: true });
    writeFileSync(join(root, dir, "saved.md"), "workflow document\n");
  }
  writeFileSync(join(root, "code.js"), "export const x = 1;\n");
  git("add -A");
  git("commit -q -m work");
  writeFileSync(join(root, paths.plans, "untracked.md"), "another workflow document\n");
  const { output } = await changes(root, base);
  expect(output).toContain("+export const x = 1;");
  expect(output).not.toContain("workflow document");
  expect(output).not.toMatch(/saved\.md|untracked\.md/);
});

test("the review's changes include new, untracked files", async () => {
  const root = mkdtempSync(join(tmpdir(), "changes-"));
  execSync("git init -q && git -c user.email=t@t -c user.name=t commit -q --allow-empty -m init", { cwd: root });
  writeFileSync(join(root, "new.js"), "export const added = 1;\n");
  const { output } = await changes(root, "HEAD");
  expect(output).toContain("+export const added = 1;");
  expect(output).toContain("?? new.js");
});

test("the review's changes end with a summary of every changed file, even when the diff is cut", async () => {
  const root = mkdtempSync(join(tmpdir(), "changes-"));
  const git = (c: string) => execSync(`git -c user.email=t@t -c user.name=t ${c}`, { cwd: root }).toString().trim();
  git("init -q");
  git("commit -q --allow-empty -m base");
  const base = git("rev-parse HEAD");
  writeFileSync(join(root, "big.txt"), "x".repeat(settings.diffChars * 2) + "\n");
  writeFileSync(join(root, "small.txt"), "small\n");
  git("add -A");
  git("commit -q -m work");
  const { output } = await changes(root, base);
  expect(output).toMatch(/^\[cut to the last/);
  expect(output).toMatch(/big\.txt\s+\|/); // git pads names to align the bars
  expect(output).toMatch(/small\.txt\s+\|/);
});

test("a diff over outputChars but under diffChars reaches the reviewer whole", async () => {
  const root = mkdtempSync(join(tmpdir(), "changes-"));
  const git = (c: string) => execSync(`git -c user.email=t@t -c user.name=t ${c}`, { cwd: root }).toString().trim();
  git("init -q");
  git("commit -q --allow-empty -m base");
  const base = git("rev-parse HEAD");
  writeFileSync(join(root, "big.txt"), "x".repeat(settings.outputChars * 2) + "\n");
  git("add -A");
  git("commit -q -m work");
  const { output } = await changes(root, base);
  expect(output).not.toMatch(/^\[cut to the last/);
});

test("friction keeps only the tail of a failed check; debug still gets all of it", async () => {
  const long = "y".repeat(settings.frictionChars * 3);
  const failures: string[] = [];
  let n = 0;
  const { observed, toApprovedPlan } = setup({
    shell: async () => ({ ok: n++ > 0, output: long }),
    debug: async ({ failure }) => (failures.push(failure), "fixed"),
  });
  await toApprovedPlan();
  const entry = observed[0].friction.find((f) => f.startsWith(tagOf("implement")))!;
  expect(entry.length).toBeLessThan(settings.frictionChars + 300);
  expect(failures[0].length).toBe(settings.frictionChars * 3);
});

test("the summary names a long path in full, so the reviewer can open it", async () => {
  const root = mkdtempSync(join(tmpdir(), "changes-"));
  const git = (c: string) => execSync(`git -c user.email=t@t -c user.name=t ${c}`, { cwd: root }).toString().trim();
  git("init -q");
  git("commit -q --allow-empty -m base");
  const base = git("rev-parse HEAD");
  const path = `${"nested-directory/".repeat(6)}a-rather-long-file-name.ts`;
  mkdirSync(join(root, dirname(path)), { recursive: true });
  writeFileSync(join(root, path), "export const x = 1;\n");
  git("add -A");
  git("commit -q -m work");
  const { output } = await changes(root, base);
  expect(output).toMatch(new RegExp(`^ ${path.replace(/[.]/g, "\\.")}\\s+\\|`, "m")); // git shortens a name to `.../tail` when the stat is too narrow
});

test("claude-code steps get no shell, and edits only when the step changes files", () => {
  const read = claudeCodeArgs("sonnet", "review", false, z.object({ approved: z.boolean() }));
  expect(read).toEqual(expect.arrayContaining(["--model", "sonnet", "--tools", settings.claudeCodeTools.read.join(","), "--json-schema"]));
  expect(read).not.toContain("acceptEdits");
  const edit = claudeCodeArgs("sonnet", "implement", true);
  expect(edit).toEqual(expect.arrayContaining(["--tools", [...settings.claudeCodeTools.read, ...settings.claudeCodeTools.edit].join(","), "--permission-mode", "acceptEdits"]));
  expect(edit).not.toContain("--json-schema");
});

test("claude-code steps run with every hook off, so no plugin's session-start text reaches them", () => {
  const args = claudeCodeArgs("sonnet", "brainstorm", false);
  expect(JSON.parse(args[args.indexOf("--settings") + 1])).toEqual({ disableAllHooks: true });
});

test("claude-code steps get claude-mem's step overrides on top of the parent environment", () => {
  const env = claudeCodeEnv();
  for (const [k, v] of Object.entries(settings.claudeCodeEnv)) expect(env[k]).toBe(v);
  expect(env.PATH).toBe(process.env.PATH);
});

test("claude-code steps skip non-essential startup traffic", () => {
  expect(claudeCodeEnv().CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC).toBe("1");
});

test("commits each task once its check passes, and reviews everything since the starting commit", async () => {
  let base = "";
  const { gits, toApprovedPlan, outcome } = setup({ review: async (r) => ((base = r.base), { findings: [] }) });
  await toApprovedPlan();
  expect((await outcome()).outcome).toBe("done");
  expect(base).toBe("base-sha");
  expect(gits.filter((c) => c.includes("git commit"))).toEqual([
    "git add -A && git commit -q --allow-empty -m 't1'",
    "git add -A && git commit -q --allow-empty -m 't2'",
  ]);
});

test("refuses to start on a tree with uncommitted changes", async () => {
  const { calls, step, outcome } = setup({}, async () => ({ ok: true, output: " M src/a.ts\n" }));
  expect(await step({ request: "add dark mode" })).toBeUndefined();
  expect(await outcome()).toMatchObject({ outcome: "stopped", failure: expect.stringContaining("clean git tree") });
  expect(calls).toEqual([]);
});

test("each debug attempt hears what the earlier ones tried", async () => {
  const seen: string[][] = [];
  let n = 0;
  const { toApprovedPlan } = setup({
    shell: async () => ({ ok: n >= 2, output: "1 failed" }),
    debug: async ({ tried }) => (seen.push(tried), `attempt ${++n}`),
  });
  await toApprovedPlan();
  expect(seen).toEqual([["ok"], ["ok", "attempt 1"]]);
});

test("the first debug call sees what implement reported", async () => {
  const seen: string[][] = [];
  let n = 0;
  const { toApprovedPlan } = setup({
    implement: async () => "changed a.ts",
    shell: async () => ({ ok: n++ > 0, output: "1 failed" }),
    debug: async ({ tried }) => (seen.push(tried), "fixed"),
  });
  await toApprovedPlan();
  expect(seen[0]).toEqual(["changed a.ts"]);
});

test("plan and implement get brainstorm's notes", async () => {
  const got: (string | null | undefined)[] = [];
  const { toApprovedPlan } = setup({
    brainstorm: async ({ answers }) =>
      answers.length
        ? { question: null, topic: "Dark mode", spec: "spec", notes: "uses vitest", design: null }
        : { question: "Which pages?", topic: null, spec: null, notes: "uses vitest", design: null },
    plan: async ({ notes }) => (got.push(notes), { title: "P", markdown: "plan", constraints: "", tasks: [{ title: "t1", brief: "b", verify: "c" }] }),
    implement: async ({ notes }) => (got.push(notes), "ok"),
  });
  await toApprovedPlan();
  expect(got).toEqual(["uses vitest", "uses vitest"]);
});

test("usage lines show tokens, and the API price when the model reports one", () => {
  expect(usage("plan", 1200, 300)).toBe("  plan: 1200 tokens in, 300 out");
  expect(usage("review", 10, 5, 0.034)).toBe("  review: 10 tokens in, 5 out, about $0.03 at API prices");
});

test("usage lines count the step's turns", () => {
  expect(usage("plan", 1200, 300, 0.2, 4)).toBe("  plan: 1200 tokens in, 300 out, about $0.20 at API prices, 4 turns");
});

test("the orchestrator config rejects a key nothing reads, and one that is missing", () => {
  const raw = JSON.parse(readFileSync(new URL("../../config/config.json", import.meta.url), "utf8")).orchestrator;
  expect(() => parseSettings({ ...raw, unused: 1 })).toThrow(/unused/);
  const { maxAttempts: _, ...missing } = raw;
  expect(() => parseSettings(missing)).toThrow(/maxAttempts/);
});

test("a clean run makes no observe call", async () => {
  const { toApprovedPlan, outcome, observed } = setup();
  await toApprovedPlan();
  expect((await outcome()).outcome).toBe("done");
  expect(observed).toEqual([]);
});

const tagOf = (s: Step) => `[${s}: ${skillNames(s).join(", ")}] `;

test("each step's skill names are skill folders, listed once", () => {
  for (const s of Object.keys(settings.prompts) as Step[]) {
    const names = skillNames(s);
    expect(new Set(names).size).toBe(names.length);
    for (const n of names) expect(readFileSync(join(repo, "skills", n, "SKILL.md"), "utf8")).toContain(`name: ${n}`);
  }
});

test("friction from feedback, failed checks and review findings reaches the observe step, tagged with each step's skills", async () => {
  const feedback = setup();
  await feedback.step({ request: "add dark mode" });
  await feedback.step(new Command({ resume: "all" }));
  await feedback.step(new Command({ resume: "cover settings too" }));
  await feedback.step(new Command({ resume: true }));
  await feedback.step(new Command({ resume: true }));
  expect(feedback.observed[0].friction.find((f) => f.startsWith(tagOf("brainstorm")))).toContain("cover settings too");

  const failing = setup({ shell: async () => ({ ok: false, output: "1 failed" }) });
  await failing.toApprovedPlan();
  const friction = failing.observed[0].friction;
  expect(friction.find((f) => f.startsWith(tagOf("implement")))).toContain("1 failed");
  expect(friction.find((f) => f.startsWith(tagOf("debug")))).toContain("1 failed");

  const reviewed = setup({ review: async () => ({ findings: [{ severity: "important", issue: "still wrong" }] }) });
  await reviewed.toApprovedPlan();
  expect(reviewed.observed[0].friction.find((f) => f.startsWith("[review: "))).toContain("still wrong");
});

test("a plan sent back and a check a later task broke are friction too", async () => {
  let broken = true;
  const { step, observed } = setup({
    shell: async (command) => (command === J && broken ? ((broken = false), { ok: false, output: "check-1 failed" }) : { ok: true, output: "" }),
  });
  await step({ request: "add dark mode" });
  await step(new Command({ resume: "all" }));
  await step(new Command({ resume: true }));
  await step(new Command({ resume: "split t2" }));
  await step(new Command({ resume: true }));
  const friction = observed[0].friction;
  expect(friction.find((f) => f.startsWith(tagOf("plan")))).toContain("The user sent the plan back: split t2");
  expect(friction.find((f) => f.startsWith("[implement: "))).toContain(`A later task broke \`${J}\`: check-1 failed`);
});

test("a failing observe step logs one line and still ends the run with its outcome", async () => {
  const error = vi.spyOn(console, "error").mockImplementation(() => {});
  try {
    const { toApprovedPlan, outcome, pending } = setup({
      shell: async () => ({ ok: false, output: "1 failed" }),
      observe: async () => {
        throw new Error("Command failed: bash new-observation.sh x\nPWF_OBSERVE_ROOT must be an ABSOLUTE path");
      },
    });
    expect(await toApprovedPlan()).toBeUndefined();
    expect(await outcome()).toMatchObject({ outcome: "stopped", failure: "1 failed", observations: [] });
    expect(await pending()).toEqual([]);
    expect(error).toHaveBeenCalledTimes(1);
    expect(error.mock.calls[0][0]).toMatch(/^[^\n]*ABSOLUTE path$/);
  } finally {
    error.mockRestore();
  }
});

const observation = (title: string, skill: string[]): Observation => ({
  title,
  skill,
  area: "the debug step",
  issue: "A retry repeated a fix that had failed.",
  improvement: "Name the earlier attempt before retrying.",
  principle: "A retry changes something.",
  siblings_checked: "none",
});

test("observationFile quotes prose values, and a skill entry holding a colon", () => {
  const text = observationFile(observation('Debug: retried "same" fix', ["ponytail", "projects:ponytail"]), 7, "2026-10-15", "orchestrator run: add dark mode");
  expect(text).toContain('id: 7\ntitle: "Debug: retried \\"same\\" fix"\nstatus: open\ntype: internal\nskill: [ponytail, "projects:ponytail"]\nproposes_skill: []\n');
  expect(text).toContain('date: 2026-10-15\nsession_context: "orchestrator run: add dark mode"\nparked_until:\nresolved:\nresolution:\nreference:\ncommands_verified: none\n---\n\n**Issue:** ');
});

test("observationFile writes the frontmatter keys of the file-format template, in its order", () => {
  const skill = readFileSync(new URL("../../skills/task-observer/references/file-format.md", import.meta.url), "utf8");
  const template = skill.match(/```markdown\n---\n([\s\S]*?)\n---\n/)![1];
  const keys = (frontmatter: string) => frontmatter.split("\n").filter((l) => /^[a-z_]+:/.test(l)).map((l) => l.split(":")[0]);
  const written = observationFile(observation("t", []), 1, "2026-10-15", "c").split("---\n")[1];
  expect(keys(written)).toEqual(keys(template));
});

test("observation files the orchestrator writes pass the task-observer scan", async () => {
  const before = process.env.PWF_OBSERVE_ROOT;
  process.env.PWF_OBSERVE_ROOT = `${mkdtempSync(join(tmpdir(), "observe-"))}/obs root`;
  try {
    const files: string[] = [];
    files.push(await writeObservation(observation('Debug: retried "same" fix', ["ponytail"]), "orchestrator run: add dark mode"));
    files.push(await writeObservation(observation("2026-10 plan", []), "orchestrator run: add dark mode"));
    files.push(await writeObservation(observation("!!!", []), "orchestrator run: add dark mode"));
    expect(files.map((f) => basename(f))).toEqual(["0001-debug-retried-same-fix.md", "0002-obs-2026-10-plan.md", "0003-observation.md"]);
    expect(readFileSync(files[0], "utf8")).toContain('title: "Debug: retried \\"same\\" fix"');
    expect(execSync("bash skills/task-observer/scripts/session-start-scan.sh", { cwd: repo }).toString()).toContain("files: 3  parsed: 3  suspect (awk, a floor): 0");
  } finally {
    if (before === undefined) delete process.env.PWF_OBSERVE_ROOT;
    else process.env.PWF_OBSERVE_ROOT = before;
  }
});

// A brainstorm that settles the spec straight away, with the design-system query the worker gave.
const designed = (design: string | null): Partial<Deps> => ({
  brainstorm: async () => ({ question: null, topic: "Ops Console", spec: "spec", notes: null, design }),
});
const specText = (root: string) => readFileSync(join(root, paths.specs, readdirSync(join(root, paths.specs))[0]), "utf8");

test("a spec that changes no UI runs no design-system search", async () => {
  const { calls, step } = setup(designed(null));
  await step({ request: "add dark mode" });
  expect(calls.filter((c) => c.includes("search.py"))).toEqual([]);
});

test("a UI spec persists a design system and links it from the spec", async () => {
  const { deps, calls, step } = setup(designed("it's a saas dashboard"));
  expect(await step({ request: "ops console" })).toMatchObject({ kind: "approve" });
  const searches = calls.filter((c) => c.includes("search.py"));
  expect(searches).toHaveLength(1);
  expect(searches[0]).toContain("ui-ux-pro-max/scripts/search.py");
  const name = slug(basename(deps.root));
  expect(searches[0]).toContain(`'it'\\''s a saas dashboard' --design-system --persist -p '${name}' --output-dir .`);
  expect(specText(deps.root).endsWith(`Design system: ${paths.designSystem}/${name}/MASTER.md\n`)).toBe(true);
});

test("an existing design system is linked and not searched again", async () => {
  const { deps, calls, step } = setup(designed("saas dashboard"));
  for (const d of ["zeta", "alpha"]) {
    mkdirSync(join(deps.root, paths.designSystem, d), { recursive: true });
    writeFileSync(join(deps.root, paths.designSystem, d, "MASTER.md"), "x");
  }
  expect(await step({ request: "ops console" })).toMatchObject({ kind: "approve" });
  expect(calls.filter((c) => c.includes("search.py"))).toEqual([]);
  expect(specText(deps.root).endsWith(`Design system: ${paths.designSystem}/alpha/MASTER.md\n`)).toBe(true);
});

test("a project folder with no ASCII letters or digits names the design system 'design'", async () => {
  const root = join(mkdtempSync(join(tmpdir(), "orchestrator-")), "日本語");
  mkdirSync(root);
  const { calls, deps, step } = setup({ ...designed("saas dashboard"), root });
  expect(await step({ request: "ops console" })).toMatchObject({ kind: "approve" });
  expect(calls.find((c) => c.includes("search.py"))).toContain("-p 'design' --output-dir .");
  expect(specText(deps.root).endsWith(`Design system: ${paths.designSystem}/design/MASTER.md\n`)).toBe(true);
});

test("the plan's constraints carry the spec's design-system line", async () => {
  const line = `Design system: ${paths.designSystem}/x/MASTER.md`;
  const { toApprovedPlan, outcome } = setup({ brainstorm: async () => ({ question: null, topic: "T", spec: `spec\n\n${line}\n`, notes: null, design: null }) });
  await toApprovedPlan();
  expect((await outcome()).plan.constraints).toBe(line);
});

test("a design-system line the plan already carries is not repeated", async () => {
  const line = `Design system: ${paths.designSystem}/x/MASTER.md`;
  const { toApprovedPlan, outcome } = setup({
    brainstorm: async () => ({ question: null, topic: "T", spec: `spec\n\n${line}\n`, notes: null, design: null }),
    plan: async () => ({ title: "P", markdown: "plan", constraints: `Be nice\n${line}`, tasks: [{ title: "t1", brief: "b", verify: "c" }] }),
  });
  await toApprovedPlan();
  expect((await outcome()).plan.constraints).toBe(`Be nice\n${line}`);
});

test("a failed design-system search is friction, not a stop", async () => {
  const { deps, step, outcome } = setup({ ...designed("saas dashboard"), shell: async (c) => (c.includes("search.py") ? { ok: false, output: "boom" } : { ok: true, output: "" }) });
  expect(await step({ request: "ops console" })).toMatchObject({ kind: "approve" });
  expect(specText(deps.root)).not.toContain("Design system:");
  expect((await outcome()).friction.find((f: string) => f.startsWith("[brainstorm: "))).toContain("boom");
});

test("joined checks keep each command's cd and comment to itself", async () => {
  const dir = mkdtempSync(join(tmpdir(), "checks-"));
  mkdirSync(join(dir, "sub"));
  writeFileSync(join(dir, "top.txt"), "");
  const plan = (...v: string[]) => ({ title: "p", markdown: "", constraints: "", tasks: v.map((verify) => ({ title: verify, brief: "", verify })) });
  expect((await shell(dir, allChecks(plan("cd sub && true", "test -f top.txt # why", "false")))).ok).toBe(false);
  expect((await shell(dir, allChecks(plan("cd sub && true", "test -f top.txt # why")))).ok).toBe(true);
});

test("a failed commit stops the run", async () => {
  const { calls, toApprovedPlan, outcome } = setup({}, async (c) => (c.startsWith("git add") ? { ok: false, output: "hook rejected" } : cleanRepo(c)));
  await toApprovedPlan();
  const end = await outcome();
  expect(end.outcome).toBe("stopped");
  expect(end.failure).toContain("Could not commit: hook rejected");
  expect(calls).not.toContain("review");
});

test("a step that throws resumes at that step", async () => {
  let thrown = false;
  const { calls, step, toApprovedPlan, outcome } = setup({
    implement: async ({ task }) => {
      if (!thrown) throw ((thrown = true), new Error("boom"));
      return calls.push(`implement ${task.title}`), "ok";
    },
  });
  await expect(toApprovedPlan()).rejects.toThrow("boom");
  await step(null);
  expect((await outcome()).outcome).toBe("done");
  expect(calls.filter((c) => c === "plan")).toHaveLength(1);
});

test("a blank check fails plan validation", () => {
  expect(Task.safeParse({ title: "t", brief: "b", verify: "  " }).success).toBe(false);
});

test("the saved plan lists every task's check command", async () => {
  const { deps, toApprovedPlan } = setup();
  await toApprovedPlan();
  const [file] = readdirSync(join(deps.root, paths.plans));
  const text = readFileSync(join(deps.root, paths.plans, file), "utf8");
  expect(text).toContain("1. t1: `check-1`");
  expect(text).toContain("2. t2: `check-2`");
});

test("a check gets no stdin", async () => {
  const dir = mkdtempSync(join(tmpdir(), "stdin-"));
  expect(await shell(dir, "read x; echo got", 3)).toEqual({ ok: true, output: "got\n" });
});

test("a provider:name step may make more tool calls than LangGraph's default 25 steps allow", async () => {
  let requests = 0;
  // A fake Ollama API: 15 list_dir calls, then a text answer.
  const server = createServer((req, res) => {
    req.resume().on("end", () => {
      const tool = ++requests <= 15;
      const message = { role: "assistant", content: tool ? "" : "done", ...(tool && { tool_calls: [{ function: { name: "list_dir", arguments: { path: "." } } }] }) };
      res.setHeader("content-type", "application/x-ndjson");
      res.end(JSON.stringify({ model: "fake", created_at: new Date().toISOString(), message, done: true, done_reason: "stop", prompt_eval_count: 1, eval_count: 1 }) + "\n");
    });
  });
  await new Promise<void>((listening) => server.listen(0, "127.0.0.1", listening));
  vi.stubEnv("OLLAMA_BASE_URL", `http://127.0.0.1:${(server.address() as AddressInfo).port}`);
  const error = vi.spyOn(console, "error").mockImplementation(() => {});
  try {
    const deps = modelDeps({ root: tmpdir(), model: "ollama:fake", approve: async () => false });
    await expect(deps.debug({ task: { title: "t", brief: "b", verify: "v" }, failure: "f", tried: [] })).resolves.toBe("done");
    expect(requests).toBe(16);
  } finally {
    error.mockRestore();
    vi.unstubAllEnvs();
    server.close();
  }
}, 20000);

test("--auto stops a run whose questions never end once recursionLimit steps have passed", async () => {
  const root = mkdtempSync(join(tmpdir(), "cli-"));
  execSync("git init -q && git -c user.email=t@t -c user.name=t commit -q --allow-empty -m init", { cwd: root });
  const bin = mkdtempSync(join(tmpdir(), "bin-"));
  const asks = { is_error: false, stop_reason: "end_turn", result: "", structured_output: { question: "Which pages?", topic: null, spec: null, notes: null, design: null }, usage: {} };
  writeFileSync(join(bin, "claude"), `#!/bin/sh\ncat >/dev/null\necho call >> "$0.calls"\necho '${JSON.stringify(asks)}'\n`, { mode: 0o755 });
  const r = spawnSync("node", [new URL("../src/cli.ts", import.meta.url).pathname, "--root", root, "--auto", "x"], {
    env: { ...process.env, PATH: `${bin}:${process.env.PATH}` },
    timeout: 30000,
    maxBuffer: 1 << 28,
  });
  const rounds = readFileSync(join(bin, "claude.calls"), "utf8").trim().split("\n").length;
  expect(r.signal, `the --auto loop was still running after ${rounds} brainstorm rounds`).toBeNull();
  expect(r.status).toBe(1);
  expect(String(r.stderr)).toContain(`Recursion limit of ${settings.recursionLimit}`);
  expect(rounds).toBeLessThanOrEqual(settings.recursionLimit);
  // A stopped run keeps its checkpoints, so --thread can resume it.
  expect(await checkpointOf(root, String(r.stdout))).toBeDefined();
}, 40000);

/** The checkpoint the cli stored for the run whose `Thread <id>;` line is in `stdout`, or undefined. */
const checkpointOf = (root: string, stdout: string) =>
  SqliteSaver.fromConnString(join(root, paths.planning, settings.checkpointFile)).getTuple({ configurable: { thread_id: String(stdout).match(/Thread (\S+);/)![1] } });

test("a finished run leaves no checkpoints behind", async () => {
  const root = mkdtempSync(join(tmpdir(), "cli-"));
  execSync("git init -q && git -c user.email=t@t -c user.name=t commit -q --allow-empty -m init", { cwd: root });
  const bin = mkdtempSync(join(tmpdir(), "bin-"));
  // Each step's answer, picked by the structured output its --json-schema asks for; implement has none.
  const answer = (out: unknown) => JSON.stringify({ is_error: false, stop_reason: "end_turn", result: "ok", structured_output: out, usage: {} });
  const spec = { question: null, topic: "T", spec: "spec", notes: null, design: null };
  writeFileSync(
    join(bin, "claude"),
    `#!/bin/sh\ncat >/dev/null\ncase "$*" in\n*'"findings"'*) echo '${answer({ findings: [] })}' ;;\n*'"tasks"'*) echo '${answer(validPlan)}' ;;\n*'"question"'*) echo '${answer(spec)}' ;;\n*) echo '${answer(undefined)}' ;;\nesac\n`,
    { mode: 0o755 },
  );
  const r = spawnSync("node", [new URL("../src/cli.ts", import.meta.url).pathname, "--root", root, "--auto", "x"], {
    env: { ...process.env, PATH: `${bin}:${process.env.PATH}` },
    timeout: 30000,
  });
  expect(r.status, String(r.stderr)).toBe(0);
  expect(await checkpointOf(root, String(r.stdout))).toBeUndefined();
}, 40000);

test("an interactive run is not cut off by the --auto step cap: the person replying bounds it", async () => {
  const root = mkdtempSync(join(tmpdir(), "cli-"));
  execSync("git init -q && git -c user.email=t@t -c user.name=t commit -q --allow-empty -m init", { cwd: root });
  const bin = mkdtempSync(join(tmpdir(), "bin-"));
  const asks = { is_error: false, stop_reason: "end_turn", result: "", structured_output: { question: "Which pages?", topic: null, spec: null, notes: null, design: null }, usage: {} };
  writeFileSync(join(bin, "claude"), `#!/bin/sh\ncat >/dev/null\necho call >> "$0.calls"\necho '${JSON.stringify(asks)}'\n`, { mode: 0o755 });
  const want = settings.recursionLimit / 2 + 10; // rounds past the point the cap would stop a --auto run
  const child = spawn("node", [new URL("../src/cli.ts", import.meta.url).pathname, "--root", root, "x"], { env: { ...process.env, PATH: `${bin}:${process.env.PATH}` } });
  let asked = 0, stderr = "";
  child.stderr.on("data", (d) => (stderr += d));
  await new Promise<void>((done) => {
    child.stdout.on("data", (d) => {
      asked += (String(d).match(/Which pages\?/g) ?? []).length;
      if (asked >= want) { child.kill(); return; }
      if (String(d).includes("> ")) child.stdin.write("all of them\n");
    });
    child.on("exit", () => done());
  });
  expect(stderr).not.toContain("across replies");
  expect(asked).toBeGreaterThanOrEqual(want);
}, 90000);

test("an empty question with no spec asks the default question instead of asking to approve no spec", async () => {
  const { step } = setup({
    brainstorm: async ({ answers }) =>
      answers.length ? { question: null, topic: "T", spec: "spec", notes: null, design: null } : { question: "", topic: null, spec: null, notes: null, design: null },
  });
  expect(await step({ request: "add dark mode" })).toEqual({ kind: "question", text: "What should this change do?" });
});

test("a claude-code step's structured answer must pass the step's schema", async () => {
  try {
    const { deps } = fakeClaude(0, { ...validPlan, tasks: [{ title: "t", brief: "b", verify: "  " }] });
    await expect(deps.plan({ spec: "s", feedback: null }), "a plan with a blank check was accepted").rejects.toThrow(/on plan/);
  } finally {
    vi.unstubAllEnvs();
  }
});

test("a spec or plan sent back goes to its next round with the text it replaces", async () => {
  const last: Record<"brainstorm" | "plan", unknown[]> = { brainstorm: [], plan: [] };
  const { step } = setup({
    brainstorm: async (i) => (last.brainstorm.push(i.last), { question: null, topic: "Dark mode", spec: `spec ${i.feedback ?? 1}`, notes: null, design: null }),
    plan: async (i) => (last.plan.push(i.last), { title: "Dark mode", markdown: `plan ${i.feedback ?? 1}`, constraints: "", tasks: [{ title: "t1", brief: "b1", verify: "check-1" }] }),
  });
  await step({ request: "add dark mode" });
  await step(new Command({ resume: "cover settings" }));
  await step(new Command({ resume: true }));
  await step(new Command({ resume: "split t1" }));
  expect(last.brainstorm.at(-1)).toBe("spec 1");
  expect(last.plan.at(-1)).toBe("plan 1");
});

test("a claude-code brainstorm or plan sent back sees its previous text in the prompt", async () => {
  try {
    const plan = fakeClaude(0);
    await plan.deps.plan({ spec: "s", feedback: "split t1", last: "THE OLD PLAN" });
    expect(plan.prompt()).toContain("THE OLD PLAN");
    const spec = fakeClaude(0, { question: null, topic: "T", spec: "s", notes: null, design: null });
    await spec.deps.brainstorm({ request: "r", answers: [], feedback: "cover settings", notes: null, last: "THE OLD SPEC" });
    expect(spec.prompt()).toContain("THE OLD SPEC");
  } finally {
    vi.unstubAllEnvs();
  }
});

test("claude-code plan and implement prompts carry brainstorm's notes only when there are some", async () => {
  try {
    const plan = fakeClaude(0);
    await plan.deps.plan({ spec: "s", feedback: null, notes: "uses vitest" });
    expect(plan.prompt()).toContain("Project facts from brainstorming");
    expect(plan.prompt()).toContain("uses vitest");
    await plan.deps.plan({ spec: "s", feedback: null, notes: null });
    expect(plan.prompt()).not.toContain("Project facts");
    await plan.deps.implement({ plan: validPlan, task: validPlan.tasks[0], notes: null });
    expect(plan.prompt()).not.toContain("Project facts");
  } finally {
    vi.unstubAllEnvs();
  }
});

test("every check run together gets each check's time limit", async () => {
  const saved = settings.commandTimeoutSeconds;
  settings.commandTimeoutSeconds = 1;
  try {
    const root = mkdtempSync(join(tmpdir(), "orchestrator-"));
    let reviews = 0;
    const { toApprovedPlan, outcome } = setup({
      root,
      // Each check takes 0.6s, under the 1s limit; the three together take 1.8s.
      plan: async () => ({ title: "P", markdown: "plan", constraints: "", tasks: ["a", "b", "c"].map((t) => ({ title: t, brief: t, verify: `sleep 0.6 # ${t}` })) }),
      shell: (c, seconds) => shell(root, c, seconds),
      // One finding, so the fix task runs every check together too.
      review: async () => (reviews++ ? { findings: [] } : { findings: [{ severity: "important", issue: "rename x" }] }),
    });
    await toApprovedPlan();
    const end = await outcome();
    expect(end.outcome, String(end.failure)).toBe("done");
  } finally {
    settings.commandTimeoutSeconds = saved;
  }
}, 30000);

test("a spec or plan sent back under a new name leaves only the new file", async () => {
  const { deps, step } = setup({
    brainstorm: async ({ feedback }) => ({ question: null, topic: feedback ? "Night mode" : "Dark mode", spec: "spec", notes: null, design: null }),
    plan: async ({ feedback }) => ({ title: feedback ? "Night mode" : "Dark mode", markdown: "plan", constraints: "", tasks: [{ title: "t1", brief: "b1", verify: "check-1" }] }),
  });
  await step({ request: "add dark mode" });
  await step(new Command({ resume: "call it night mode" }));
  await step(new Command({ resume: true }));
  await step(new Command({ resume: "call it night mode" }));
  expect(readdirSync(join(deps.root, paths.specs))).toEqual([expect.stringContaining("-night-mode-design.md")]);
  expect(readdirSync(join(deps.root, paths.plans))).toEqual([expect.stringContaining("-night-mode.md")]);
});
