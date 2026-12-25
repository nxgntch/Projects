import { execFile, spawn, spawnSync, type ChildProcess } from "node:child_process";
import { lstatSync, realpathSync } from "node:fs";
import { mkdir, readdir, readFile, writeFile } from "node:fs/promises";
import { basename, dirname, isAbsolute, join, relative, resolve, sep } from "node:path";
import { promisify } from "node:util";
import { tool } from "langchain";
import * as z from "zod";
import { paths, repo, settings, skillPath } from "./config.ts";
import type { Observation } from "./graph.ts";

export const today = () => new Date().toISOString().slice(0, 10);
export const slug = (s: string) => s.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "").slice(0, 80).replace(/-$/, "");

/** `p` with symlinks resolved in the deepest part of it that exists. */
function real(p: string): string {
  let e = p;
  while (!lstatSync(e, { throwIfNoEntry: false })) e = dirname(e);
  return join(realpathSync(e), relative(e, p));
}

/** The absolute path of `path`, refusing anything outside `root`, also through a symlink. */
export function inside(root: string, path: string): string {
  const full = resolve(root, path);
  for (const [r, f] of [[root, full], [real(root), real(full)]] as const) {
    const rel = relative(r, f);
    if (rel === ".." || rel.startsWith(`..${sep}`) || isAbsolute(rel)) throw new Error(`${path} is outside the workspace`);
    // A hook written there runs on the next commit, approved or not. Windows also reaches it as GIT~1 or ".git.".
    // NTFS also reads ".git::$INDEX_ALLOCATION" as .git, and old HFS+ ignored zero-width characters.
    const first = rel.split(sep)[0]!.toLowerCase().replace(/[\u200b-\u200d\u2060\ufeff]/g, "").replace(/:.*$/, "").replace(/[. ]+$/, "");
    if (first === ".git" || /^git~\d+$/.test(first)) throw new Error(`${path} is inside .git`);
  }
  return full;
}

/**
 * Kills `child`'s whole process group after `seconds`, or when this process is interrupted: a shell's timeout
 * alone leaves what it started running and holding the output open. `child` must be spawned with `detached: true`.
 */
export function bound(child: ChildProcess, seconds: number): { timedOut: () => boolean } {
  let fired = false;
  const kill = () => {
    try {
      process.kill(-child.pid!, "SIGKILL");
    } catch {} // already gone
  };
  const timer = setTimeout(() => ((fired = true), kill()), seconds * 1000);
  const interrupted = () => (kill(), process.exit(130));
  process.once("SIGINT", interrupted).once("SIGTERM", interrupted).once("SIGHUP", interrupted);
  const stop = () => (clearTimeout(timer), process.off("SIGINT", interrupted).off("SIGTERM", interrupted).off("SIGHUP", interrupted));
  child.once("close", stop).once("error", stop);
  return { timedOut: () => fired };
}

/** `s` as a JSON string with invisible and bidi characters written as \\uXXXX, so a command cannot look like another. */
export const shown = (s: string): string =>
  JSON.stringify(s).replace(/[\u00ad\u061c\u200b-\u200f\u2028-\u202e\u2060-\u2069\ufeff]/g, (c) => "\\u" + c.charCodeAt(0).toString(16).padStart(4, "0"));

/** `s` without terminal control codes (newline and tab kept), so model text cannot redraw the screen or set the clipboard. */
export const plain = (s: string): string => s.replace(/[\u0000-\u0008\u000b-\u001f\u007f-\u009f]/g, "");

/** `s` as one POSIX shell word. */
export const quote = (s: string): string => `'${s.replace(/'/g, "'\\''")}'`;

/** An error's message (or any thrown value) on one line, for a one-line report. */
export const oneLine = (e: unknown): string => String(e instanceof Error ? e.message : e).replace(/\s*\n\s*/g, " ");

/** Runs a command in `root`, keeping the last `chars` (default settings.outputChars) of its output. */
export function shell(root: string, command: string, seconds = settings.commandTimeoutSeconds, chars = settings.outputChars): Promise<{ ok: boolean; output: string }> {
  return new Promise((done) => {
    const secret = new RegExp(settings.secretEnv, "i");
    const secretValue = new RegExp(settings.secretValue);
    // PYTHONDONTWRITEBYTECODE: a project that does not ignore __pycache__ would get it in the task's commit.
    const env = { PYTHONDONTWRITEBYTECODE: "1", ...Object.fromEntries(Object.entries(process.env).filter(([k, v]) => !secret.test(k) && !secretValue.test(v ?? ""))) };
    const child = spawn(command, { cwd: root, env, shell: true, detached: true, stdio: ["ignore", "pipe", "pipe"] });
    const limit = bound(child, seconds);
    // Bytes, decoded once at close: a character split across two chunks stays whole. Older bytes beyond 4 per kept character are dropped.
    let chunks: Buffer[] = [];
    let size = 0;
    let cut = false;
    const keep = (d: Buffer) => {
      chunks.push(d);
      size += d.length;
      while (chunks.length > 1 && size - chunks[0]!.length >= chars * 4) (cut = true), (size -= chunks.shift()!.length);
    };
    child.stdout.on("data", keep);
    child.stderr.on("data", keep);
    child.on("error", (e) => done({ ok: false, output: String(e) }));
    child.on("close", (code) => {
      let output = Buffer.concat(chunks).toString();
      if (output.length > chars) (cut = true), (output = output.slice(output.length - chars));
      done({
        ok: code === 0,
        output:
          (cut ? `[cut to the last ${chars} characters]\n` : "") + output + (code ? `\n[exit ${code}]` : "") + (limit.timedOut() ? `\n[timed out after ${seconds}s]` : ""),
      });
    });
  });
}

