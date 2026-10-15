import { spawn } from "node:child_process";
import { mkdir, readdir, readFile, writeFile } from "node:fs/promises";
import { dirname, isAbsolute, relative, resolve, sep } from "node:path";
import { tool } from "langchain";
import * as z from "zod";
import { settings } from "./config.ts";

/** The absolute path of `path`, refusing anything outside `root`. */
export function inside(root: string, path: string): string {
  const full = resolve(root, path);
  const rel = relative(root, full);
  if (rel === ".." || rel.startsWith(`..${sep}`) || isAbsolute(rel)) throw new Error(`${path} is outside the workspace`);
  return full;
}

/** Runs a command in `root`, keeping the last settings.outputChars of its output. */
export function shell(root: string, command: string): Promise<{ ok: boolean; output: string }> {
  return new Promise((done) => {
    const child = spawn(command, { cwd: root, shell: true, timeout: settings.commandTimeoutSeconds * 1000 });
    let output = "";
    let cut = false;
    const keep = (d: Buffer) => {
      output += d;
      if (output.length > settings.outputChars) (cut = true), (output = output.slice(-settings.outputChars));
    };
    child.stdout.on("data", keep);
    child.stderr.on("data", keep);
    child.on("error", (e) => done({ ok: false, output: String(e) }));
    child.on("close", (code) => done({ ok: code === 0, output: (cut ? `[cut to the last ${settings.outputChars} characters]\n` : "") + output }));
  });
}

/** What changed since commit `base`, new files included; the per-file stat and git status come last so a cut keeps them. */
export const changes = (root: string, base: string) =>
  shell(
    root,
    `git diff ${base}; git ls-files --others --exclude-standard | while IFS= read -r f; do git diff --no-index /dev/null "$f"; done; git diff --stat=200 ${base}; git status --short`,
  );

/** Workspace tools; run_command asks `approve` before every command. */
export function makeTools(root: string, approve: (command: string) => Promise<boolean>) {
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
      const full = inside(root, path);
      await mkdir(dirname(full), { recursive: true });
      await writeFile(full, content);
      return `wrote ${path}`;
    },
    { name: "write_file", description: "Create or replace a whole file.", schema: Path.extend({ content: z.string() }) },
  );
  const edit = tool(
    async ({ path, oldText, newText }) => {
      const full = inside(root, path);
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
