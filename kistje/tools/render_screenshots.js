// Renders the KISTJE device images in ../images/ from the device files (no Live needed).
// Usage (from this folder):  node render_screenshots.js
// Needs Node.js and Playwright with Chromium (npm install playwright && npx playwright install chromium).
//
// kj_core.js runs here against a pretend Live Set (one MIDI track with KISTJE on it) and a pretend sample
// folder: it scans the folder, adds a Drum Rack and fills the pads, exactly as it would in Live. The display
// then draws what the core sends it. Run with --test to only check the core (no image).
const fs = require("fs");
const path = require("path");

const ROOT = path.join(__dirname, "..");
const DEV = path.join(ROOT, "device");
const OUT = path.join(ROOT, "images");
const patcher = JSON.parse(fs.readFileSync(path.join(ROOT, "source", "KISTJE.maxpat"), "utf8"));
const sources = {};
for (const f of fs.readdirSync(DEV)) if (f.endsWith(".js")) sources[f] = fs.readFileSync(path.join(DEV, f), "utf8");

// ------------------------------------------------------------------ seeded random, so the image is the same every time
let seed = 5;
const random = () => { seed = (seed * 1664525 + 1013904223) % 4294967296; return seed / 4294967296; };

// ------------------------------------------------------------------ a pretend sample folder
const ROOTDIR = "Samples:/Dub Drums";
const tree = {
    "Kicks": ["Kick Deep 01.wav", "Kick Deep 02.wav", "Kick Room.wav", "BD_Tape.aif"],
    "Snares": ["Snare Rim Dub.wav", "Snare Plate.wav", "SD_Tight.wav"],
    "Hats": ["Closed Hat 1.wav", "Closed Hat 2.wav", "Open Hat Long.wav", "OH_Short.wav", "HH_Dusty.wav"],
    "Perc": ["Conga Low.wav", "Shaker Soft.wav", "Rimshot Dry.wav", "Tom Low.wav"],
    "FX": { "Cymbals": ["Ride Bell.wav", "Crash Washed.wav"] },
    "": ["Clap Wide.wav", "Clap Tight.wav", "readme.txt", "Chord Stab.wav"],
};
const VFS = {
    "Samples:": { "Dub Drums": tree },
    "Disk:": { "Music": { "Ableton": {
        "User Library": { "MaxforLive": { "KISTJE": { "": ["KISTJE.amxd", "kj_core.js", "kj_view.js"] } },
                          "Samples": { "My Kicks": ["Kick A.wav", "Kick B.wav"], "Recorded": ["Take 1.wav"] } },
        "Factory Packs": { "Drum Essentials": { "Samples": ["Kick 808.wav", "Snare 909.wav"] }, "Chop and Swing": { "Samples": ["Loop 1.wav"] } },
    } } },
};
function node(p) {
    const m = /^([^:/]+:)(.*)$/.exec(p);
    if (!m) return null;
    let n = VFS[m[1]];
    for (const part of m[2].split("/").filter(Boolean)) { if (!n || Array.isArray(n)) return null; n = n[part]; }
    return n || null;
}
function listing(p) {
    const n = node(p), out = [];
    if (!n) return out;
    if (Array.isArray(n)) { for (const f of n) out.push([f, f.endsWith(".txt") ? "TEXT" : "WAVE"]); return out; }
    for (const k of Object.keys(n)) {
        if (k === "") for (const f of n[k]) out.push([f, f.endsWith(".txt") ? "TEXT" : "WAVE"]);
        else out.push([k, "fold"]);
    }
    return out;
}
// a pretend text file (kistje_folders.txt)
const files = {};
function File(p, mode) {
    this.p = p; this.isopen = 1;
    if (mode === "read") { if (!(p in files)) { this.isopen = 0; return; } this.lines = files[p].slice(); this.position = 0; this.eof = this.lines.length; }
    else { files[p] = []; this.position = 0; this.eof = 0; }
}
File.prototype.readline = function () { return this.lines[this.position++]; };
File.prototype.writeline = function (l) { files[this.p].push(l); };
File.prototype.close = function () {};
const patcherObj = { filepath: "Disk:/Music/Ableton/User Library/MaxforLive/KISTJE/KISTJE.amxd" };
function Folder(p) { this.items = listing(p); this.i = 0; this.pathname = p; this.sync(); }
Folder.prototype.sync = function () {
    this.end = this.i >= this.items.length;
    if (!this.end) { this.filename = this.items[this.i][0]; this.filetype = this.items[this.i][1]; }
};
Folder.prototype.next = function () { this.i++; this.sync(); };
Folder.prototype.close = function () {};

