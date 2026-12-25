import { Command, END, START, StateGraph, StateSchema, interrupt, type BaseCheckpointSaver } from "@langchain/langgraph";
import { existsSync, globSync, mkdirSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { basename, dirname, join } from "node:path";
import * as z from "zod";
import { paths, settings, skillNames, skillPath, type Step } from "./config.ts";
import { inside, oneLine, quote, slug, today } from "./tools.ts";

/** The file a design-system folder is named after. */
const MASTER = "MASTER.md";

export const Task = z.object({
  title: z.string(),
  brief: z.string().describe("What to change and why, naming the files and the exact values to use; its implementer sees only this task"),
  verify: z.string().regex(/\S/, "a check command is required").describe("Shell command that exits 0 only when this task works, e.g. one test file. It runs in the project's root folder: no `cd` there and no absolute path"),
  red: z.boolean().describe("true when the task adds behaviour or fixes a bug, so its check must fail without the task's code change; false for a refactor, docs or config, or tests for code that already works"),
});
export const Plan = z.object({
  title: z.string(),
  markdown: z.string().describe("The full plan document"),
  constraints: z.string().describe("The plan's Global Constraints, verbatim; every task's implementer gets them"),
  tasks: z.array(Task).min(1),
});
export const Review = z.object({
  findings: z
    .array(
      z.object({
        severity: z.enum(["critical", "important", "minor"]).describe("critical or important by effect, as the reviewer text says; style, whitespace and extras the plan does not ask for are minor"),
        issue: z.string(),
      }),
    )
    .describe("Every issue found; none critical or important approves the change"),
});
/** One finding about how a skill worked in a run; each field is what the task-observer template asks for. */
export const Observation = z.object({
  title: z.string().describe("Short descriptive title"),
  skill: z.array(z.string()).describe("Existing skills this improves: first entry primary, may be empty"),
  area: z.string().describe("Which part of the skill or workflow"),
  issue: z.string().describe("What happened, specific enough to understand weeks later without the original conversation"),
  improvement: z.string().describe("Concrete change. For existing skills, name the section or rule; for new skills, scope and key components"),
  principle: z.string().describe("The generalisable takeaway, the most important field"),
  siblings_checked: z.string().min(1).describe("Never blank: the family name, then each member with its verdict; every exclusion names the section read in it, or the literal assumed; none only where the target belongs to no family"),
});
export type Task = z.infer<typeof Task>;
export type Plan = z.infer<typeof Plan>;
export type Review = z.infer<typeof Review>;
export type Observation = z.infer<typeof Observation>;
type Answer = { question: string; answer: string };

/** What the graph calls out to; workers.ts backs these with models, tests with fakes. */
export interface Deps {
  root: string;
  /** `notes` are the project facts the previous round wrote down, so this round doesn't re-read them; `last` is the spec `feedback` is about. */
  brainstorm(input: { request: string; answers: Answer[]; feedback: string | null; notes: string | null; last?: string | null }): Promise<{
    question: string | null;
    topic: string | null;
    spec: string | null;
    notes: string | null;
    /** Design-system search keywords when the spec changes a UI, else null. */
    design: string | null;
  }>;
  /** `last` is the plan `feedback` is about; `notes` are brainstorm's project facts, so the step doesn't re-read them. */
  plan(input: { spec: string; feedback: string | null; notes?: string | null; last?: string | undefined }): Promise<Plan>;
  /** `fix` marks a review-findings task: it runs on the fix prompt set and may decline a finding with reasons. */
  implement(input: { plan: Plan; task: Task; notes?: string | null; fix?: boolean }): Promise<string>;
  /** `tried` holds what earlier debug attempts on this task reported, so a retry doesn't repeat them. */
  debug(input: { task: Task; failure: string; tried: string[]; constraints: string; notes: string | null }): Promise<string>;
  /** `base` is the commit the run started from; the review sees every change since. `reply` is what the last fix round said about the findings, including any it declined; `friction` is what the run met on the way. */
  review(input: { plan: Plan; base: string; reply?: string | null; friction?: string[] }): Promise<Review>;
  /** Runs a command the user already approved as part of the plan, and the orchestrator's own design-system search; `seconds` defaults to commandTimeoutSeconds. */
  shell(command: string, seconds?: number): Promise<{ ok: boolean; output: string }>;
  /** Logs the findings worth keeping from `friction` as task-observer observations; returns the files written. */
  observe(input: { request: string; friction: string[] }): Promise<string[]>;
}

const State = new StateSchema({
  request: z.string(),
  base: z.string().default(""),
  branch: z.string().default(""),
  /** The branch the run started on; "" on a detached HEAD. */
  baseBranch: z.string().default(""),
  answers: z.array(z.object({ question: z.string(), answer: z.string() })).default([]),
  question: z.string().nullable().default(null),
  feedback: z.string().nullable().default(null),
  notes: z.string().nullable().default(null),
  spec: z.string().nullable().default(null),
  specFile: z.string().nullable().default(null),
  plan: Plan.nullable().default(null),
  planFile: z.string().nullable().default(null),
  taskIndex: z.number().default(0),
  attempts: z.number().default(0),
  tried: z.array(z.string()).default([]),
  failure: z.string().nullable().default(null),
  reviewRounds: z.number().default(0),
  reply: z.string().nullable().default(null),
  minor: z.array(z.string()).default([]),
  outcome: z.enum(["done", "stopped"]).nullable().default(null),
  /** What the finishing menu's answer did. */
  finished: z.string().nullable().default(null),
  friction: z.array(z.string()).default([]),
  observations: z.array(z.string()).default([]),
});

const FIX = "Address review findings";
const REPAIR = "Fix checks that a later task broke";
/** Every planned task's command, so a fix can't break earlier work; each in its own subshell, so a `cd` or `#` stays put. */
const planned = (plan: Plan) => [...new Set(plan.tasks.filter((t) => t.title !== FIX && t.title !== REPAIR).map((t) => t.verify))];
export const allChecks = (plan: Plan) => planned(plan).map((v) => `(${v}\n)`).join(" && ");
/** Every check run together (check-all, fix and repair tasks) gets commandTimeoutSeconds per check; any other command the default. */
const seconds = (plan: Plan, command: string) => (command === allChecks(plan) ? settings.commandTimeoutSeconds * planned(plan).length : undefined);
/** A friction entry, prefixed with the step and the skills that step ran on. */
const tag = (step: Step, text: string) => `[${step}: ${skillNames(step).join(", ")}] ${text}`;
/** The tail of a failed check's output, for friction; the full output still goes to debug and repair. */
const tail = (s: string) => (s.length > settings.frictionChars ? `[cut to the last ${settings.frictionChars} characters]\n${s.slice(-settings.frictionChars)}` : s);
/** The start of a debug report, for friction: it names the cause. */
const head = (s: string) => (s.length > settings.frictionChars ? `${s.slice(0, settings.frictionChars)}\n[cut to the first ${settings.frictionChars} characters]` : s);
/** A test file or a test runner's own settings, by folder or name, so the test-first check stashes everything else. */
const TEST = /(^|\/)(tests?|__tests__|spec)\/|(^|\/)test_[^/]*$|_test\.\w+$|\.(test|spec)\.\w+$|(^|\/)(conftest\.py|pytest\.ini|\.mocharc\.\w+|(vitest|jest|playwright)\.config\.\w+)$/;

/** Files that can hold a test runner's settings beside what a task adds. */
const SHARED = /(^|\/)(package\.json|tsconfig[^/]*\.json|pyproject\.toml|setup\.cfg|tox\.ini)$/;
/** Lock files and docs: no check tests them on their own. */
const PASSIVE = /(\.lockb?|(^|\/)(package-lock\.json|npm-shrinkwrap\.json|pnpm-lock\.yaml)|\.(md|rst))$/;
/** Nothing but blank and comment lines. */
const noCode = (python: string) => !/^\s*[^\s#]/m.test(python);
/** An `__init__.py` that holds no code, and held none before the task: the check may need it to start, and there is nothing in it to test. */
const marker = async ({ root, shell }: Deps, f: string) => {
  if (basename(f) !== "__init__.py" || !existsSync(join(root, f)) || !noCode(readFileSync(join(root, f), "utf8"))) return false;
  const before = await shell(`git show ${quote(`HEAD:./${f}`)}`);
  return !before.ok || noCode(before.output);
};
/** The test-first stash's message, so a resumed run finds a stash a stopped one left. */
const STASH = "orchestrator test-first";
/** A file in the git folder, as a shell word, that records the project before the run without the task's code. */
const saved = (what: "index" | "deleted" | "empty") => `"$(git rev-parse --absolute-git-dir)/orchestrator-${what}"`;
/** The whole repository, as the commit takes it, also for a project in a subfolder. */
const TOP = 'cd "$(git rev-parse --show-toplevel)" && ';
/** A value the graph's edges set before this step; missing only in a damaged or hand-edited checkpoint. */
const need = <T>(value: T | null, what: string): T => {
  if (value === null) throw new Error(`This step needs ${what}, and this run has none: start a new run`);
  return value;
};

/**
 * The contract's workflow as a graph: brainstorm (asking one question at a time) -> approve spec -> plan ->
 * approve plan -> implement and verify each task (debug on failure) -> review. It ends only on an approved
 * review or when a cap in config/config.json is hit, so no run can claim done with a failing check. A run with
 * friction (feedback, failed checks, review findings) then goes through observe, which logs what the skills got wrong.
 */
export function buildGraph(deps: Deps, checkpointer: BaseCheckpointSaver) {
  // A spec or plan sent back under a new name replaces `old`, so the first task's commit doesn't pick it up.
  const save = (dir: string, name: string, text: string, old: string | null) => {
    // A repo can commit a symlink at the spec or plan path (or its folder); inside() refuses one that leads out.
    const file = inside(deps.root, join(dir, name));
    mkdirSync(dirname(file), { recursive: true });
    writeFileSync(file, text);
    if (old && old !== join(dir, name)) rmSync(join(deps.root, old), { force: true });
    return join(dir, name);
  };
  // Resume with true to go on, or with text to send the step back with it as feedback.
  const approval = (friction: string[], file: string | null, next: string, back: string, step: Step, what: string) => {
    const reply = interrupt({ kind: "approve", file });
    return reply === true
      ? new Command({ goto: next })
      : new Command({ goto: back, update: { feedback: String(reply), friction: [...friction, tag(step, `The user sent the ${what} back: ${reply}`)] } });
  };
  const planOf = (s: { plan: Plan | null }) => need(s.plan, "a plan");
  const current = (s: { plan: Plan | null; taskIndex: number }) => need(planOf(s).tasks[s.taskIndex] ?? null, "a task");

  return new StateGraph(State)
    // Each passing task becomes a commit, so the run needs a clean tree to start from.
    .addNode("start", async (s) => {
      const status = await deps.shell("git status --porcelain");
      if (!status.ok || status.output.trim()) return { failure: `Start from a clean git tree; commit or stash first.\n${status.output}` };
      const head = await deps.shell("git rev-parse HEAD");
      if (!head.ok) return { failure: `The project needs at least one commit.\n${head.output}` };
      const base = head.output.trim();
      // using-git-worktrees as a branch: the risk is commits on main, and a branch removes it without moving --root.
      const on = await deps.shell("git symbolic-ref --quiet --short HEAD");
      const branch = `orchestrator/${slug(s.request) || "run"}-${base.slice(0, 7)}`;
      const from = on.ok ? on.output.trim() : "";
      // Already on it: a run stopped after creating its branch and before saving that, so its base branch is unknown.
      if (from === branch) return { base, branch, baseBranch: "" };
      const sw = await deps.shell(`git switch -q -c ${quote(branch)}`);
      if (!sw.ok) return { failure: `Could not create branch ${branch}: ${sw.output}` };
      return { base, branch, baseBranch: from };
    })
    .addNode("brainstorm", async (s) => {
      const r = await deps.brainstorm({ request: s.request, answers: s.answers, feedback: s.feedback, notes: s.notes, last: s.spec });
      if (!r.spec) return { question: r.question || "What should this change do?", notes: r.notes ?? s.notes };
      const name = slug(r.topic ?? s.request) || "spec"; // a title with no Latin letters slugs to ""
      let spec = r.spec;
      const friction = [...s.friction];
      if (r.design) {
        // One design system per project: reuse the first MASTER.md already there, else name a new one after the project.
        const existing = globSync(`${paths.designSystem}/*/${MASTER}`, { cwd: deps.root }).sort()[0];
        const project = slug(basename(deps.root)) || "design";
        const master = existing ?? `${paths.designSystem}/${project}/${MASTER}`;
        const found = existing ? { ok: true, output: "" } : await deps.shell(`${settings.python} ${quote(skillPath("ui-ux-pro-max/scripts/search.py"))} ${quote(r.design)} --design-system --persist -p ${quote(project)} --output-dir .`);
        if (found.ok) spec += `\n\nDesign system: ${master}\n`;
        else friction.push(tag("brainstorm", "design-system search failed: " + found.output));
      }
      const specFile = save(paths.specs, `${today()}-${name}-design.md`, spec, s.specFile);
      return { question: null, feedback: null, notes: r.notes ?? s.notes, spec, specFile, friction };
    })
    // Asking lives in its own node: a resumed node re-runs from its start, and this one has no model call to repeat.
    .addNode("ask", (s) => {
      const answer = String(interrupt({ kind: "question", text: s.question }));
      return { answers: [...s.answers, { question: need(s.question, "a question"), answer }], question: null };
    })
    // map: approveSpec>writePlan=approved; approveSpec>brainstorm=sent back
    .addNode("approveSpec", (s) => approval(s.friction, s.specFile, "writePlan", "brainstorm", "brainstorm", "spec"), { ends: ["writePlan", "brainstorm"] })
    .addNode("writePlan", async (s) => {
      const spec = need(s.spec, "a spec");
      const plan = await deps.plan({ spec, feedback: s.feedback, notes: s.notes, last: s.plan?.markdown });
      // The implementers see only the constraints, so the spec's design-system link must be in them.
      const design = spec.match(/^Design system: .+$/m)?.[0];
      if (design && !plan.constraints.split("\n").includes(design)) plan.constraints = [plan.constraints, design].filter(Boolean).join("\n");
      const checks = plan.tasks.map((t, i) => `${i + 1}. ${t.title}: \`${t.verify}\``).join("\n");
      const text = `${plan.markdown}\n\n## Checks this plan runs\n\nEach task is committed only when its command exits 0:\n\n${checks}\n`;
      const planFile = save(paths.plans, `${today()}-${slug(plan.title) || "plan"}.md`, text, s.planFile);
      return { plan, planFile, feedback: null, taskIndex: 0, attempts: 0 };
    })
    // map: approvePlan>implement=approved; approvePlan>writePlan=sent back
    .addNode("approvePlan", (s) => approval(s.friction, s.planFile, "implement", "writePlan", "plan", "plan"), { ends: ["implement", "writePlan"] })
    // What implement reports is the first attempt a failing check's debug call hears about.
    .addNode("implement", async (s) => {
      const fix = current(s).title === FIX;
      const summary = await deps.implement({ plan: planOf(s), task: current(s), notes: s.notes, fix });
      return fix ? { tried: [summary], reply: summary } : { tried: [summary] };
    })
    // verification-before-completion as code: the task's own command decides, not the model's claim.
    .addNode("verify", async (s) => {
      const task = current(s);
      const failed = (output: string, line = `"${task.title}" failed \`${task.verify}\`: ${tail(output)}`) => ({
        attempts: s.attempts + 1,
        failure: output,
        friction: [...s.friction, tag(s.attempts ? "debug" : task.title === FIX ? "fix" : "implement", line)],
      });
      const lost = (ref: string, why: string) =>
        `Could not restore the task's changes after the test-first check; they are in \`git stash list\`. In the repository's top folder, for each file \`git stash show -u --name-only${ref}\` lists, delete it if it is new, else run \`git checkout\` on it; then \`git stash pop${ref}\`, and resume: ${why}`;
      // Only this run's stash, wherever it sits: git writes "On <branch>: <message>" as the subject, worktrees share one list, and another run's stash is not ours to take.
      // Filtered by git, so a long list of other runs' stashes cannot push ours past the shell's output cap.
      const subject = `On ${s.branch}: ${STASH}`;
      const ours = async () => {
        const line = (await deps.shell(`git stash list -F --grep-reflog=${quote(subject)} --format=%gd%x09%s`)).output.split("\n").find((l) => l.endsWith(`\t${subject}`));
        return line ? ` ${quote(line.split("\t")[0]!)}` : "";
      };
      // A run stopped during the test-first check left the task's code in the stash: put it back before checking.
      const left = task.red && (await ours());
      if (left) {
        const r = await deps.shell(`git stash pop -q${left}`);
        if (!r.ok) throw new Error(lost(left, r.output));
      }
      const r = await deps.shell(task.verify, seconds(planOf(s), task.verify));
      if (!r.ok) {
        // With the default claude-code worker no debug step can install a program or change the check, so a missing one is thrown: a resume re-runs the check.
        const missing = r.output.includes("\n[exit 127]") && [...r.output.matchAll(/^\S+: (?:line )?(?:\d+: )?([^\s/:]+): (?:command )?not found$/gm)].at(-1)?.[1];
        if (missing) throw new Error(`\`${missing}\` is not installed here: install it and resume, or start a new run whose checks use an installed program`);
        return failed(r.output);
      }
      const friction = [...s.friction];
      if (task.red) {
        // test-driven-development as code: with the task's non-test changes stashed, its check must fail. The run's own spec, plan and design files are not the task's code.
        // Files the check only needs to start stay in place: without them it fails whatever the code does.
        const listed = await deps.shell("git ls-files -z --modified --others --deleted --exclude-standard");
        if (!listed.ok) throw new Error(`Could not list the task's changes: ${listed.output}`);
        const own = [paths.specs, paths.plans, paths.designSystem].map((d) => `${d}/`);
        const code: string[] = [];
        for (const f of new Set(listed.output.split("\0"))) if (f && !TEST.test(f) && !own.some((d) => f.startsWith(d)) && !(await marker(deps, f))) code.push(f);
        if (!code.length) friction.push(tag("implement", `"${task.title}" is marked test-first, but nothing outside the tests changed`));
        else {
          const passesWithout = async (files: string[]) => {
            // The project is set back to exactly this, as the check writes files too, and without the code it writes other ones: every file git does not ignore
            // (an index), the committed files the task deleted, and the empty folders, which git clean -d takes (put back with default permissions).
            // cp -p: git reads the time of the index to spot an edit made in the same second.
            // find fails on a folder it may not read, such as a container's data, and that is no reason to stop.
            // add -f for the task's files: git refuses a named one in a folder that .gitignore matches, committed or not.
            const git = `GIT_INDEX_FILE=${saved("index")} git`, paths = files.map((f) => quote(`:(literal)${f}`)).join(" ");
            const record = await deps.shell(
              `cp -p "$(git rev-parse --git-path index)" ${saved("index")} && ${git} add -Af -- ${paths} && ${git} add -A && ${TOP}git ls-files -z --deleted > ${saved("deleted")} && { find . -name .git -prune -o -type d -empty -print0 > ${saved("empty")} 2>/dev/null || true; }`,
            );
            if (!record.ok) throw new Error(`Could not record the project's files for the test-first check: ${record.output}`);
            // Not --literal-pathspecs: with it, a stash from a subfolder looks for the paths in the repository's top folder.
            // --all for the files add -f is for. Where the task made a folder of a file it also takes the ignored files in that folder; add -f has recorded them, so they come back.
            const stash = await deps.shell(`git stash push -q --all -m ${quote(STASH)} -- ${paths}`);
            if (!stash.ok) throw new Error(`Could not stash the task's changes for the test-first check: ${stash.output}`);
            const without = await deps.shell(task.verify, seconds(planOf(s), task.verify));
            // Deleted files go first, as one may stand where the task has a folder, and with them the folders this empties, which git clean leaves when they are ignored. The clean goes last: by then the task's own .gitignore is back, and what it ignores stays.
            // Twice, as the first may remove a .gitignore the check wrote. The stash is only for a run stopped before this.
            const back = await deps.shell(
              `${TOP}xargs -0 sh -c 'for f; do rm -f -- "$f" || exit 1; rmdir -p -- "$(dirname -- "$f")" 2>/dev/null; done; true' sh < ${saved("deleted")} && ${git} checkout-index -qaf && ${git} clean -fdq && ${git} clean -fdq && xargs -0 mkdir -p . < ${saved("empty")} && rm -f ${saved("index")} ${saved("deleted")} ${saved("empty")}`,
            );
            const ref = await ours();
            if (!back.ok) throw new Error(lost(ref, back.output));
            if (ref) await deps.shell(`git stash drop -q${ref}`);
            return without.ok;
          };
          if (await passesWithout(code)) {
            const why = `\`${task.verify}\` passes without the change to ${code.join(", ")}: it does not test that change.`;
            return failed(`${why} Make it fail without the change, then pass with it.`, `"${task.title}": ${why}`);
          }
          // It may have failed only for want of a setting to start with. Noted for the review, not failed: the file may as well hold what the task adds.
          const shared = code.filter((f) => SHARED.test(f)), rest = code.filter((f) => !SHARED.test(f) && !PASSIVE.test(f));
          if (shared.length && rest.length && (await passesWithout(rest)))
            friction.push(tag("implement", `"${task.title}": \`${task.verify}\` still passes without the change to ${rest.join(", ")} while the change to ${shared.join(", ")} stays: either that is where the task's behaviour is, or the check does not test ${rest.join(", ")}`));
        }
      }
      // Thrown, so a resume after switching back commits here: a person who switched branches during a stop must not get the run's commits.
      const on = (await deps.shell("git branch --show-current")).output.trim();
      if (s.branch && on !== s.branch) throw new Error(`You are on ${on || "a detached HEAD"}, not ${s.branch}: run git switch ${s.branch}, then resume`);
      const commit = await deps.shell(`git add -A && git commit -q --allow-empty -m ${quote(task.title)}`);
      // Thrown, not a failed attempt: nothing is wrong with the task, so a resume re-runs the check and the commit.
      if (!commit.ok) throw new Error(`Could not commit: ${commit.output}`);
      return { taskIndex: s.taskIndex + 1, attempts: 0, tried: [], failure: null, friction };
    })
    .addNode("debug", async (s) => {
      const summary = await deps.debug({ task: current(s), failure: need(s.failure, "a failed check"), tried: s.tried, constraints: planOf(s).constraints, notes: s.notes });
      const done = { tried: [...s.tried, summary], friction: [...s.friction, tag("debug", `The debug step reported: ${head(summary)}`)] };
      return current(s).title === FIX ? { ...done, reply: `${s.reply}\n\nAfter a failing check: ${summary}` } : done;
    })
    // A later task can break an earlier one, so every check runs again before the review.
    .addNode("checkAll", async (s) => {
      const plan = planOf(s);
      const verify = allChecks(plan);
      // The task that just passed already ran exactly this command.
      const last = plan.tasks.at(-1)!;
      if (last.verify === verify || allChecks({ ...plan, tasks: [last] }) === verify) return {};
      const r = await deps.shell(verify, seconds(plan, verify));
      if (r.ok) return {};
      const repair = { title: REPAIR, brief: `\`${verify}\` fails:\n${r.output}`, verify, red: false };
      return { plan: { ...plan, tasks: [...plan.tasks, repair] }, friction: [...s.friction, tag("implement", `A later task broke \`${verify}\`: ${tail(r.output)}`)] };
    })
    .addNode("review", async (s) => {
      const plan = planOf(s);
      const review = await deps.review({ plan, base: s.base, reply: s.reply, friction: s.friction });
      // Minor findings are reported, never fixed: a fix round for style alone cost more than the task did.
      const minor = [...new Set([...s.minor, ...review.findings.filter((f) => f.severity === "minor").map((f) => f.issue)])];
      const serious = review.findings.filter((f) => f.severity !== "minor");
      if (!serious.length) return { outcome: "done" as const, minor };
      const findings = serious.map((f) => f.issue || "(the reviewer gave no text)").join("\n");
      const friction = [...s.friction, tag("review", `Review findings: ${findings}`)];
      if (s.reviewRounds >= settings.maxReviewRounds) return { outcome: "stopped" as const, failure: findings, friction, minor };
      // Findings become one more task, checked by every planned task's command.
      const fix = { title: FIX, brief: findings, verify: allChecks(plan), red: false };
      return { reviewRounds: s.reviewRounds + 1, plan: { ...plan, tasks: [...plan.tasks, fix] }, friction, minor };
    })
    // finishing-a-development-branch's menu, in its own node so a resume re-runs no model call. The orchestrator makes no network call, so 2 prints the push.
    .addNode("finish", async (s) => {
      const answer = String(interrupt({ kind: "finish", branch: s.branch, base: s.baseBranch })).trim();
      if (answer === "2") return { finished: `Push with: git push -u origin ${s.branch}, then open a pull request against ${s.baseBranch || "your base branch"}.` };
      if (answer !== "1" || !s.baseBranch) return { finished: `Kept ${s.branch}.` };
      // Gone: a finish that merged and deleted it stopped before saving, or the person deleted it.
      if (!(await deps.shell(`git rev-parse -q --verify ${quote(`refs/heads/${s.branch}`)}`)).ok)
        return { finished: `No branch ${s.branch} is left to merge: an earlier finish merged it into ${s.baseBranch}, or it was deleted.` };
      const r = await deps.shell(`git switch -q ${quote(s.baseBranch)} && git merge -q --ff-only ${quote(s.branch)} && git branch -q -d ${quote(s.branch)}`);
      if (r.ok) return { finished: `Merged ${s.branch} into ${s.baseBranch}.` };
      await deps.shell(`git switch -q ${quote(s.branch)}`);
      return { finished: `Could not merge ${s.branch} into ${s.baseBranch}: ${r.output.trim()}. The work stays on ${s.branch}, checked out again.` };
    })
    // From verify after maxAttempts, the raw check output alone does not say which task or command failed, or what debug found.
    .addNode("stop", (s) => ({ outcome: "stopped" as const, ...(s.attempts ? { failure: `"${current(s).title}" did not pass its check \`${current(s).verify}\` in ${s.attempts} attempts; its last output:\n${s.failure}${s.attempts > 1 ? `\n\nThe last debug step reported:\n${s.tried.at(-1)}` : ""}` } : {}) }))
    // A failed observe is reported, not thrown: the run keeps its outcome and a resume does not log it twice.
    .addNode("observe", async (s) => {
      if (!s.friction.length) return {};
      try {
        return { observations: await deps.observe({ request: s.request, friction: s.friction }) };
      } catch (e) {
        console.error(`observe step failed: ${oneLine(e)}`);
        return {};
      }
    })
    .addEdge(START, "start")
    // The "// map:" lines name what takes each arrow in the repo map's diagram (scripts/repo-map.py).
    // map: start>brainstorm=on its branch; start>stop=cannot start
    .addConditionalEdges("start", (s) => (s.failure ? "stop" : "brainstorm"))
    // map: brainstorm>ask=has a question; brainstorm>approveSpec=spec ready; ask>brainstorm=your answer
    .addConditionalEdges("brainstorm", (s) => (s.question ? "ask" : "approveSpec"))
    .addEdge("ask", "brainstorm")
    .addEdge("writePlan", "approvePlan")
    .addEdge("implement", "verify")
    // map: verify>implement=next task; verify>checkAll=last task passed; verify>debug=check failed; verify>stop={maxAttempts} attempts used
    .addConditionalEdges("verify", (s) =>
      s.failure === null
        ? s.taskIndex < planOf(s).tasks.length ? "implement" : "checkAll"
        : s.attempts >= settings.maxAttempts ? "stop" : "debug",
    )
    // map: debug>verify=retry
    .addEdge("debug", "verify")
    // map: checkAll>implement=repair task; checkAll>review=all checks pass
    .addConditionalEdges("checkAll", (s) => (s.taskIndex < planOf(s).tasks.length ? "implement" : "review"))
    // map: review>implement=fix task; review>finish=approved; review>observe={maxReviewRounds} rounds used
    .addConditionalEdges("review", (s) => (s.outcome === "done" ? "finish" : s.outcome ? "observe" : "implement"))
    .addEdge("finish", "observe")
    .addEdge("stop", "observe")
    .addEdge("observe", END)
    .compile({ checkpointer });
}
