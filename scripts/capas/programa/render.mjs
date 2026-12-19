// Render program cover HTML files to 900x1200 JPEG.
// Usage: [W=900 H=1200] node render.mjs <file.html[#hash]> <out.jpg> [more pairs...]
import { createRequire } from "node:module";
import { existsSync } from "node:fs";
import { homedir } from "node:os";
import { resolve, join } from "node:path";
import { pathToFileURL } from "node:url";
const require = createRequire(import.meta.url);
const { chromium } = require(process.env.PLAYWRIGHT_CORE || resolve("/mnt/e/Projetos/olha-que-duas/node_modules/playwright-core"));
const exe = process.env.CHROMIUM_PATH ||
  ["chromium-1243", "chromium-1234", "chromium-1228"].map((d) => join(homedir(), ".cache/ms-playwright", d, "chrome-linux64/chrome")).find(existsSync);
const a = process.argv.slice(2);
const b = await chromium.launch({ executablePath: exe });
for (let i = 0; i < a.length; i += 2) {
  const p = await b.newPage({ viewport: { width: +(process.env.W || 900), height: +(process.env.H || 1200) } });
  const [f, hash] = a[i].split("#");
  await p.goto(pathToFileURL(resolve(f)).href + (hash ? "#" + hash : ""), { waitUntil: "networkidle" });
  await p.evaluate(() => document.fonts.ready);
  await p.waitForFunction(() => !document.querySelector("[data-fitw]") || document.body.dataset.ready === "1");
  await p.waitForTimeout(250);
  const of = await p.evaluate(() => [...document.querySelectorAll("h1,h2")].filter(e => e.scrollWidth > e.clientWidth + 2).map(e => e.textContent));
  if (of.length) console.warn("overflow:", of);
  await p.screenshot({ path: resolve(a[i + 1]), type: "jpeg", quality: 92 });
  console.log(resolve(a[i + 1]));
  await p.close();
}
await b.close();