// ------------------------------------------------------------------ a pretend Live Set
const set = {
    tracks: [{ name: "Drums", devices: [{ name: "KISTJE", class_name: "MxDeviceMidiEffect", type: 4, can_have_drum_pads: 0 }] }],
};
const app = { major: 12, minor: 4 };
const ids = new Map(); let nextId = 1;
function idOf(o) { if (!ids.has(o)) ids.set(o, nextId++); return ids.get(o); }
function pathOf(o) {
    function walk(node, p) {
        if (node === o) return p;
        for (const k of ["tracks", "devices", "chains"]) if (node[k]) for (let i = 0; i < node[k].length; i++) {
            const r = walk(node[k][i], p + " " + k + " " + i);
            if (r) return r;
        }
        if (node.sample && node.sample === o) return p + " sample";
        return "";
    }
    return walk(set, "live_set");
}
function resolve(p) {
    p = p.trim();
    if (p === "this_device") return set.tracks[0].devices[0];
    if (p === "live_app") return app;
    if (p.startsWith("id ")) { const n = +p.slice(3); for (const [o, i] of ids) if (i === n && pathOf(o)) return o; return null; }
    const w = p.split(/\s+/);
    let cur = set, i = 1;
    while (i < w.length) {
        if (["tracks", "devices", "chains"].includes(w[i])) { cur = cur[w[i]] && cur[w[i]][+w[i + 1]]; i += 2; }
        else { cur = cur[w[i]]; i++; }
        if (!cur) return null;
    }
    return cur;
}
const calls = [];
function LiveAPI(p) { this.path = p; }
Object.defineProperty(LiveAPI.prototype, "id", { get() { const o = resolve(this.path); return o ? idOf(o) : 0; } });
Object.defineProperty(LiveAPI.prototype, "unquotedpath", { get() { const o = resolve(this.path); return o === app ? "live_app" : pathOf(o); } });
LiveAPI.prototype.get = function (k) {
    const o = resolve(this.path);
    const v = o[k];
    if (v === undefined) return [0];
    return typeof v === "string" ? v.split(" ") : [v];
};
LiveAPI.prototype.set = function (k, v) { resolve(this.path)[k] = v; };
LiveAPI.prototype.getcount = function (k) { const o = resolve(this.path); return o && o[k] ? o[k].length : 0; };
LiveAPI.prototype.call = function (f, ...a) {
    const o = resolve(this.path);
    calls.push(f + " " + a.join(" "));
    switch (f) {
        case "get_major_version": return o.major;
        case "get_minor_version": return o.minor;
        case "insert_device": {
            const d = a[0] === "Drum Rack" ? { name: "Drum Rack", class_name: "DrumGroupDevice", type: 1, can_have_drum_pads: 1, chains: [] }
                                           : { name: "Simpler", class_name: "OriginalSimpler", type: 1, can_have_drum_pads: 0, playback_mode: 0, sample: { file_path: "" } };
            o.devices.splice(a[1] === undefined ? o.devices.length : a[1], 0, d);
            return ["id", idOf(d)];
        }
        case "insert_chain": { const c = { name: "", in_note: -1, devices: [] }; o.chains.push(c); return ["id", idOf(c)]; }
        case "replace_sample": o.sample = { file_path: a[0] }; return;
        case "delete_device": o.devices.splice(a[0], 1); return;
    }
};

const outs = [];
const env = {
    outlet: (...a) => outs.push(a), post: () => {}, setinletassist: () => {}, setoutletassist: () => {},
    arrayfromargs: (a) => Array.prototype.slice.call(a), LiveAPI, Folder, File, patcher: patcherObj,
    Math: Object.assign(Object.create(Math), { random }),
};
const core = new Function(...Object.keys(env),
    "var inlet = 0, messagename = '';" + sources["kj_core.js"] +
    ";return function (fn, args) { messagename = fn; return eval(fn).apply(null, args || []); };")(...Object.values(env));
