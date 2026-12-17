// Renders the LOGBOEK device image in ../images/ from the device files (no Live needed).
// Usage (from this folder):  node render_screenshots.js
// Needs Node.js and Playwright with Chromium (npm install playwright && npx playwright install chromium).
//
// lb_core.js runs here against a small pretend Live Set (a few tracks), so the log, timer and snapshot
// panels show what the device itself would send them after a short session.
const fs = require("fs");
const path = require("path");
const { chromium } = require("playwright");

const ROOT = path.join(__dirname, "..");
const DEV = path.join(ROOT, "device");
const OUT = path.join(ROOT, "images");
const patcher = JSON.parse(fs.readFileSync(path.join(ROOT, "source", "LOGBOEK.maxpat"), "utf8"));
const sources = {};
for (const f of fs.readdirSync(DEV)) if (f.endsWith(".js")) sources[f] = fs.readFileSync(path.join(DEV, f), "utf8");

// ------------------------------------------------------------------ a pretend session
let now = new Date(2026, 11, 14, 21, 5).getTime();
class FakeDate extends Date {
    constructor(...a) { if (a.length) super(...a); else super(now); }
    static now() { return now; }
}
function track(n, v) {
    return { name: n, mute: 0, mixer_device: { volume: { value: v }, panning: { value: 0 }, sends: [{ value: 0 }, { value: 0.2 }] } };
}
const set = {
    current_song_time: 128, signature_numerator: 4, signature_denominator: 4, cue_points: [],
    tracks: [track("Kick", 0.85), track("Bass", 0.7), track("Chords", 0.6), track("Hats", 0.55), track("Vox", 0.5)],
    return_tracks: [track("A-Reverb", 0.6), track("B-Delay", 0.6)],
    master_track: { name: "Main", mixer_device: { volume: { value: 0.85 }, panning: { value: 0 }, sends: [] } },
};
function LiveAPI(p) { this.path = p; }
function resolve(p) {
    if (p === "this_device") return null;
    const w = p.trim().split(/\s+/);
    let cur = set, i = 1;
    while (i < w.length) {
        if (w[i] === "tracks" || w[i] === "return_tracks" || w[i] === "sends") { cur = cur[w[i]][+w[i + 1]]; i += 2; }
        else { cur = cur[w[i]]; i++; }
        if (!cur) return null;
    }
    return cur;
}
Object.defineProperty(LiveAPI.prototype, "id", { get() { return resolve(this.path) ? 1 : 0; } });
LiveAPI.prototype.get = function (p) { return [resolve(this.path)[p]]; };
LiveAPI.prototype.set = function (p, v) { resolve(this.path)[p] = v; };
LiveAPI.prototype.call = function (f) { if (f === "set_or_delete_cue") set.cue_points.push({ time: set.current_song_time, name: "" }); };
LiveAPI.prototype.getcount = function (k) { const o = resolve(this.path); return o && o[k] ? o[k].length : 0; };

const outs = [];
const env = {
    outlet: (...a) => outs.push(a), post: () => {}, setinletassist: () => {}, setoutletassist: () => {},
    arrayfromargs: function () { const a = [...arguments]; return a.length === 2 && typeof a[0] === "string" ? [a[0], ...a[1]] : [...a[0]]; },
    LiveAPI, Date: FakeDate,
};
const core = new Function(...Object.keys(env),
    "var inlet = 0, messagename = '';" + sources["lb_core.js"] +
    ";return function (fn, args, inl) { inlet = inl || 0; messagename = fn; return eval(fn).apply(null, args || []); };")(...Object.values(env));

for (const c of ["mix", "solo", "dev"]) core("cat", [c, 1]);
core("ready_in");
core("text", ["Finish the break: shorter reverb tail, try the vocal chop at bar 33."], 1);
core("text", ["Intro"], 2); core("storesnap");
now += 25 * 60000;
core("select", [1]); core("text", ["Break"], 2); core("storesnap");
now += 40 * 60000;
core("cat", ["tempo", 1]); core("select", [2]); core("text", ["Drop loud"], 2); core("storesnap"); core("cat", ["tempo", 0]);
core("blocklen", [3]); core("start", [1]);
for (let i = 0; i < 20 * 240 + 2; i++) { now += 250; core("tick"); }          // a full 20 minute block
now += 3 * 60000;
core("start", [1]);
for (let i = 0; i < 7 * 240 + 52; i++) { now += 250; core("tick"); }        // 7 minutes into the next one
core("text", ["Arrange the second drop, and check the bass in mono."], 1);
core("select", [0]); core("recall");
core("select", [1]); core("recall");
for (const t of ["Finish the break", "Vocal chop at bar 33", "Bass in mono check", "Export stems for the remix"]) core("text", [t], 3);
core("toggletask", [0]);
core("want", ["mark"]); core("text", ["vocal chop here"], 3);
now += 60000; core("idea");
core("trackstatus", [2]);

// last message of each kind
const last = {};
for (const o of outs) last[o[0] + (o[1] === "textcolor" ? "c" : "")] = o;
const views = { view_timer: last[0][2], view_log: last[1][2], view_snaps: last[2][2], view_tasks: last[11][2] };
const texts = { note_text: last[4][2], note_head: last[5][2], snap_name: last[6][2], status: last[7][2] };
const textcols = { note_head: last["5c"][2] };

(async () => {
    fs.mkdirSync(OUT, { recursive: true });
    const browser = await chromium.launch();
    const page = await browser.newPage({ deviceScaleFactor: 2 });
    page.on("pageerror", (e) => console.error("page error:", e.message));
    await page.goto("file://" + path.join(__dirname, "render.html"));
    const setup = {};
    for (const k in views) setup[k] = ["json(" + JSON.stringify(views[k]) + ")"];
    const r = await page.evaluate((o) => render(o),
        { patcher, sources, page: 0, scale: 2, setup, texts, textcols, values: { btn_start: 1, block_len: 3, rest_after: 2, track_status: 2, snap_mix: 1, snap_solo: 1, snap_dev: 1 } });
    await page.setViewportSize({ width: r.w, height: r.h });
    await page.locator("#c").screenshot({ path: path.join(OUT, "logboek.png") });
    console.log("logboek.png", r.w + "x" + r.h, "jsui:", r.jsui.join(", "));
    await browser.close();
})();
