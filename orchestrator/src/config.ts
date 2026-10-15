import { readFileSync } from "node:fs";
import { fileURLToPath } from "node:url";

/** The plugin clone this runs from: config/config.json and skills/ stay the single source. */
const repo = fileURLToPath(new URL("../../", import.meta.url));
const cfg = JSON.parse(readFileSync(`${repo}config/config.json`, "utf8"));

export type Step = "brainstorm" | "plan" | "implement" | "debug" | "review";

export const settings: {
  model: string;
  checkpointDb: string;
  maxAttempts: number;
  maxReviewRounds: number;
  recursionLimit: number;
  commandTimeoutSeconds: number;
  outputChars: number;
  /** --auto's reply to every brainstorm question. */
  autoAnswer: string;
  prompts: Record<Step, string[]>;
} = cfg.orchestrator;

export const paths: { specs: string; plans: string } = cfg.paths;

/** A step's system prompt: its files from skills/, frontmatter removed. */
export function skillPrompt(step: Step): string {
  return settings.prompts[step]
    .map((f) => readFileSync(`${repo}skills/${f}`, "utf8").replace(/^---\n[\s\S]*?\n---\n/, ""))
    .join("\n\n");
}
