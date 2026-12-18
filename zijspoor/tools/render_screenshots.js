// Renders the ZIJSPOOR device image in ../images/ from the device files (no Live needed).
// Usage (from this folder):  node render_screenshots.js
// Needs Node.js and Playwright with Chromium (npm install playwright && npx playwright install chromium).
//
// zs_core.js runs here against a small pretend Live Set (one MIDI track with a bass clip): it takes the
// clip as source and makes variants A-D, exactly as it would in Live. The display then draws what the
// core sends it. Run with --test to only check the core (no image).
const fs = require("fs");
const path = require("path");

const ROOT = path.join(__dirname, "..");
const DEV = path.join(ROOT, "device");
const OUT = path.join(ROOT, "images");
const patcher = JSON.parse(fs.readFileSync(path.join(ROOT, "source", "ZIJSPOOR.maxpat"), "utf8"));
const sources = {};
for (const f of fs.readdirSync(DEV)) if (f.endsWith(".js")) sources[f] = fs.readFileSync(path.join(DEV, f), "utf8");

// ------------------------------------------------------------------ seeded random, so the image is the same every time
let seed = 11;
const random = () => { seed = (seed * 1664525 + 1013904223) % 4294967296; return seed / 4294967296; };

// ------------------------------------------------------------------ a pretend Live Set
function bassClip() {
    const pat = [[36, 0, 0.5], [36, 0.75, 0.25], [43, 1.5, 0.5], [36, 2, 0.5], [39, 2.75, 0.25], [41, 3.5, 0.5],
                 [36, 4, 0.5], [36, 4.75, 0.25], [43, 5.5, 0.5], [46, 6, 0.75], [43, 7, 0.25], [41, 7.5, 0.5]];
    return { name: "Bass loop", is_midi_clip: 1, length: 8, loop_start: 0, loop_end: 8,
             notes: pat.map(([p, s, d], i) => ({ note_id: i + 1, pitch: p, start_time: s, duration: d, velocity: 90 + (i % 3) * 12, mute: 0, probability: 1 })) };
}
const set = {
    view: { highlighted_clip_slot: null },
    tracks: [
        { name: "Drums", playing_slot_index: -1, clip_slots: [], devices: [{ name: "Drum Rack", can_have_drum_pads: 1 }] },
        { name: "Bass", playing_slot_index: -1, clip_slots: [], devices: [{ name: "Operator", can_have_drum_pads: 0 }] },
    ],
};
const NSCENES = 3;
for (const t of set.tracks) for (let s = 0; s < NSCENES; s++) t.clip_slots.push({ clip: null, is_triggered: 0 });
set.tracks[1].clip_slots[0].clip = bassClip();
const ids = new Map(); let nextId = 1;
function idOf(o) { if (!ids.has(o)) ids.set(o, nextId++); return ids.get(o); }
function pathOf(o) {
    for (let t = 0; t < set.tracks.length; t++) {
        if (set.tracks[t] === o) return "live_set tracks " + t;
        for (let s = 0; s < set.tracks[t].clip_slots.length; s++) if (set.tracks[t].clip_slots[s] === o) return "live_set tracks " + t + " clip_slots " + s;
    }
    return "";
}
function resolve(p) {
    p = p.trim();
    if (p.startsWith("id ")) { const n = +p.slice(3); for (const [o, i] of ids) if (i === n) return o; return null; }
    const w = p.split(/\s+/);
    let cur = set, i = 1;
    while (i < w.length) {
        if (w[i] === "tracks" || w[i] === "clip_slots" || w[i] === "devices") { cur = cur[w[i]][+w[i + 1]]; i += 2; }
        else { cur = cur[w[i]]; i++; }
        if (!cur) return null;
    }
    return cur;
}
const calls = [];
function LiveAPI(p) { this.path = p; }
Object.defineProperty(LiveAPI.prototype, "id", { get() { const o = resolve(this.path); return o ? idOf(o) : 0; } });
Object.defineProperty(LiveAPI.prototype, "unquotedpath", { get() { return pathOf(resolve(this.path)); } });
LiveAPI.prototype.get = function (k) {
    const o = resolve(this.path);
    if (k === "has_clip") return [o.clip ? 1 : 0];
    if (k === "highlighted_clip_slot") return o[k] ? ["id", idOf(o[k])] : ["id", 0];
    const v = o[k];
    return typeof v === "string" ? v.split(" ") : [v];
};
LiveAPI.prototype.set = function (k, v, ...w) {
    const o = resolve(this.path);
    if (k === "highlighted_clip_slot") o[k] = resolve("id " + w[0]); else o[k] = v;
};
LiveAPI.prototype.getcount = function (k) { const o = resolve(this.path); return o && o[k] ? o[k].length : 0; };
LiveAPI.prototype.call = function (f, ...a) {
    const o = resolve(this.path);
    calls.push(f);
    switch (f) {
        case "get_notes_extended": return JSON.stringify({ notes: o.notes.map((n) => ({ ...n })) });
        case "remove_notes_extended": o.notes = []; return;
        case "add_new_notes": o.notes = a[0].notes.map((n) => ({ ...n })); return;
        case "duplicate_clip_to": resolve(a[0]).clip = JSON.parse(JSON.stringify(o.clip)); return;
        case "delete_clip": o.clip = null; return;
        case "create_scene": for (const t of set.tracks) t.clip_slots.splice(a[0] < 0 ? t.clip_slots.length : a[0], 0, { clip: null, is_triggered: 0 }); return;
        case "delete_scene": for (const t of set.tracks) t.clip_slots.splice(a[0], 1); return;
        case "fire": { const t = set.tracks.find((tr) => tr.clip_slots.includes(o)); t.playing_slot_index = t.clip_slots.indexOf(o); return; }
        case "stop_all_clips": o.playing_slot_index = -1; return;
    }
};