const lastOf = (n) => { for (let i = outs.length - 1; i >= 0; i--) if (outs[i][0] === n) return outs[i]; };
// conformpath native boot, as Max does it on a Mac for a second disk
const conform = () => { const o = lastOf(4); if (o) core("nativeroot", [o[1].replace(/^Samples:/, "/Volumes/Samples")]); };

// ------------------------------------------------------------------ the session
const menu = () => { const items = []; for (const o of outs) if (o[0] === 6) { if (o[1] === "clear") items.length = 0; else if (o[1] === "append") items.push(o[2]); } return items; };
core("ready_in");
const firstMenu = menu();
const startView = lastOf(0)[2], startStatus = lastOf(1)[2];       // before any folder: the guide
core("folder_in", [ROOTDIR + "/"]);
conform();
const folderView = lastOf(0)[2], folderStatus = lastOf(1)[2], folderName = outs.filter((o) => o[0] === 3 && o[1] === "name").pop()[3], folderCount = outs.filter((o) => o[0] === 3 && o[1] === "count").pop()[3];
core("make");
const kitDevs = () => set.tracks[0].devices;
const rack = () => kitDevs()[1];
const padFile = (note) => { const c = rack().chains.find((x) => x.in_note === note); return c && c.devices[0] && c.devices[0].sample.file_path; };
core("lock", [0]);       // keep the kick
core("make");
core("rnd", [2]);         // another snare

