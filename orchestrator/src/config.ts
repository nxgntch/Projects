import { readFileSync } from "node:fs";
import { fileURLToPath } from "node:url";
import * as z from "zod";

/** The plugin clone this runs from: config/config.json and skills/ stay the single source. */
export const repo = fileURLToPath(new URL("../../", import.meta.url));
const cfg = JSON.parse(readFileSync(`${repo}config/config.json`, "utf8"));

const steps = ["brainstorm", "plan", "implement", "fix", "debug", "review", "uiReview", "observe"] as const;
export type Step = (typeof steps)[number];

/** config/config.json's orchestrator section; strict, so a missing, misspelled or unused key fails at load. */
const Settings = z.strictObject({
  model: z.string(),
  python: z.string(),
  /** Tools a claude-code step gets: `read` always, plus `edit` when the step changes files. */
  claudeCodeTools: z.strictObject({ read: z.array(z.string()).min(1), edit: z.array(z.string()) }),
  /** Variable names (a case-insensitive regex) left out of every command the orchestrator runs: the model writes the code those commands run. */
  secretEnv: z.string(),
  /** Values (a regex) left out too, whatever the name: a URL that carries a password. */
  secretValue: z.string(),
  /** Environment variables set on every claude-code step, on top of the parent's. */
  claudeCodeEnv: z.record(z.string(), z.string()),
  /** Checkpoint file name inside paths.planning. */
  checkpointFile: z.string(),
  maxAttempts: z.number().int().positive(),
  maxReviewRounds: z.number().int().nonnegative(),
  recursionLimit: z.number().int().positive(),
  commandTimeoutSeconds: z.number().positive(),
  /** How long one claude-code step may run before it is stopped. */
  stepTimeoutSeconds: z.number().positive(),
  outputChars: z.number().int().positive(),
  /** How much a friction entry keeps of a failed check's output (the tail; debug still gets all of it) or a debug step's report (the start). */
  frictionChars: z.number().int().positive(),
  /** How much of the diff the review step sees, so it doesn't re-read whole files. */
  diffChars: z.number().int().positive(),
  /** --auto's reply to the first brainstorm question; a second question stops the run. */
  autoAnswer: z.string(),
  prompts: z.strictObject(Object.fromEntries(steps.map((s) => [s, z.array(z.string()).min(1)])) as Record<Step, z.ZodArray<z.ZodString>>),
});
export const parseSettings = (raw: unknown) => Settings.parse(raw);
export const settings = parseSettings(cfg.orchestrator);

const Paths = z.object({ specs: z.string(), plans: z.string(), planning: z.string().min(1), designSystem: z.string() });
export const parsePaths = (raw: unknown) => Paths.parse(raw);
export const paths = parsePaths(cfg.paths);

const Plugin = z.object({ skillsDir: z.string().min(1) });
export const parsePlugin = (raw: unknown) => Plugin.parse(raw);
const { skillsDir } = parsePlugin(cfg.plugin);

/** A path inside the skills folder, as config.plugin.skillsDir names it. */
export const skillPath = (p: string) => `${repo}${skillsDir.replace(/^\.\//, "").replace(/\/$/, "")}/${p}`;

/** A step's system prompt: its files from skills/, frontmatter removed. */
export function skillPrompt(step: Step): string {
  return settings.prompts[step]
    .map((f) => readFileSync(skillPath(f), "utf8").replace(/^---\n[\s\S]*?\n---\n/, ""))
    .join("\n\n");
}

/** The skills a step's prompt comes from: the first folder of each of its files. */
export const skillNames = (step: Step): string[] => [...new Set(settings.prompts[step].map((f) => f.split("/")[0]!))];