const outs = [];
const env = {
    outlet: (...a) => outs.push(a), post: () => {}, setinletassist: () => {}, setoutletassist: () => {},
    LiveAPI, Math: Object.assign(Object.create(Math), { random }),
};
const core = new Function(...Object.keys(env),
    "var inlet = 0, messagename = '';" + sources["zs_core.js"] +
    ";return function (fn, args) { messagename = fn; return eval(fn).apply(null, args || []); };")(...Object.values(env));
const lastOf = (n) => { for (let i = outs.length - 1; i >= 0; i--) if (outs[i][0] === n) return outs[i]; };

// ------------------------------------------------------------------ the session
core("ready_in");
const startView = lastOf(0)[2], startStatus = lastOf(1)[2];       // before any clip: the four-step guide
set.view.highlighted_clip_slot = set.tracks[1].clip_slots[0];
core("grab");
core("stylekind", [1]);     // Dub techno
core("make");
core("lock", [1, 1]);
core("make");               // B is kept, the others are tried again
core("play", [1]);          // A plays and is selected
core("make");               // A gets new notes in place: it keeps playing and stays selected
const aStill = set.tracks[1].playing_slot_index === 1 && set.view.highlighted_clip_slot === set.tracks[1].clip_slots[1];
core("play", [2]);          // B plays

