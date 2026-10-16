const { test } = require("node:test");
const assert = require("node:assert");
const { execFileSync } = require("node:child_process");
const path = require("node:path");

const cli = path.join(__dirname, "..", "cli.js");

test("greets by name", () => {
  assert.strictEqual(execFileSync("node", [cli, "Ann"], { encoding: "utf8" }).trim(), "Hello, Ann!");
});