const decode = (x) => JSON.parse(decodeURIComponent(x.replace(/_x/g, ",").replace(/_y/g, '"').replace(/_([0-9a-f]{4})/g, (m, h) => "%" + h.slice(2))));
if (process.argv.includes("--test")) {
    const assert = require("assert");
    // the list: before adding anything = User Library samples + Ableton's packs
    assert.deepStrictEqual(firstMenu, ["User Library samples", "· My Kicks", "· Recorded", "<separator>", "Ableton packs:", "· Chop and Swing", "· Drum Essentials"]);
    // after ADD FOLDER: your folder (with its folders) on top, remembered in the text file next to the device
    const m = menu();
    assert.deepStrictEqual(m.slice(0, 8), ["Dub Drums", "· FX", "· Hats", "· Kicks", "· Perc", "· Snares", "<separator>", "User Library samples"]);
    assert.deepStrictEqual(files["Disk:/Music/Ableton/User Library/MaxforLive/KISTJE/kistje_folders.txt"], ["Samples:/Dub Drums"]);
    assert.strictEqual(kitDevs().length, 2, "a Drum Rack after KISTJE");
    assert.strictEqual(rack().class_name, "DrumGroupDevice");
    assert.deepStrictEqual(rack().chains.map((c) => c.in_note).sort((a, b) => a - b), [36, 37, 38, 39, 42, 43, 46, 49]);
    for (const c of rack().chains) {
        assert.strictEqual(c.devices.length, 1);
        assert.strictEqual(c.devices[0].playback_mode, 1, "one-shot");
        assert.ok(c.devices[0].sample.file_path.startsWith("/Volumes/Samples/Dub Drums/"), c.devices[0].sample.file_path);
    }
    // by name: each pad got a sample that fits it
    assert.ok(/Kicks\/(Kick|BD)/.test(padFile(36)), padFile(36));
    assert.ok(/Snare|SD_/.test(padFile(38)), padFile(38));
    assert.ok(/Clap/.test(padFile(39)), padFile(39));
    assert.ok(/Closed Hat|HH_/.test(padFile(42)), "closed hat: " + padFile(42));
    assert.ok(/Open Hat|OH_/.test(padFile(46)), "open hat: " + padFile(46));
    assert.ok(/Rimshot|Rim/.test(padFile(37)), padFile(37));
    assert.ok(/Ride|Crash/.test(padFile(49)), padFile(49));
    assert.ok(/Perc\//.test(padFile(43)), padFile(43));
    assert.ok(!Object.values(rack().chains).some((c) => /readme/.test(c.devices[0].sample.file_path)), "only audio files");
    // lock: MAKE KIT keeps the kick
    const kick = padFile(36);
    for (let i = 0; i < 6; i++) core("make");
    assert.strictEqual(padFile(36), kick, "locked kick stays");
    // RND changes one pad only; BACK puts it back
    const before = rack().chains.map((c) => c.devices[0].sample.file_path).join("|");
    core("rnd", [5]);
    const after = rack().chains.map((c) => c.devices[0].sample.file_path);
    assert.strictEqual(after.filter((f, i) => f !== before.split("|")[i]).length, 1, "RND changes one pad");
    core("goback");
    assert.strictEqual(rack().chains.map((c) => c.devices[0].sample.file_path).join("|"), before, "BACK restores");
    // RND on a locked pad does nothing
    core("rnd", [0]);
    assert.strictEqual(padFile(36), kick);
    // a pad with its own instrument is left alone
    const perc = rack().chains.find((c) => c.in_note === 43);
    perc.devices = [{ name: "Operator", class_name: "Operator", type: 1 }];
    core("make");
    assert.strictEqual(perc.devices[0].class_name, "Operator");
    assert.ok(/PERC has its own instrument/.test(lastOf(1)[2]), lastOf(1)[2]);
    // stored state comes back (a new core reading the pattr value)
    const stored = lastOf(2)[1];
    assert.ok(stored.startsWith("kj1"));
    // BACK all the way: the Drum Rack KISTJE made is removed again
    for (let i = 0; i < 30; i++) core("goback");
    assert.strictEqual(kitDevs().length, 1, "first MAKE KIT undone = Drum Rack removed");
    // a track with another instrument: no Drum Rack is forced on it
    set.tracks[0].devices.push({ name: "Operator", class_name: "Operator", type: 1, can_have_drum_pads: 0 });
    core("make");
    assert.strictEqual(kitDevs().length, 2);
    assert.ok(/already has an instrument/.test(lastOf(1)[2]));
    set.tracks[0].devices.pop();
    // ANY SAMPLE on: any sample may land anywhere, still only audio
    core("anysample", [1]); core("lock", [0]); core("make");
    assert.ok(rack().chains.every((c) => !/readme/.test(c.devices[0].sample.file_path)));
    // picking a line in the list uses that folder; the line shows as chosen
    const fc = () => outs.filter((o) => o[0] === 3).slice(-2).map((o) => o[3]).join(" ");
    core("place", [m.indexOf("· Kicks")]); conform();
    assert.strictEqual(fc(), "Kicks 4 samples");
    core("place", [0]); conform();
    assert.strictEqual(fc(), "Dub Drums 21 samples");
    core("place", [6]);                       // a line between groups: nothing happens
    assert.strictEqual(fc(), "Dub Drums 21 samples");
    core("place", [m.indexOf("· Drum Essentials")]); conform();
    assert.strictEqual(fc(), "Drum Essentials 2 samples");
    // a new KISTJE (another Set) reads the remembered list
    core("ready_in");
    assert.strictEqual(menu()[0], "Dub Drums");
    // old Live: a clear message
    app.minor = 2; core("ready_in");
    assert.ok(/needs Live 12.4/.test(lastOf(1)[2]));
    console.log("core test ok;", calls.length, "Live API calls");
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
        ["kistje-start.png", folderView, { places: "Dub Drums", folder_name: folderName, folder_count: folderCount, status: folderStatus }],
        ["kistje.png", lastOf(0)[2], { places: "Dub Drums", folder_name: folderName, folder_count: folderCount, status: lastOf(1)[2] }],
    ];
    for (const [file, v, texts] of shots) {
        await page.reload();
        const r = await page.evaluate((o) => render(o),
            { patcher, sources, page: 0, scale: 2, setup: { view_pads: ["json(" + JSON.stringify(v) + ")"] }, texts, values: {} });
        await page.setViewportSize({ width: r.w, height: r.h });
        await page.locator("#c").screenshot({ path: path.join(OUT, file) });
        console.log(file, r.w + "x" + r.h);
    }
    await browser.close();
})();
