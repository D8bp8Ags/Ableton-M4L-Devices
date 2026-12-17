// Renders the NACHTBUS device images in ../images/ from the device files (no Live needed).
// Usage (from this folder):  node render_screenshots.js
// Needs Node.js and Playwright with Chromium (npm install playwright && npx playwright install chromium).
const fs = require("fs");
const path = require("path");
const { chromium } = require("playwright");

const ROOT = path.join(__dirname, "..");
const DEV = path.join(ROOT, "device");
const SRC = path.join(ROOT, "source");
const OUT = path.join(ROOT, "images");

const sources = {};
for (const f of fs.readdirSync(DEV)) if (f.endsWith(".js")) sources[f] = fs.readFileSync(path.join(DEV, f), "utf8");
const main = JSON.parse(fs.readFileSync(path.join(SRC, "NACHTBUS.maxpat"), "utf8"));
const midi = JSON.parse(fs.readFileSync(path.join(SRC, "NACHTBUS MIDI.maxpat"), "utf8"));

// a playing groove: ROLL once (fixed random seed), playhead on step 6, dancer mid-move
const seqSetup = ["ready = 1", "roll()", "playing = 1", "playstate(1)", "tick(5.4)"];
const dancerSetup = ["playstate(1)", "tickpos(5.4)", "kickenv(0.8)", "hit(0)", "hit(2)",
    "for (var __i = 0; __i < 14; __i++) frame()"];
const viewSetup = ["for (var __i = 0; __i < 96; __i++) { lvl(0.25 + 0.6 * Math.abs(Math.sin(__i * 0.33)) * Math.exp(-(__i % 12) / 5)); refresh(); }"];

const meterSetup = ["grval(2.4)", "lufsval(-9.8)", "peakval(0.86)", "band(0, 0.5)", "band(1, 0.35)", "band(2, 0.18)", "band(3, 0.08)"];

const shots = [
    { file: "nachtbus-seq.png", patcher: main, page: 0 },
    { file: "nachtbus-chord.png", patcher: main, page: 3 },
    { file: "nachtbus-master.png", patcher: main, page: 6 },
    { file: "nachtbus-midi.png", patcher: midi, page: 0 },
];

(async () => {
    fs.mkdirSync(OUT, { recursive: true });
    const browser = await chromium.launch();
    const page = await browser.newPage({ deviceScaleFactor: 2 });
    page.on("pageerror", (e) => console.error("page error:", e.message));
    await page.goto("file://" + path.join(__dirname, "render.html"));
    for (const s of shots) {
        const setup = { "nb_seq.js": seqSetup, "nb_dancer.js": dancerSetup, "nb_view.js": viewSetup, "nb_meters.js": meterSetup };
        const r = await page.evaluate((o) => render(o), { patcher: s.patcher, sources, page: s.page, scale: 2, setup });
        await page.setViewportSize({ width: r.w, height: r.h });
        await page.locator("#c").screenshot({ path: path.join(OUT, s.file) });
        console.log(s.file, r.w + "x" + r.h, "jsui:", r.jsui.join(", "));
    }
    await browser.close();
})();