/** What changed since commit `base`, new files included; the per-file stat and git status come last so a cut keeps them. */
// The workflow's own spec and plan are not the change under review, and the plan is already in the review prompt.
const notDocs = `-- . ':(exclude)${paths.specs}' ':(exclude)${paths.plans}'`;
export const changes = (root: string, base: string) =>
  shell(
    root,
    `git diff ${base} ${notDocs}; git ls-files -z --others --exclude-standard ${notDocs} | xargs -0 sh -c 'for f; do git diff --no-index /dev/null "$f"; done' sh; git diff --stat=200 ${base} ${notDocs}; git status --short ${notDocs}`,
    undefined,
    settings.diffChars,
  );

/** A task-observer observation file: the frontmatter and body of task-observer's references/file-format.md. A JSON string is a valid YAML double-quoted scalar. */
export function observationFile(o: Observation, id: number, date: string, context: string): string {
  const q = JSON.stringify;
  const skill = o.skill.map((s) => (/^[\w.-]+$/.test(s) ? s : q(s))).join(", ");
  return `---
id: ${String(id).padStart(4, "0")}
title: ${q(o.title)}
status: open
type: internal
skill: [${skill}]
proposes_skill: []
target_file: []
siblings_checked: ${q(o.siblings_checked)}
area: ${q(o.area)}
date: ${date}
session_context: ${q(context)}
parked_until:
resolved:
resolution:
reference:
commands_verified: none
---

**Issue:** ${o.issue}

**Suggested improvement:** ${o.improvement}

**Principle:** ${o.principle}
`;
}

const script = (name: string, ...args: string[]) => promisify(execFile)("bash", [skillPath(`task-observer/scripts/${name}`), ...args], { cwd: repo });
/** Creates the task-observer log (PWF_OBSERVE_ROOT) once, before a batch of writeObservation calls. */
export const initObservations = () => script("init-workspace.sh");

/** Logs one observation through the task-observer scripts, which pick the id and the log (PWF_OBSERVE_ROOT); returns the file's path. */
export async function writeObservation(o: Observation, context: string): Promise<string> {
  const s = slug(o.title);
  const { stdout } = await script("new-observation.sh", /^\d{4}-/.test(s) ? `obs-${s}` : s || "observation");
  const file = stdout.trim();
  await writeFile(file, observationFile(o, parseInt(basename(file), 10), today(), context));
  return file;
}

/** The real path of the repo's core.hooksPath, or null when unset: a repo can move its hooks out of .git, and a file written there runs on the next commit too. */
export function hooksFolder(root: string): string | null {
  const hooksPath = spawnSync("git", ["config", "core.hooksPath"], { cwd: root, encoding: "utf8" }).stdout?.trim();
  return hooksPath ? real(resolve(root, hooksPath)) : null;
}

/** Workspace tools; run_command asks `approve` before every command. */
export function makeTools(root: string, approve: (command: string) => Promise<boolean>) {
  const hooks = hooksFolder(root)?.toLowerCase() ?? null; // any case: macOS and Windows ignore it
  const writable = (path: string) => {
    const full = inside(root, path);
    const at = real(full).toLowerCase();
    if (hooks && (at === hooks || at.startsWith(hooks + sep))) throw new Error(`${path} is in the repo's hooks folder`);
    return full;
  };
  const Path = z.object({ path: z.string().describe("Path relative to the workspace root") });
  const read = tool(({ path }) => readFile(inside(root, path), "utf8"), {
    name: "read_file",
    description: "Read a text file.",
    schema: Path,
  });
  const list = tool(
    async ({ path }) =>
      (await readdir(inside(root, path), { withFileTypes: true })).map((e) => e.name + (e.isDirectory() ? "/" : "")).join("\n"),
    { name: "list_dir", description: "List a folder; folder names end in /.", schema: Path },
  );
  const write = tool(
    async ({ path, content }) => {
      const full = writable(path);
      await mkdir(dirname(full), { recursive: true });
      await writeFile(full, content);
      return `wrote ${path}`;
    },
    { name: "write_file", description: "Create or replace a whole file.", schema: Path.extend({ content: z.string() }) },
  );
  const edit = tool(
    async ({ path, oldText, newText }) => {
      const full = writable(path);
      const text = await readFile(full, "utf8");
      if (text.split(oldText).length !== 2) return `oldText must occur exactly once in ${path}`;
      await writeFile(full, text.replace(oldText, () => newText));
      return `edited ${path}`;
    },
    {
      name: "edit_file",
      description: "Replace one exact, unique snippet of a file; cheaper than rewriting the file.",
      schema: Path.extend({ oldText: z.string(), newText: z.string() }),
    },
  );
  const run = tool(
    async ({ command }) => {
      if (!(await approve(command))) return "The user declined this command.";
      const r = await shell(root, command);
      return `${r.ok ? "succeeded" : "failed"}\n${r.output}`;
    },
    {
      name: "run_command",
      description: "Run a shell command in the workspace root, e.g. a test.",
      schema: z.object({ command: z.string() }),
    },
  );
  return { readOnly: [read, list], all: [read, list, write, edit, run] };
}
