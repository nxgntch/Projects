// Tests that wait on real processes and time limits; a file of their own so vitest runs them beside graph.test.ts.
// The ones that only wait run side by side (test.concurrent); the one that changes PATH and settings runs alone.
import { SqliteSaver } from "@langchain/langgraph-checkpoint-sqlite";
import { execSync, spawn } from "node:child_process";
import { mkdirSync, mkdtempSync, readdirSync, readFileSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { expect, test, vi } from "vitest";
import { paths, settings } from "../src/config.ts";
import { changes, makeTools, shell } from "../src/tools.ts";
import { modelDeps } from "../src/workers.ts";

const validPlan = { title: "T", markdown: "m", constraints: "", tasks: [{ title: "t", brief: "b", verify: "true" }] };

/** Runs the cli as spawnSync would, without blocking the event loop that the concurrent tests share. */
const cli = (args: string[], options: { env?: NodeJS.ProcessEnv; timeout?: number } = {}) =>
  new Promise<{ status: number | null; signal: NodeJS.Signals | null; stdout: string; stderr: string }>((done) => {
    const child = spawn("node", [new URL("../src/cli.ts", import.meta.url).pathname, ...args], options);
    let stdout = "", stderr = "";
    child.stdout.on("data", (d) => (stdout += d));
    child.stderr.on("data", (d) => (stderr += d));
    child.on("close", (status, signal) => done({ status, signal, stdout, stderr }));
    child.stdin.end();
  });

test.concurrent("the cli creates the planning folder's .gitignore and keeps an existing one", async () => {
  const root = mkdtempSync(join(tmpdir(), "cli-")); // not a git repo, so the run stops at its first step
  mkdirSync(join(root, paths.planning));
  writeFileSync(join(root, paths.planning, ".gitignore"), "*\n!keep.md\n");
  expect((await cli(["--root", root, "--auto", "x"])).status).toBe(1);
  expect(readFileSync(join(root, paths.planning, ".gitignore"), "utf8")).toBe("*\n!keep.md\n");
  const fresh = mkdtempSync(join(tmpdir(), "cli-"));
  expect((await cli(["--root", fresh, "--auto", "x"])).status).toBe(1);
  expect(readFileSync(join(fresh, paths.planning, ".gitignore"), "utf8")).toBe("*\n");
});

test.concurrent("a timed-out command is stopped with everything it started", async () => {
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

test.concurrent("--auto stops a run whose questions never end once recursionLimit steps have passed", async () => {
  const root = mkdtempSync(join(tmpdir(), "cli-"));
  execSync("git init -q && git config user.email t@t && git config user.name t && git commit -q --allow-empty -m init", { cwd: root });
  const bin = mkdtempSync(join(tmpdir(), "bin-"));
  const asks = { is_error: false, stop_reason: "end_turn", result: "", structured_output: { question: "Which pages?", topic: null, spec: null, notes: null, design: null }, usage: {} };
  writeFileSync(join(bin, "claude"), `#!/bin/sh\ncat >/dev/null\necho call >> "$0.calls"\necho '${JSON.stringify(asks)}'\n`, { mode: 0o755 });
  const r = await cli(["--root", root, "--auto", "x"], { env: { ...process.env, PATH: `${bin}:${process.env.PATH}` }, timeout: 30000 });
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

test.concurrent("a finished run leaves no checkpoints behind", async () => {
  const root = mkdtempSync(join(tmpdir(), "cli-"));
  execSync("git init -q && git config user.email t@t && git config user.name t && git commit -q --allow-empty -m init", { cwd: root });
  const bin = mkdtempSync(join(tmpdir(), "bin-"));
  // Each step's answer, picked by the structured output its --json-schema asks for; implement has none.
  const answer = (out: unknown) => JSON.stringify({ is_error: false, stop_reason: "end_turn", result: "ok", structured_output: out, usage: {} });
  const spec = { question: null, topic: "T", spec: "spec", notes: null, design: null };
  writeFileSync(
    join(bin, "claude"),
    `#!/bin/sh\ncat >/dev/null\ncase "$*" in\n*'"findings"'*) echo '${answer({ findings: [] })}' ;;\n*'"tasks"'*) echo '${answer(validPlan)}' ;;\n*'"question"'*) echo '${answer(spec)}' ;;\n*) echo '${answer(undefined)}' ;;\nesac\n`,
    { mode: 0o755 },
  );
  const r = await cli(["--root", root, "--auto", "x"], { env: { ...process.env, PATH: `${bin}:${process.env.PATH}` }, timeout: 30000 });
  expect(r.status, String(r.stderr)).toBe(0);
  expect(await checkpointOf(root, String(r.stdout))).toBeUndefined();
}, 40000);

test.concurrent("an interactive run is not cut off by the --auto step cap: the person replying bounds it", async () => {
  const root = mkdtempSync(join(tmpdir(), "cli-"));
  execSync("git init -q && git config user.email t@t && git config user.name t && git commit -q --allow-empty -m init", { cwd: root });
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

test("changes shows new files with non-ASCII names", async () => {
  const root = mkdtempSync(join(tmpdir(), "changes-"));
  execSync("git init -q && git -c user.name=t -c user.email=t@t commit -q --allow-empty -m base", { cwd: root });
  writeFileSync(join(root, "café.js"), "hello\n");
  expect((await changes(root, "HEAD")).output).toContain("+hello");
});

test("the file tools refuse the folder core.hooksPath names", async () => {
  const root = mkdtempSync(join(tmpdir(), "hooks-"));
  execSync("git init -q && git config core.hooksPath .githooks", { cwd: root });
  const write = makeTools(root, async () => false).all.find((t) => t.name === "write_file")!;
  await expect(write.invoke({ path: ".githooks/pre-commit", content: "#!/bin/sh\n" })).rejects.toThrow(/hooks folder/);
  expect(await write.invoke({ path: "src/a.txt", content: "a" })).toBe("wrote src/a.txt");
});

test("run_command runs nothing the user declines", async () => {
  const root = mkdtempSync(join(tmpdir(), "run-"));
  const run = makeTools(root, async () => false).all.find((t) => t.name === "run_command")!;
  expect(await run.invoke({ command: "touch ran" })).toBe("The user declined this command.");
  expect(readdirSync(root)).toEqual([]);
});

test("changes shows new files whose path is longer than 255 bytes", async () => {
  const root = mkdtempSync(join(tmpdir(), "changes-"));
  execSync("git init -q && git -c user.name=t -c user.email=t@t commit -q --allow-empty -m base", { cwd: root });
  const dir = join(root, ...Array(6).fill("d".repeat(50)));
  mkdirSync(dir, { recursive: true });
  writeFileSync(join(dir, "long.txt"), "deep\n");
  expect((await changes(root, "HEAD")).output).toContain("+deep");
});
