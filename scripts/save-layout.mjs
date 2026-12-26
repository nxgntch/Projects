#!/usr/bin/env node
// node scripts/save-layout.mjs <dir>: puts each dot's place on the code graph (x, y) in the built site's graph.json, so no
// visitor's browser works the layout out. The page itself does it once, in a headless browser. Run it after repo-map.py,
// before publishing. Needs Playwright: installed globally, NODE_PATH is that folder.
import { readFileSync, writeFileSync } from "node:fs";
import { createRequire } from "node:module";
import path from "node:path";

const LIMIT_MS = 10 * 60 * 1000; // 7,000 dots take 35 s; a page that never finishes (an empty graph) fails here
const dir = process.argv[2];
if (!dir) { console.error("usage: node scripts/save-layout.mjs <dir>"); process.exit(2); }
let chromium;
try { ({ chromium } = createRequire(import.meta.url)("playwright")); } catch (e) {
  console.error(`Playwright did not load (${e.message.split("\n")[0]}). Without this step the site works, but each first visit to the code graph waits for its layout.`);
  process.exit(1);
}
const file = path.resolve(dir, "graph.json"), graph = JSON.parse(readFileSync(file, "utf8"));
const browser = await chromium.launch();
try {
  const page = await browser.newPage();
  // A file:// page may not fetch graph.json, so both files are answered from disk at an address nothing else serves.
  for (const f of ["code-graph.html", "graph.json"]) await page.route(`http://localhost/${f}`, (r) => r.fulfill({ path: path.resolve(dir, f) }));
  await page.goto("http://localhost/code-graph.html");
  const end = await page.waitForFunction(() => /nodes$|^Couldn't/.exec(document.querySelector("#status").textContent), null, { timeout: LIMIT_MS });
  if (await end.evaluate(([s]) => s) !== "nodes") throw new Error(`the code graph did not draw: ${await page.textContent("#sheet .empty")}`);
  const places = await page.evaluate(() => net.getPositions());
  for (const n of graph.nodes) if (places[n.id]) [n.x, n.y] = [Math.round(places[n.id].x), Math.round(places[n.id].y)];
  writeFileSync(file, JSON.stringify(graph));
  console.log(`${Object.keys(places).length} places saved in ${file}`);
} finally {
  await browser.close();
}