const decode = (x) => JSON.parse(decodeURIComponent(x.replace(/_x/g, ",").replace(/_y/g, '"').replace(/_([0-9a-f]{4})/g, (m, h) => "%" + h.slice(2))));
if (process.argv.includes("--test")) {
    const assert = require("assert");
    const bass = set.tracks[1].clip_slots, nm = () => bass.map((s) => s.clip && s.clip.name);
    assert.deepStrictEqual(nm().slice(0, 5), ["Bass loop", "Bass loop [A]", "Bass loop [B]", "Bass loop [C]", "Bass loop [D]"]);
    assert.strictEqual(bass.length, 5, "two scenes added");
    assert.ok(aStill, "a playing, selected variant keeps playing and stays selected after MAKE");
    let v = decode(lastOf(0)[2]);
    assert.deepStrictEqual(v.cells.map((c) => c.kind || ""), ["", "notes", "timing", "length", "gaps"]);
    for (const c of v.cells.slice(1)) assert.ok(c.notes.some((n) => n[5]), "each variant changes something");
    assert.strictEqual(bass[0].clip.notes.length, 12, "original untouched");
    assert.strictEqual(bass[4].clip.notes.length, 9, "gaps: 3 of 12 notes taken out (25%)");

    // BACK puts the variants back as before the last MAKE
    core("lock", [1, 0]);
    const before = JSON.stringify(bass.map((s) => s.clip && s.clip.notes));
    core("make");
    assert.notStrictEqual(JSON.stringify(bass.map((s) => s.clip && s.clip.notes)), before);
    core("goback");
    assert.strictEqual(JSON.stringify(bass.map((s) => s.clip && s.clip.notes)), before, "BACK restores the notes");

    // CLEAR, then a clip of something else right below: the variants still go right under the original
    core("clear");
    assert.deepStrictEqual(nm(), ["Bass loop", null, null, null, null]);
    bass[2].clip = { name: "Other", is_midi_clip: 1, length: 4, loop_start: 0, loop_end: 4, notes: [] };
    core("make");
    assert.deepStrictEqual(nm().slice(0, 6), ["Bass loop", "Bass loop [A]", "Bass loop [B]", "Bass loop [C]", "Bass loop [D]", "Other"]);
    core("goback");
    assert.deepStrictEqual(nm(), ["Bass loop", null, "Other", null, null], "BACK removes the clips and the added scenes");

    // renaming the original: ZIJSPOOR follows, variants are renamed too
    core("make");
    bass[0].clip.name = "Bass two";
    for (let i = 0; i < 24; i++) core("tick");    // the full update runs every 6 seconds
    assert.deepStrictEqual(nm().slice(0, 2), ["Bass two", "Bass two [A]"]);

    // every kind with every style
    for (let st = 0; st < 5; st++) for (let k = 0; k < 7; k++) {
        core("stylekind", [st]); for (let j = 0; j < 4; j++) core("vchange", [j, k]); core("amt", [50]); core("make");
        v = decode(lastOf(0)[2]);
        const want = ["notes", "notes", "timing", "length", "velocity", "gaps", "extra"][k];
        for (const c of v.cells.slice(1)) {
            assert.ok(c.notes.some((n) => n[5]), "style " + st + " kind " + k + " changes something");
            if (st === 0) assert.strictEqual(c.kind, want, "kind " + k);
        }
        assert.strictEqual(bass[0].clip.notes.length, 12);
    }

    // settings: a template fills them in; own settings are used
    core("stylekind", [1]);
    assert.deepStrictEqual(outs.filter((o) => o[0] === 4).slice(-6).map((o) => o[1] + "=" + o[2]).join(" "), "swing=0 offbeat=90 human=0 lens=5 accent=2 fifth=1");
    core("opt", ["lens", 1]); for (let j = 0; j < 4; j++) core("vchange", [j, 3]); core("amt", [100]); core("make");
    assert.ok(bass[1].clip.notes.every((n) => n.duration <= 0.25), "Lengths = Very short is used");
    core("opt", ["offbeat", 100]); core("opt", ["swing", 0]); for (let j = 0; j < 4; j++) core("vchange", [j, 2]); core("make");
    const moved = bass[1].clip.notes.filter((n) => !bass[0].clip.notes.some((o) => o.start_time === n.start_time && o.pitch === n.pitch));
    assert.ok(moved.filter((n) => Math.round(n.start_time * 4) % 4 === 2).length >= moved.length / 2, "Offbeat 100 moves most notes to the offbeat");

    // a drum track: other notes / octave become extra hits
    const drums = set.tracks[0].clip_slots;
    drums[0].clip = { name: "Beat", is_midi_clip: 1, length: 4, loop_start: 0, loop_end: 4,
        notes: [0, 1, 2, 3].map((b, i) => ({ note_id: i + 1, pitch: 36, start_time: b, duration: 0.25, velocity: 100, mute: 0 })) };
    set.view.highlighted_clip_slot = drums[0];
    core("stylekind", [0]); core("grab"); for (let j = 0; j < 4; j++) core("vchange", [j, j % 2]); core("make");
    v = decode(lastOf(0)[2]);
    assert.deepStrictEqual(v.cells.slice(1).map((c) => c.kind), ["extra", "extra", "extra", "extra"]);
    assert.ok(drums[1].clip.notes.every((n) => n.pitch === 36), "no other drum sounds");
    console.log("core test ok;", lastOf(1)[2]);
    process.exit(0);
}

(async () => {
    const { chromium } = require("playwright");
    fs.mkdirSync(OUT, { recursive: true });
    const browser = await chromium.launch();
    const page = await browser.newPage({ deviceScaleFactor: 2 });
    page.on("pageerror", (e) => console.error("page error:", e.message));
    await page.goto("file://" + path.join(__dirname, "render.html"));
    const shots = [
        ["zijspoor-start.png", startView, { src_name: "no clip yet", status: startStatus }, { style_kind: 0 }],
        ["zijspoor.png", lastOf(0)[2], { src_name: lastOf(3)[2], status: lastOf(1)[2] }, { lock_b: 1, set_offbeat: 90, set_lens: 5, set_accent: 2, set_fifth: 1 }],
    ];
    for (const [file, v, texts, vals] of shots) {
        await page.reload();
        const r = await page.evaluate((o) => render(o),
            { patcher, sources, page: 0, scale: 2, setup: { view_cells: ["json(" + JSON.stringify(v) + ")"] }, texts,
              values: Object.assign({ amount: 25, style_kind: 1 }, vals) });
        await page.setViewportSize({ width: r.w, height: r.h });
        await page.locator("#c").screenshot({ path: path.join(OUT, file) });
        console.log(file, r.w + "x" + r.h);
    }
    await browser.close();
})();
