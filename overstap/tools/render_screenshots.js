// Tests OVERSTAP (sound engine + core script together) and renders the device image in ../images/.
// Usage (from this folder):  node render_screenshots.js          test, then render images/overstap.png
//                            node render_screenshots.js --test   test only
// Rendering needs Playwright with Chromium (npm install playwright && npx playwright install chromium).
//
// The sound engine (source/overstap.genexpr) runs through gensim.js, ov_core.js runs as in Max, and they are
// wired like in the device: core messages set the engine's params, the engine reports back 25 times a second.
const fs = require("fs");
const path = require("path");
const assert = require("assert");
const { load } = require("./gensim");

const ROOT = path.join(__dirname, "..");
const DEV = path.join(ROOT, "device");
const OUT = path.join(ROOT, "images");
const patcher = JSON.parse(fs.readFileSync(path.join(ROOT, "source", "OVERSTAP.maxpat"), "utf8"));
const sources = {};
for (const f of fs.readdirSync(DEV)) if (f.endsWith(".js")) sources[f] = fs.readFileSync(path.join(DEV, f), "utf8");

const SR = 44100, BPM = 120, SPBAR = SR * 60 / BPM * 4, BLOCK = Math.round(SR * 0.066);

function device() {
    const g = load(null, SR, 9);
    let clock = 0;
    const outs = [];
    const d = { g, outs, n: 0, playing: 1, knob: 0, ride: 0, drop: 0, view: null };
    const env = {
        outlet: (o, ...a) => {
            if (a.length === 1 && Array.isArray(a[0])) a = a[0];
            outs.push([o, ...a]);
            if (o === 0) g.P[a[0]] = a[1];
            if (o === 2) d.ride = a[1];
            if (o === 3) d.drop = a[1];
            if (o === 4) { d.knob = a[0]; core("anything", ["opt", "tens", a[0]]); g.P.p_tens = a[0]; }
            if (o === 1) d.view = a.slice(1);
        },
        post: () => {}, setinletassist: () => {}, setoutletassist: () => {},
        arrayfromargs: (...a) => (a.length === 2 && typeof a[0] === "string" ? [a[0], ...Array.from(a[1])] : Array.from(a[0])),
        Date: function () { return { getTime: () => clock }; },
        LiveAPI: function () {},
    };
    let inletNo = 0, mname = "";
    const fn = new Function(...Object.keys(env), "inlet",
        "var inlet = 0, messagename = '';" + sources["ov_core.js"] +
        ";return function (f, args, inl) { inlet = inl || 0; messagename = f; if (f === 'anything') { messagename = args[0]; return anything.apply(null, args.slice(1)); } return eval(f).apply(null, args || []); };");
    const core = fn(...Object.values(env), 0);
    d.core = core;
    d.set = (k, v) => { core("anything", ["opt", k, v]); const gk = { tens: "p_tens", fil: "a_fil", len: "p_lenidx", tails: "p_tails", chp: "a_chp", ris: "a_ris", curve: "p_curve", end: "p_end" }[k]; if (gk) g.P[gk] = v; if (k === "tens") d.knob = v; };
    d.run = (bars, onBlock) => {
        const N = Math.round(bars * SPBAR);
        let o;
        for (let i = 0; i < N; i++) {
            const p = d.n / SPBAR;
            const x = 0.3 * Math.sin(2 * Math.PI * 330 * i / SR);
            o = g.tick([x, x, (p / 64) % 1, (p * 4) % 1]);
            if (d.playing) d.n++;
            if (i % BLOCK === BLOCK - 1) {
                clock += 66;
                for (let k = 6; k >= 0; k--) core("sv", [k, o[2 + k]]);
                if (onBlock) onBlock(o, d.n / SPBAR);
            }
        }
        return o;
    };
    d.press = (k) => { d[k] = 1; core(k, [1]); };   // a click lights the button, then the core decides
    core("ready_in");
    return d;
}

