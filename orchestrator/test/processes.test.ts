// Tests that wait on real processes and time limits; a file of their own so vitest runs them beside graph.test.ts.
// The ones that only wait run side by side (test.concurrent); the one that changes PATH and settings runs alone.
import { Command, MemorySaver } from "@langchain/langgraph";
import { SqliteSaver } from "@langchain/langgraph-checkpoint-sqlite";
import { execSync, spawn, spawnSync } from "node:child_process";
import { existsSync, mkdirSync, mkdtempSync, readdirSync, readFileSync, realpathSync, symlinkSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { expect, test, vi } from "vitest";
import { paths, settings } from "../src/config.ts";
import { buildGraph, type Deps } from "../src/graph.ts";
import { changes, makeTools, shell } from "../src/tools.ts";
import { modelDeps } from "../src/workers.ts";

// Each test starts node processes; beside the other test files in pre-push, 5 s (vitest's default) ran out at ~5.1 s.
vi.setConfig({ testTimeout: 30000 });

const validPlan = { title: "T", markdown: "m", constraints: "", tasks: [{ title: "t", brief: "b", verify: "true", red: false }] };

/** A git repo with one empty commit, which a run needs to start. */
const gitRoot = () => {
  const root = mkdtempSync(join(tmpdir(), "cli-"));
  execSync("git init -q && git config user.email t@t && git config user.name t && git commit -q --allow-empty -m init", { cwd: root });
  return root;
};

/** A folder with a stand-in claude: "full" answers each step by the --json-schema it is given, so a run finishes; "asks"
 * always asks "Which pages?" and logs each call to <bin>/claude.calls. */
const fakeClaude = (kind: "full" | "asks") => {
  const bin = mkdtempSync(join(tmpdir(), "bin-"));
  const answer = (out: unknown) => JSON.stringify({ is_error: false, stop_reason: "end_turn", result: kind === "full" ? "ok" : "", structured_output: out, usage: {} });
  const spec = { question: null, topic: "T", spec: "spec", notes: null, design: null };
  const script = kind === "full"
    ? `case "$*" in\n*'"findings"'*) echo '${answer({ findings: [] })}' ;;\n*'"tasks"'*) echo '${answer(validPlan)}' ;;\n*'"question"'*) echo '${answer(spec)}' ;;\n*) echo '${answer(undefined)}' ;;\nesac\n`
    : `echo call >> "$0.calls"\necho '${answer({ ...spec, question: "Which pages?", topic: null, spec: null })}'\n`;
  writeFileSync(join(bin, "claude"), `#!/bin/sh\ncat >/dev/null\n${script}`, { mode: 0o755 });
  return bin;
};

/** Runs the cli as spawnSync would, without blocking the event loop that the concurrent tests share. */
const cli = (args: string[], options: { env?: NodeJS.ProcessEnv; timeout?: number; input?: string } = {}) =>
  new Promise<{ status: number | null; signal: NodeJS.Signals | null; stdout: string; stderr: string }>((done) => {
    const child = spawn("node", [new URL("../src/cli.ts", import.meta.url).pathname, ...args], options);
    let stdout = "", stderr = "";
    child.stdout.on("data", (d) => (stdout += d));
    child.stderr.on("data", (d) => (stderr += d));
    child.on("close", (status, signal) => done({ status, signal, stdout, stderr }));
    child.stdin.end(options.input);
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

test.concurrent("a .planning folder that leads outside the root is refused", async () => {
  const root = mkdtempSync(join(tmpdir(), "cli-"));
  const outside = mkdtempSync(join(tmpdir(), "outside-"));
  symlinkSync(outside, join(root, paths.planning));
  const r = await cli(["--root", root, "--auto", "x"]);
  expect(r.status).toBe(1);
  expect(r.stderr).toContain(`Refusing: ${paths.planning} leads outside`);
  expect(readdirSync(outside)).toEqual([]);
});

test.concurrent("--auto warns that the plan's model-written checks run without asking", async () => {
  const root = mkdtempSync(join(tmpdir(), "cli-")); // not a git repo, so the run stops at its first step
  expect((await cli(["--root", root, "--auto", "x"])).stderr).toContain("use a throwaway checkout or container");
  expect((await cli(["--root", root, "x"])).stderr).not.toContain("use a throwaway checkout or container");
});

test.concurrent("a timed-out command is stopped with everything it started", async () => {
  const started = Date.now();
  const r = await shell(tmpdir(), "sleep 30 & wait", 1);
  expect(Date.now() - started).toBeLessThan(5000);
  expect(r.ok).toBe(false);
  expect(r.output).toMatch(/timed out after 1s/);
}, 10000);

test("a claude-code edit step is denied the repo's hooks folder", async () => {
  const bin = mkdtempSync(join(tmpdir(), "bin-"));
  writeFileSync(join(bin, "claude"), `#!/bin/sh\ncat >/dev/null\nprintf '%s\\n' "$@" > "$0.args"\necho '{"result": "done"}'\n`, { mode: 0o755 });
  const root = mkdtempSync(join(tmpdir(), "repo-"));
  execSync("git init -q && git config core.hooksPath .githooks", { cwd: root });
  vi.stubEnv("PATH", `${bin}:${process.env.PATH}`);
  try {
    const deps = modelDeps({ root, model: "claude-code:any", approve: async () => false });
    await deps.implement({ plan: { title: "p", markdown: "", constraints: "", tasks: [] }, task: { title: "t", brief: "b", verify: "true", red: false } });
    expect(readFileSync(join(bin, "claude.args"), "utf8")).toContain(`Edit(/${join(realpathSync(root), ".githooks")}/**)`);
  } finally {
    vi.unstubAllEnvs();
  }
});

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

test.concurrent("--auto stops a model that asks again after the auto answer, after two brainstorm calls", async () => {
  const root = gitRoot();
  const bin = fakeClaude("asks");
  const r = await cli(["--root", root, "--auto", "x"], { env: { ...process.env, PATH: `${bin}:${process.env.PATH}` }, timeout: 30000 });
  expect(r.status).toBe(1);
  expect(String(r.stderr)).toContain("asked again in --auto");
  expect(readFileSync(join(bin, "claude.calls"), "utf8").trim().split("\n")).toHaveLength(2);
  // An error keeps the checkpoints, so --thread can resume it.
  expect(await checkpointOf(root, String(r.stdout))).toBeDefined();
}, 40000);

test.concurrent("a run that ends stopped leaves no checkpoints, and its hint carries --root and --model", async () => {
  const root = mkdtempSync(join(tmpdir(), "cli root-")); // not a git repo: the run stops at its first step; the space must be quoted in the hint
  const r = await cli(["--root", root, "--model", "claude-code:m", "--auto", "x"]);
  expect(r.status).toBe(1);
  expect(await checkpointOf(root, String(r.stdout))).toBeUndefined();
  expect(r.stdout).toMatch(/--thread \S+ --root /);
  expect(String(r.stdout)).toContain(`--root '${root}' --model 'claude-code:m'`);
  expect((await cli(["--root", root, "--auto", "x"])).stdout).not.toContain("--model");
});

test.concurrent("an unknown --thread id says so, with no resume hint", async () => {
  const root = mkdtempSync(join(tmpdir(), "cli-"));
  const r = await cli(["--root", root, "--thread", "nope"]);
  expect(r.status).toBe(1);
  expect(r.stderr).toContain("No run with id nope");
  expect(r.stdout + r.stderr).not.toContain("--thread nope");
});

/** The checkpoint the cli stored for the run whose `Thread <id>;` line is in `stdout`, or undefined. */
const checkpointOf = (root: string, stdout: string) =>
  SqliteSaver.fromConnString(join(root, paths.planning, settings.checkpointFile)).getTuple({ configurable: { thread_id: String(stdout).match(/Thread (\S+);/)![1] } });

test.concurrent("a finished run leaves no checkpoints behind", async () => {
  const root = gitRoot();
  const bin = fakeClaude("full");
  const r = await cli(["--root", root, "--auto", "x"], { env: { ...process.env, PATH: `${bin}:${process.env.PATH}` }, timeout: 30000 });
  expect(r.status, String(r.stderr)).toBe(0);
  expect(await checkpointOf(root, String(r.stdout))).toBeUndefined();
  expect(String(r.stdout)).toContain("Kept orchestrator/");
  expect(execSync("git branch --show-current", { cwd: root, encoding: "utf8" })).toMatch(/^orchestrator\//);
}, 40000);

test.concurrent("a run says what its debug step reported, also when it then finishes", async () => {
  const root = gitRoot();
  const bin = mkdtempSync(join(tmpdir(), "bin-"));
  const reply = (out: unknown, result = "ok") => JSON.stringify({ is_error: false, stop_reason: "end_turn", result, structured_output: out, usage: {} });
  const plan = { ...validPlan, tasks: [{ ...validPlan.tasks[0]!, verify: "test -f marker" }] };
  // Debug is the step whose prompt carries the failed check.
  writeFileSync(join(bin, "claude"), `#!/bin/sh\nin=$(cat)\ncase "$in" in *"test -f marker\\\` fails"*) touch marker; echo '${reply(undefined, "Done: I added marker\\nStopped: no")}'; exit ;; esac\ncase "$*" in\n*'"findings"'*) echo '${reply({ findings: [] })}' ;;\n*'"tasks"'*) echo '${reply(plan)}' ;;\n*'"question"'*) echo '${reply({ question: null, topic: "T", spec: "spec", notes: null, design: null })}' ;;\n*'"observations"'*) echo '${reply({ observations: [] })}' ;;\n*) echo '${reply(undefined)}' ;;\nesac\n`, { mode: 0o755 });
  const r = await cli(["--root", root, "--auto", "x"], { env: { ...process.env, PATH: `${bin}:${process.env.PATH}` }, timeout: 30000 });
  expect(r.stdout, r.stderr).toContain("Done: every check passed");
  // Marked: baseline/summarize.py takes the first line that starts with "Done:" or "Stopped:" as the run's outcome.
  expect(r.stdout).toContain("• debug\n  | Done: I added marker\n  | Stopped: no\n");
}, 40000);

test.concurrent("--auto gives one automatic answer per run, across resumes", async () => {
  const root = gitRoot();
  const bin = fakeClaude("asks");
  const env = { ...process.env, PATH: `${bin}:${process.env.PATH}` };
  const first = await cli(["--root", root, "--auto", "x"], { env, timeout: 30000 });
  expect(first.stderr).toContain("asked again in --auto");
  const thread = /Thread (\S+);/.exec(first.stdout)![1]!;
  const resumed = await cli(["--root", root, "--auto", "--thread", thread], { env, timeout: 30000 });
  expect(resumed.status).toBe(1);
  expect(resumed.stdout).not.toContain(`> ${settings.autoAnswer}`);
}, 40000);

test.concurrent("answers piped in before each question is asked are all used", async () => {
  const root = gitRoot();
  const bin = fakeClaude("full");
  const r = await cli(["--root", root, "x"], { env: { ...process.env, PATH: `${bin}:${process.env.PATH}` }, timeout: 30000, input: "y\ny\n3\n" });
  expect(r.status, r.stderr).toBe(0);
  expect(r.stdout).toContain("Done: every check passed");
}, 40000);

test.concurrent("on a terminal, an Enter pressed before a question is asked does not answer it", async () => {
  const root = gitRoot();
  const bin = fakeClaude("full");
  // python's pty puts the cli on a real terminal (stdin.isTTY), as a person runs it.
  const child = spawn("python3", ["-c", "import pty, sys; pty.spawn(sys.argv[1:])", "node", new URL("../src/cli.ts", import.meta.url).pathname, "--root", root, "x"], {
    env: { ...process.env, PATH: `${bin}:${process.env.PATH}` },
  });
  child.stdin.write("\r"); // the stray Enter, before any question
  // Each answer is written once, while the cli waits for it: a write after it exits is EPIPE.
  let out = "", asked = 0, finished = false;
  const reviews = () => out.split("Type y to approve").length - 1;
  child.stdout.on("data", (d) => {
    out += d;
    while (asked < reviews()) (asked++, child.stdin.write("y\r"));
    if (!finished && out.includes("Which option?")) (finished = true, child.stdin.write("3\r"));
  });
  const timer = setTimeout(() => child.kill(), 25000);
  await new Promise<void>((done) => child.on("exit", () => done()));
  clearTimeout(timer);
  expect(reviews(), out).toBe(2); // the spec and the plan, each asked once
  expect(out).toContain("Done: every check passed");
}, 30000);

test.concurrent("an interactive run is not cut off by the --auto step cap: the person replying bounds it", async () => {
  const root = gitRoot();
  const bin = fakeClaude("asks");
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

test("a claude that exits without reading a long prompt rejects with its own message, not EPIPE", async () => {
  const bin = mkdtempSync(join(tmpdir(), "bin-"));
  writeFileSync(join(bin, "claude"), "#!/bin/sh\necho \"error: unknown option '--tools'\" >&2\nexit 1\n", { mode: 0o755 });
  vi.stubEnv("PATH", `${bin}:${process.env.PATH}`);
  try {
    const deps = modelDeps({ root: tmpdir(), model: "claude-code:any", approve: async () => false });
    for (let i = 0; i < 5; i++) await expect(deps.plan({ spec: "x".repeat(40000), feedback: null })).rejects.toThrow(/unknown option '--tools'/);
  } finally {
    vi.unstubAllEnvs();
  }
}, 20000);

test("a claude reply whose multibyte characters straddle a pipe read arrives whole", async () => {
  const bin = mkdtempSync(join(tmpdir(), "bin-"));
  // The em dashes sit across byte 65536, where the pipe hands node its first chunk.
  writeFileSync(
    join(bin, "claude"),
    `#!/usr/bin/env python3
import sys
sys.stdin.read()
pre = '{"is_error": false, "stop_reason": "end_turn", "result": "ok", "usage": {}, "structured_output": {"title": "T", "constraints": "", "tasks": [{"title": "t", "brief": "b", "verify": "true", "red": false}], "markdown": "'
sys.stdout.write(pre + "a" * (65531 - len(pre.encode())) + "\u2014" * 20 + '"}}\\n')
`,
    { mode: 0o755 },
  );
  vi.stubEnv("PATH", `${bin}:${process.env.PATH}`);
  try {
    const plan = await modelDeps({ root: tmpdir(), model: "claude-code:any", approve: async () => false }).plan({ spec: "s", feedback: null });
    expect(plan.markdown).not.toContain("\uFFFD");
    expect(plan.markdown.endsWith("\u2014".repeat(20))).toBe(true);
  } finally {
    vi.unstubAllEnvs();
  }
}, 20000);

test("a command killed by a signal has no exit code to report", async () => {
  const r = await shell(tmpdir(), "kill -9 $$");
  expect(r.ok).toBe(false);
  expect(r.output).not.toContain("[exit");
});

test("shell keeps working when the output cap is 0 characters", async () => {
  const r = await shell(tmpdir(), "echo hi", undefined, 0);
  expect(r).toEqual({ ok: true, output: "[cut to the last 0 characters]\n" });
});

test("a Python check leaves no __pycache__ for the task's commit", async () => {
  const dir = mkdtempSync(join(tmpdir(), "pyc-"));
  writeFileSync(join(dir, "m.py"), "");
  expect((await shell(dir, "python3 -c 'import m'")).ok).toBe(true);
  expect(readdirSync(dir)).toEqual(["m.py"]);
});

test("a command that fails says its exit code", async () => {
  const r = await shell(tmpdir(), "false");
  expect(r.ok).toBe(false);
  expect(r.output).toContain("[exit 1]");
  expect((await shell(tmpdir(), "echo hi")).output).not.toContain("[exit");
});

test("a character split across two output chunks is decoded whole", async () => {
  const r = await shell(tmpdir(), "printf '\\303'; sleep 0.3; printf '\\251'");
  expect(r.output).toBe("é");
});

test("the file tools refuse the hooks folder by another case or through a symlink", async () => {
  const root = mkdtempSync(join(tmpdir(), "hooks-"));
  execSync("git init -q && git config core.hooksPath .githooks && mkdir .githooks && ln -s .githooks link", { cwd: root });
  const write = makeTools(root, async () => false).all.find((t) => t.name === "write_file")!;
  await expect(write.invoke({ path: ".GITHOOKS/pre-commit", content: "x" })).rejects.toThrow(/hooks folder/);
  await expect(write.invoke({ path: "link/pre-commit", content: "x" })).rejects.toThrow(/hooks folder/);
});

test("SIGHUP to the orchestrator leaves no command running", async () => {
  const dir = mkdtempSync(join(tmpdir(), "hup-"));
  const script = join(dir, "run.ts");
  const nap = `37.${process.pid}`; // ours alone: pgrep sees every process on the machine, and what it finds is killed below
  writeFileSync(script, `import { shell } from ${JSON.stringify(new URL("../src/tools.ts", import.meta.url).pathname)};\nconsole.log("started");\nawait shell(${JSON.stringify(dir)}, "exec sleep ${nap}");\n`);
  const child = spawn("node", [script], { stdio: ["ignore", "pipe", "inherit"] });
  const exited = new Promise((done) => child.on("close", done));
  await new Promise((done) => child.stdout.once("data", done));
  await new Promise((done) => setTimeout(done, 500)); // let the sleep start
  child.kill("SIGHUP"); // only this child, never this process
  await exited;
  await new Promise((done) => setTimeout(done, 300));
  const left = spawnSync("pgrep", ["-f", `^sleep ${nap.replace(".", "\\.")}$`], { encoding: "utf8" }).stdout.trim();
  for (const pid of left.split("\n").filter(Boolean)) process.kill(Number(pid), "SIGKILL"); // so a failure leaves nothing behind
  expect(left).toBe("");
}, 20000);

/** One task through the real graph, with real git and a real check; `write` is the implementer, `folder` the project's folder in its repository. */
async function testFirstRun(red: boolean, write: (root: string) => void, folder = "") {
  const top = mkdtempSync(join(tmpdir(), "red-")), root = join(top, folder);
  mkdirSync(root, { recursive: true });
  writeFileSync(join(root, "src.txt"), "old\n");
  execSync("git init -q && git config user.email t@t && git config user.name t && git add -A && git commit -q -m init", { cwd: top });
  const calls: string[] = [];
  const deps: Deps = {
    root,
    brainstorm: async () => ({ question: null, topic: "T", spec: "spec", notes: null, design: null }),
    plan: async () => ({ title: "T", markdown: "m", constraints: "", tasks: [{ title: "t", brief: "b", verify: "sh tests/check.sh", red }] }),
    implement: async () => (write(root), "ok"),
    debug: async () => (calls.push("debug"), "tried"),
    review: async () => ({ findings: [] }),
    shell: (c, seconds) => (calls.push(c), shell(root, c, seconds)),
    observe: async () => [],
  };
  const graph = buildGraph(deps, new MemorySaver());
  const config = { configurable: { thread_id: "t" }, recursionLimit: settings.recursionLimit };
  for (const input of [{ request: "x" }, new Command({ resume: true }), new Command({ resume: true }), new Command({ resume: "3" })]) await graph.invoke(input as never, config);
  const git = (c: string) => execSync(`git ${c}`, { cwd: root, encoding: "utf8" });
  return { calls, git, root, values: (await graph.getState(config)).values };
}
const changeSrc = (root: string, check: string) => {
  writeFileSync(join(root, "src.txt"), "new\n");
  mkdirSync(join(root, "tests"), { recursive: true });
  writeFileSync(join(root, "tests", "check.sh"), check);
};

test.concurrent("a red task whose check fails without its code change commits test and code", async () => {
  const { calls, git, values } = await testFirstRun(true, (root) => {
    changeSrc(root, 'grep -q new src.txt && test -f "lib/new file.txt"\n');
    mkdirSync(join(root, "lib"));
    writeFileSync(join(root, "lib", "new file.txt"), "");
  });
  expect(values.outcome).toBe("done");
  expect(calls).not.toContain("debug");
  expect(git("show --name-only --format= HEAD")).toEqual(expect.stringContaining("lib/new file.txt"));
  expect(git("show --name-only --format= HEAD")).toEqual(expect.stringContaining("src.txt"));
  expect(git("show --name-only --format= HEAD")).toEqual(expect.stringContaining("tests/check.sh"));
  expect(git("status --porcelain")).toBe("");
  expect(git("stash list")).toBe("");
});

// Without the file the check cannot start: a failure that says nothing about the code.
test.concurrent.each(["conftest.py", "pytest.ini", ".mocharc.json", "jest.config.js", "playwright.config.ts", "vitest.config.ts", "pkg/__init__.py"])("a red task's check that only needs %s to start does not count as failing without the code", async (start) => {
  const { calls } = await testFirstRun(true, (root) => {
    mkdirSync(join(root, "tests"));
    mkdirSync(join(root, "pkg"));
    writeFileSync(join(root, "tests/check.sh"), `test -f ${start}`);
    writeFileSync(join(root, start), "");
    writeFileSync(join(root, "app.sh"), "wrong");
  });
  expect(calls).toContain("debug");
});

test.concurrent("a red task's code in an __init__.py is still checked", async () => {
  const { calls } = await testFirstRun(true, (root) => {
    mkdirSync(join(root, "tests"));
    mkdirSync(join(root, "pkg"));
    writeFileSync(join(root, "tests/check.sh"), "true");
    writeFileSync(join(root, "pkg/__init__.py"), "# marker\ncode = 1\n");
  });
  expect(calls).toContain("debug");
});

// A circular import is fixed this way: the change is what the file no longer holds.
test.concurrent("a red task that empties an __init__.py is still checked", async () => {
  const { calls } = await testFirstRun(true, (root) => {
    mkdirSync(join(root, "pkg"));
    writeFileSync(join(root, "pkg/__init__.py"), "import pkg.a\n");
    execSync("git add -A && git commit -q -m pkg", { cwd: root });
    writeFileSync(join(root, "pkg/__init__.py"), "");
    mkdirSync(join(root, "tests"));
    writeFileSync(join(root, "tests/check.sh"), "true");
  });
  expect(calls).toContain("debug");
});

test.concurrent("a red task's comment in an empty __init__.py is not code to test", async () => {
  const { calls, values } = await testFirstRun(true, (root) => {
    mkdirSync(join(root, "pkg"));
    writeFileSync(join(root, "pkg/__init__.py"), "");
    execSync("git add -A && git commit -q -m pkg", { cwd: root });
    writeFileSync(join(root, "pkg/__init__.py"), "# marker\n");
    mkdirSync(join(root, "tests"));
    writeFileSync(join(root, "tests/check.sh"), "true");
  });
  expect(calls).not.toContain("debug");
  expect(values.outcome).toBe("done");
});

// With pyproject.toml's change stashed too, the check fails because it cannot start, which says nothing about app.py.
test.concurrent("a red task whose check passes once a shared settings file stays is noted for the review", async () => {
  const { git, values } = await testFirstRun(true, (root) => {
    mkdirSync(join(root, "tests"));
    writeFileSync(join(root, "tests/check.sh"), "test -f pyproject.toml");
    writeFileSync(join(root, "pyproject.toml"), "[tool.pytest.ini_options]\n");
    writeFileSync(join(root, "app.py"), "wrong\n");
  });
  expect(values.outcome).toBe("done");
  expect(values.friction.join("\n")).toContain("`sh tests/check.sh` still passes without the change to app.py while the change to pyproject.toml stays");
  expect(git("show --name-only --format= HEAD").trim().split("\n")).toEqual(expect.arrayContaining(["app.py", "pyproject.toml", "tests/check.sh"]));
  expect(git("stash list")).toBe("");
});

test.concurrent("a red task whose check needs its code as well as the settings file gets no note", async () => {
  const { values } = await testFirstRun(true, (root) => {
    mkdirSync(join(root, "tests"));
    writeFileSync(join(root, "tests/check.sh"), "test -f pyproject.toml && test -f app.py");
    writeFileSync(join(root, "pyproject.toml"), "");
    writeFileSync(join(root, "app.py"), "right\n");
  });
  expect(values.outcome).toBe("done");
  expect(values.friction).toEqual([]);
});

test.concurrent("a settings file changed with only its lock file and a doc costs no third check", async () => {
  const { calls, values } = await testFirstRun(true, (root) => {
    mkdirSync(join(root, "tests"));
    writeFileSync(join(root, "tests/check.sh"), "test -f package.json");
    for (const f of ["package.json", "package-lock.json", "npm-shrinkwrap.json", "bun.lockb", "uv.lock", "README.md", "guide.rst"]) writeFileSync(join(root, f), "x\n");
  });
  expect(values.friction).toEqual([]);
  expect(calls.filter((c) => c === "sh tests/check.sh")).toHaveLength(2);
});

test.concurrent("a red task may delete an __init__.py", async () => {
  const { git, values } = await testFirstRun(true, (root) => {
    mkdirSync(join(root, "pkg"));
    writeFileSync(join(root, "pkg/__init__.py"), "");
    execSync("git add -A && git commit -q -m pkg && rm pkg/__init__.py", { cwd: root });
    changeSrc(root, "test ! -f pkg/__init__.py");
  });
  expect(values.outcome).toBe("done");
  expect(git("ls-files pkg")).toBe("");
});

// The first run's snapshot is set aside with the code; the run without the code writes its own in the same place.
test.concurrent("a file the check writes and git does not ignore does not stop the run", async () => {
  const { git, values } = await testFirstRun(true, (root) => changeSrc(root, "mkdir -p out && cat src.txt > out/snapshot; grep -q new src.txt"));
  expect(values.outcome).toBe("done");
  expect(git("show HEAD:out/snapshot")).toBe("new\n");
  expect(git("show HEAD:src.txt")).toBe("new\n");
  expect(git("stash list")).toBe("");
});

test.concurrent("a committed file the check rewrites does not stop the run", async () => {
  const { git, values } = await testFirstRun(true, (root) => {
    writeFileSync(join(root, "report.txt"), "start\n");
    execSync("git add -A && git commit -q -m report", { cwd: root });
    changeSrc(root, "cat src.txt >> report.txt; grep -q new src.txt");
  });
  expect(values.outcome).toBe("done");
  expect(git("show HEAD:report.txt")).toBe("start\nnew\n");
  expect(git("stash list")).toBe("");
});

test.concurrent("a test's output is committed as the run with the code wrote it", async () => {
  const { git, values } = await testFirstRun(true, (root) => changeSrc(root, "cat src.txt > tests/out.txt; grep -q new src.txt"));
  expect(values.outcome).toBe("done");
  expect(git("show HEAD:tests/out.txt")).toBe("new\n");
});

test.concurrent("a report the check writes is committed as the run with the code wrote it, also after the run that keeps the settings file", async () => {
  const { git, values } = await testFirstRun(true, (root) => {
    changeSrc(root, "cat src.txt > report.md; test -f pyproject.toml");
    writeFileSync(join(root, "pyproject.toml"), "");
  });
  expect(values.friction.join("\n")).toContain("still passes without the change to src.txt");
  expect(git("show HEAD:report.md")).toBe("new\n");
});

test.concurrent("a red task in a project in a subfolder of its repository is checked and committed", async () => {
  const { calls, git, values } = await testFirstRun(true, (root) => {
    changeSrc(root, "cat src.txt > out.txt; grep -q new src.txt && test -f ':new [file].txt'");
    writeFileSync(join(root, ":new [file].txt"), "");
  }, "app");
  expect(values.outcome).toBe("done");
  expect(calls).not.toContain("debug");
  expect(git("show HEAD:app/out.txt")).toBe("new\n");
  expect(git("status --porcelain")).toBe("");
  expect(git("stash list")).toBe("");
});

test.concurrent("what only the run without the code writes is not committed", async () => {
  const { git, root, values } = await testFirstRun(true, (root) => {
    writeFileSync(join(root, "result.txt"), "PASS\n");
    mkdirSync(join(root, "tests"));
    writeFileSync(join(root, "tests/old.sh"), "");
    execSync("git add -A && git commit -q -m result && rm tests/old.sh", { cwd: root });
    changeSrc(root, "grep -q new src.txt && echo PASS > result.txt || { echo FAIL > result.txt; mkdir -p shots; touch shots/failure.png tests/old.sh; false; }");
  });
  expect(values.outcome).toBe("done");
  expect(git("show HEAD:result.txt")).toBe("PASS\n");
  expect(git("ls-files shots tests")).toBe("tests/check.sh\n");
  expect(existsSync(join(root, "shots"))).toBe(false);
});

// Worktrees share one stash list: another run's newer entry is on top when this run is done with its own.
test.concurrent("the test-first check drops its own stash, not a newer one of another run", async () => {
  const { git, values } = await testFirstRun(true, (root) => {
    const other = join(root, "../other-" + root.split("/").pop());
    execSync(`git worktree add -q -b orchestrator/other-1234567 ${JSON.stringify(other)}`, { cwd: root });
    changeSrc(root, `grep -q new src.txt || { echo theirs > '${other}/theirs.txt'; git -C '${other}' stash push -q --include-untracked -m 'orchestrator test-first'; false; }`);
  });
  expect(values.outcome).toBe("done");
  expect(git("stash list")).toBe("stash@{0}: On orchestrator/other-1234567: orchestrator test-first\n");
});

// Git takes a file of the same size and second for unchanged unless its index is as old: a copy of the index must keep its time.
test.concurrent("the test-first check keeps an edit made in the second git last looked at the file", async () => {
  const { git, values } = await testFirstRun(true, (root) => {
    changeSrc(root, "sleep 1; grep -q two src.txt");
    writeFileSync(join(root, "src.txt"), "one\n");
    execSync("git add src.txt && git commit -q -m one", { cwd: root });
    while (Date.now() % 1000 > 50); // so git's look and the edit share a second
    execSync("touch src.txt && git update-index --refresh", { cwd: root });
    writeFileSync(join(root, "src.txt"), "two\n");
  });
  expect(values.outcome).toBe("done");
  expect(git("show HEAD:src.txt")).toBe("two\n");
});

/** A red task that changes src.txt and does `more`, on a project that has `before` committed. */
const redTask = (before: string, more: string, check = "grep -q new src.txt", folder = "") =>
  testFirstRun(true, (root) => {
    execSync(`${before} && git add -A && git commit -q -m before`, { cwd: root });
    changeSrc(root, check);
    execSync(more, { cwd: root });
  }, folder);

test.concurrent("the test-first check keeps the deletion of a folder the task's own .gitignore ignores", async () => {
  const { git, root, values } = await redTask("mkdir -p dist/js && echo x > dist/js/app.js", "rm -r dist && echo dist/ > .gitignore");
  expect(values.outcome).toBe("done");
  expect(git("ls-files dist")).toBe("");
  expect(existsSync(join(root, "dist"))).toBe(false);
});

test.concurrent("a red task may change a committed file in a folder that .gitignore matches", async () => {
  const { git, values } = await redTask("echo dist/ > .gitignore && mkdir dist && echo old > dist/app.js && git add -f dist/app.js", "echo built > dist/app.js");
  expect(values.outcome).toBe("done");
  expect(git("show HEAD:dist/app.js")).toBe("built\n");
});

test.concurrent("the test-first check keeps an ignored file in a folder the task made of a file", async () => {
  const { root } = await redTask("echo x > config", "rm config && mkdir config && echo y > config/main && echo mine > config/local && echo config/local > .gitignore");
  expect(readFileSync(join(root, "config/local"), "utf8")).toBe("mine\n");
});

test.concurrent("a .gitignore the run without the code writes does not hide what else it wrote", async () => {
  const { git } = await redTask("true", "true", "grep -q new src.txt || { mkdir out; echo key > out/.gitignore; echo k > out/key; false; }");
  expect(git("ls-files out")).toBe("");
});

// Alone, as it changes PATH. A stand-in, as root may read every folder.
test("a folder find may not read does not stop the test-first check", async () => {
  const bin = mkdtempSync(join(tmpdir(), "bin-"));
  writeFileSync(join(bin, "find"), "#!/bin/sh\necho \"find: './pgdata': Permission denied\" >&2\nexit 1\n", { mode: 0o755 });
  vi.stubEnv("PATH", `${bin}:${process.env.PATH}`);
  try {
    expect((await redTask("true", "true")).values.outcome).toBe("done");
  } finally {
    vi.unstubAllEnvs();
  }
});

test.concurrent("the test-first check does not bring back a folder the task deleted", async () => {
  const { root, values } = await redTask("mkdir -p legacy/old && echo x > legacy/old/one", "rm -r legacy", "grep -q new src.txt && test ! -e legacy");
  expect(values.outcome).toBe("done");
  expect(existsSync(join(root, "legacy"))).toBe(false);
});

test.concurrent("the test-first check leaves an empty folder where it was", async () => {
  const { root } = await redTask("true", "mkdir -p uploads/new");
  expect(existsSync(join(root, "uploads/new"))).toBe(true);
});

test.concurrent("the test-first check keeps a folder the task made a file, and a file it made a folder", async () => {
  const { git, values } = await redTask("mkdir a && echo x > a/one && echo x > b", "rm -r a b && echo y > a && mkdir b && echo y > b/two");
  expect(values.outcome).toBe("done");
  expect(git("ls-tree -r --name-only HEAD a b")).toBe("a\nb/two\n");
});

test.concurrent("the test-first check sets back what the check writes beside a project in a subfolder", async () => {
  const { git, values } = await redTask("echo PASS > ../result.txt", "true", "grep -q new src.txt || { echo FAIL > ../result.txt; touch ../failure.png; false; }", "app");
  expect(values.outcome).toBe("done");
  expect(git("show HEAD:result.txt")).toBe("PASS\n");
  expect(git("ls-files ..")).not.toContain("failure.png");
});

test.concurrent("the test-first check keeps files that only the task's own .gitignore ignores", async () => {
  const { git, root, values } = await testFirstRun(true, (root) => {
    changeSrc(root, "grep -q new src.txt");
    writeFileSync(join(root, ".gitignore"), "local/\n");
    mkdirSync(join(root, "local"));
    writeFileSync(join(root, "local/data"), "kept");
  });
  expect(values.outcome).toBe("done");
  expect(readFileSync(join(root, "local/data"), "utf8")).toBe("kept");
  expect(git("ls-files local")).toBe("");
});

test.concurrent("a red task whose check passes without its code change goes to debug", async () => {
  const { calls, values } = await testFirstRun(true, (root) => changeSrc(root, "true\n"));
  expect(calls).toContain("debug");
  expect(values.friction.join("\n")).toContain('"t": `sh tests/check.sh` passes without the change to src.txt: it does not test that change');
});

test.concurrent("a test-first stash takes a file name with glob characters literally", async () => {
  const { calls } = await testFirstRun(true, (root) => {
    changeSrc(root, "true\n");
    mkdirSync(join(root, "test?"));
    writeFileSync(join(root, "test?", "check.sh"), "");
  });
  // As a glob, 'test?/check.sh' would also stash tests/check.sh, and the check would fail without the change for the wrong reason.
  expect(calls).toContain("debug");
});

test.concurrent("a red: false task skips the test-first check", async () => {
  const { calls, values } = await testFirstRun(false, (root) => changeSrc(root, "true\n"));
  expect(calls).not.toContain("debug");
  expect(values.outcome).toBe("done");
  expect(calls.filter((c) => c.includes("git stash"))).toEqual([]);
});
