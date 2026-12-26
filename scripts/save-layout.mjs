#!/usr/bin/env node
// node scripts/save-layout.mjs <dir>: puts every dot's place on the code graph (x, y) in the built site's graph.json, so no
// visitor's browser works the layout out. The page itself does it once, in a headless browser. Run it after repo-map.py,
// before publishing. Needs Playwright: installed globally, NODE_PATH is that folder.
import { readFileSync, renameSync, rmSync, writeFileSync } from "node:fs";
import { createRequire } from "node:module";
import path from "node:path";

const LIMIT_MS = 10 * 60 * 1000; // 7,000 dots take 35 s

async function saveLayout(chromium, dir) {
  const file = path.resolve(dir, "graph.json"), part = `${file}.part`, graph = JSON.parse(readFileSync(file, "utf8"));
  // Timed here, not in the page, which answers nothing while it is stuck in a loop.
  setTimeout(() => { console.error(`the code graph did not draw in ${LIMIT_MS / 60000} minutes`); process.exit(1); }, LIMIT_MS).unref();
  const browser = await chromium.launch();
  try {
    const page = await browser.newPage();
    // A stylesheet still loading holds back the page's scripts, and the places do not depend on the fonts.
    await page.route("**/*", (r) => r.request().resourceType() === "stylesheet" ? r.abort() : r.fallback());
    // A file:// page may not fetch graph.json, so both files are answered from disk at an address nothing else serves.
    for (const f of ["code-graph.html", "graph.json"]) await page.route(`http://localhost/${f}`, (r) => r.fulfill({ path: path.resolve(dir, f) }));
    await page.goto("http://localhost/code-graph.html", { waitUntil: "commit" });
    const end = await page.waitForFunction(() => /nodes$|^Couldn't/.exec(document.querySelector("#status")?.textContent), null, { timeout: 0 });
    if (await end.evaluate(([s]) => s) !== "nodes") throw new Error(`the code graph did not draw: ${await page.textContent("#sheet .empty")}`);
    // By ID: asked for no IDs, vis-network leaves out hidden dots, and notes start hidden.
    const places = await page.evaluate(() => net.getPositions([...G.nodes.keys()]));
    for (const n of graph.nodes) [n.x, n.y] = [Math.round(places[n.id].x), Math.round(places[n.id].y)];
    // Renamed into place: a write that fails halfway must not leave half a graph.json.
    writeFileSync(part, JSON.stringify(graph));
    renameSync(part, file);
    console.log(`${graph.nodes.length} places saved in ${file}`);
  } finally {
    rmSync(part, { force: true });
    await browser.close();
  }
}

const dir = process.argv[2];
if (!dir) { console.error("usage: node scripts/save-layout.mjs <dir>"); process.exit(2); }
let chromium;
try { ({ chromium } = createRequire(import.meta.url)("playwright")); } catch (e) {
  console.error(`Playwright did not load (${e.message.split("\n")[0]}). Without this step the site works, but each first visit to the code graph waits for its layout.`);
  process.exit(1);
}
await saveLayout(chromium, dir);