// ------------------------------------------------------------------ 1. RIDE 4 bars, the button stays lit, drop on bar 4
let d = device();
d.run(0.3);
d.press("ride");
let dropBar = -1, lit = [];
d.run(4.2, (o, p) => { lit.push(d.ride); if (dropBar < 0 && o[5] > 0) dropBar = p; });
assert.ok(Math.abs(dropBar - 4) < 0.04, "drop at bar 4: " + dropBar);
assert.strictEqual(lit[5], 1, "RIDE lit while riding");
assert.strictEqual(d.ride, 0, "RIDE off after the drop");
d.core("ride", [0]);       // click on a lit button does nothing
// ------------------------------------------------------------------ 2. knob up by hand, DROP: on the bar line, knob back to 0
d.set("tens", 70);
d.run(0.3);
assert.ok(Math.abs(d.view[0] - 0.7) < 0.02, "knob tension " + d.view[0]);
d.press("drop");
assert.strictEqual(d.g.P.p_drop, 1);
let dropAt = -1;
d.run(1, (o, p) => { if (dropAt < 0 && o[5] > 1) dropAt = p; });
assert.ok(Math.abs(dropAt - 5) < 0.04, "DROP at bar 5: " + dropAt);
assert.strictEqual(d.knob, 0, "the knob goes back to 0");
assert.strictEqual(d.view[0], 0);
// ------------------------------------------------------------------ 3. Hold, then DROP twice = right now
d.set("len", 5);
d.press("ride");
d.run(5);
assert.ok(d.view[0] > 0.999 && (d.view[2] & 3) === 3, "hold at the top");
d.press("drop");
d.run(0.1);
assert.strictEqual(d.drop, 1, "DROP lit while waiting");
d.press("drop");
d.run(0.05);
assert.strictEqual(d.view[0], 0, "second DROP: right now");
// ------------------------------------------------------------------ 4. LINK: NACHTBUS switches pattern during a RIDE -> drop on that bar
d = device();
d.core("linkon", [1]);
assert.deepStrictEqual(d.outs.filter((o) => o[0] === 5).pop(), [5, 0], "asks NACHTBUS on bus A for its pattern");
const pat = (bus, slot) => d.core("list", [bus, "linkpat", slot, 1, 0, 1], 1);
pat(0, 2);
d.set("len", 4);     // 16 bars: would end on bar 16
d.run(1.0);
d.press("ride");
d.run(1.95);
pat(1, 5);           // another bus: ignored
pat(0, 2);           // same pattern (NACHTBUS repeats it every bar): ignored
d.run(0.5);
assert.strictEqual(d.drop, 0);
let at = -1;
d.run(0.5, (o, p) => { if (at < 0 && o[5] > 0) at = p; });   // now in bar 4 (3.45 .. 3.95)
assert.strictEqual(at, -1);
d.run(0.0 + 0.02);
pat(0, 3);           // NACHTBUS switches to pattern D in the last 16th of bar 4
d.run(0.2, (o, p) => { if (at < 0 && o[5] > 0) at = p; });
assert.ok(Math.abs(at - 4) < 0.04, "drop where NACHTBUS starts the new pattern: " + at);
assert.strictEqual(d.view[19], 3, "display knows pattern D");
// ------------------------------------------------------------------ 5. NEXT: in the last bar of a RIDE, OVERSTAP tells NACHTBUS the next pattern, once
d = device();
d.core("linkon", [1]);
d.set("next", 4);    // D
d.set("len", 1);     // 2 bars
d.run(0.1);
d.press("ride");
let nextAt = [];
d.run(2.1, (o, p) => { const n = d.outs.filter((x) => x[0] === 6).length; if (n > nextAt.length) nextAt.push(p); });
const sent = d.outs.filter((x) => x[0] === 6);
assert.strictEqual(sent.length, 1, "sent once");
assert.deepStrictEqual(sent[0], [6, 0, 3], "bus A, pattern D");
assert.ok(nextAt[0] > 1 && nextAt[0] < 1.2, "in the last bar: " + nextAt[0]);
// ------------------------------------------------------------------ 6. presets fill in the knobs (only after load)
const n7 = d.outs.filter((x) => x[0] === 7).length;
d.core("preset", [2]);
const pv = d.outs.filter((x) => x[0] === 7).slice(n7);
assert.strictEqual(pv.length, 11);
assert.deepStrictEqual(pv[5], [7, "chp", 70]);
d.core("preset", [0]);
assert.strictEqual(d.outs.filter((x) => x[0] === 7).length, n7 + 11, "Custom changes nothing");
const linkView = d.view.slice();
console.log("core test ok");
if (process.argv.includes("--test")) process.exit(0);

// ------------------------------------------------------------------ image: a 4-bar RIDE, 2.5 bars in, LINK on
d = device();
d.core("linkon", [1]); pat(0, 2);
d.set("chp", 40); d.set("ris", 30); d.set("curve", 1); d.set("end", 2); d.set("next", 4);
d.run(1.0);
d.press("ride");
d.run(2.45);
const rideView = d.view;
const viewSetup = [];
// replay the display: feed it the same history the core sent
const hist = d.outs.filter((o) => o[0] === 1).map((o) => o.slice(2));
(async () => {
    const { chromium } = require("playwright");
    fs.mkdirSync(OUT, { recursive: true });
    const browser = await chromium.launch();
    const page = await browser.newPage({ deviceScaleFactor: 2 });
    page.on("pageerror", (e) => console.error("page error:", e.message));
    await page.goto("file://" + path.join(__dirname, "render.html"));
    const shots = [["overstap.png", hist.slice(-150), { ride_len: 2, btn_ride: 1, fx_chp: 40, fx_ris: 30, link: 1, tension: 0, preset: 0, curve: 1, before_drop: 2, next_pat: 4 }]];
    for (const [file, h, vals] of shots) {
        await page.reload();
        const r = await page.evaluate((o) => render(o),
            { patcher, sources, page: 0, scale: 2, values: vals,
              setup: { view: h.map((a) => "show(" + a.join(",") + ")") } });
        await page.setViewportSize({ width: r.w, height: r.h });
        await page.locator("#c").screenshot({ path: path.join(OUT, file) });
        console.log(file, r.w + "x" + r.h);
    }
    await browser.close();
})();
