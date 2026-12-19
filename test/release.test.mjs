import test from "node:test"; import assert from "node:assert/strict";
import {readFile,readdir,access} from "node:fs/promises";
import {createHash} from "node:crypto";
const root = new URL("../", import.meta.url);
const read = name => readFile(new URL(name, root));
const sha256 = buf => createHash("sha256").update(buf).digest("hex");
const notes = async () => (await read("RELEASE_NOTES_0.2.43.1.md")).toString("utf8");
const row = (text, file) => text.split("\n").find(l => l.startsWith("| `" + file + "`"));
test("install.sh and the egg match the release notes byte for byte", async () => {
  const text = await notes();
  for (const [file, label] of [["install.sh", "install.sh"], ["pterodactyl/egg-sixm.json", "egg-sixm.json"]]) {
    const buf = await read(file); const line = row(text, label);
    assert.ok(line, label);
    assert.ok(line.includes("`" + sha256(buf) + "`"), label + " SHA-256");
    assert.ok(line.includes("| " + buf.length + " |"), label + " size");
    assert.ok(!buf.includes(13), label + " has LF line endings");
  }
});
test("every asset row has a size and a 64-digit SHA-256", async () => {
  const rows = (await notes()).split("\n").filter(l => /^\| `[^`]+` /.test(l));
  assert.ok(rows.length >= 7);
  for (const l of rows) assert.match(l, /\| \d+ \| `[0-9a-f]{64}` \|$/, l);
});
test("the egg is a PTDL_v2 egg that installs and updates the Linux artifact", async () => {
  const egg = JSON.parse((await read("pterodactyl/egg-sixm.json")).toString("utf8"));
  assert.equal(egg.meta.version, "PTDL_v2");
  const vars = egg.variables.map(v => v.env_variable);
  for (const v of ["SERVER_NAME", "MAX_PLAYERS", "SIXM_AUTO_UPDATE", "SIXM_REGISTRATION_ID", "SIXM_REGISTRATION_KEY", "SIXM_VERSION", "DOWNLOAD_URL"]) assert.ok(vars.includes(v), v);
  assert.match(egg.startup, /^\.\/sixm-server\/start\.sh /);
  assert.match(egg.scripts.installation.script, /sha256sum --quiet -c SHA256SUMS/);
});
test("the installer is the official one-line installer", async () => {
  const sh = (await read("install.sh")).toString("utf8");
  assert.ok(sh.startsWith("#!/usr/bin/env bash\n"));
  assert.match(sh, /BASE=\$\{SIXM_DOWNLOADS:-https:\/\/downloads\.sixm\.win\/server\}/);
  assert.match(sh, /sha256sum --quiet -c SHA256SUMS/);
});
test("relative links resolve inside this checkout", async () => {
  const pages = (await readdir(root, {recursive: true})).map(n => n.replaceAll("\\", "/"))
    .filter(n => n.endsWith(".md") && !n.startsWith(".git/") && !n.startsWith("node_modules/"));
  for (const name of pages) {
    const page = new URL(name, root);
    for (const m of (await readFile(page, "utf8")).matchAll(/\]\(([^) ]+)\)/g)) {
      if (/^https:\/\//.test(m[1]) || m[1].startsWith("#")) continue;
      const url = new URL(m[1].split("#")[0], page);
      assert.ok(url.href.startsWith(root.href), name + ": " + m[1]); await access(url);
    }
  }
});
