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
    "Kicks": ["Kick Deep 01.wav", "Kick Deep 02.wav", "Kick Room.wav", "BD_Tape.aif", "Kick Top Click.wav"],
    "Snares": ["Snare Rim Dub.wav", "Snare Plate.wav", "SD_Tight.wav"],
    "Hats": ["Closed Hat 1.wav", "Closed Hat 2.wav", "Open Hat Long.wav", "OH_Short.wav", "HH_Dusty.wav", "Hat Loop 124bpm.wav"],
    "Perc": ["Conga Low.wav", "Shaker Soft.wav", "Rimshot Dry.wav", "Tom Low.wav", "Bongo Open.wav", "Cowbell.wav", "Perc Hit 2.wav"],
    "FX": { "Cymbals": ["Ride Bell.wav", "Crash Washed.wav"] },
    "": ["Clap Wide.wav", "Clap Tight.wav", "readme.txt", "Chord Stab.wav"],
};
const VFS = {
    "Samples:": { "Dub Drums": tree },
    "Disk:": { "Music": { "Ableton": {
        "User Library": { "MaxforLive": { "KISTJE": { "": ["KISTJE.amxd", "kj_core.js", "kj_view.js"] } },
                          "Samples": { "My Kicks": ["Kick A.wav", "Kick B.wav"], "Recorded": ["Take 1.wav"] } },
        "Factory Packs": { "Drum Essentials": { "Samples": ["Kick 808.wav", "Snare 909.wav"] }, "Chop and Swing": { "Samples": ["Loop 1.wav"] } },
        "Packs": { "Big Pack 2025": { "Drums": ["Kick X.wav"], "Loops": ["Loop X.wav"] } },
    } },
    "Library": { "Preferences": { "Ableton": { "Live 12.4.3": {}, "Live 12.4.17": { "": ["Library.cfg"] } } } } },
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
// Live's own list of Places and packs (Library.cfg); the newest Live version is the one that counts
files["Disk:/Library/Preferences/Ableton/Live 12.4.17/Library.cfg"] = [
    '<?xml version="1.0" encoding="UTF-8"?>',
    '<Ableton>',
    '\t<UserFolderInfo Id="1" Path="/Music/Ableton/Packs/Big Pack 2025/" DisplayName="Big Pack 2025" IconName="" />',
    '\t<UserFolderInfo Id="2" Path="/Music/Ableton/User Library/MaxforLive" DisplayName="MaxforLive" IconName="" />',
    '\t<UserFolderInfo Id="3" Path="/Volumes/Samples/Dub Drums" DisplayName="Dub &amp; Drums" IconName="" />',
    '\t<LibrarySliceInfo Id="4" Path="/Music/Ableton/Factory Packs/Drum Essentials" DisplayName="Drum Essentials" UniqueId="x" />',
    '</Ableton>'];
function File(p, mode) {
    this.p = p; this.isopen = 1;
    if (mode === "read") { if (!(p in files)) { this.isopen = 0; if (p in written) this.isopen = 1, this.lines = [], this.position = 0, this.eof = 0; return; } this.lines = files[p].slice(); this.position = 0; this.eof = this.lines.length; }
    else { files[p] = []; this.position = 0; this.eof = 0; }
}
File.prototype.readline = function () { return this.lines[this.position++]; };
File.prototype.writeline = function (l) { files[this.p].push(l); };
File.prototype.close = function () {};
File.prototype.readbytes = function () { return []; };
// a pretend buffer~: a made-up sound for each file, from its name (kick = low sine, hat = short bright noise ...)
let curSound = null;
function soundOf(mp) {
    const n = mp.toLowerCase(), sr = 44100, len = Math.round(sr * (/long|ride|crash|open/.test(n) ? 0.9 : 0.4)), x = new Array(len);
    let h = 0; for (const c of n) h = (h * 31 + c.charCodeAt(0)) % 1000;
    let r = h + 1;
    const noise = () => { r = (r * 16807) % 2147483647; return r / 1073741823 - 1; };
    const f0 = 45 + (h % 30), amp = 0.3 + (h % 50) / 100, dec = /long|open|ride|crash/.test(n) ? 3 : (/hat|hh|oh|shaker/.test(n) ? 40 : 12);
    for (let i = 0; i < len; i++) {
        const t = i / sr, env = Math.exp(-dec * t) * amp;
        x[i] = /kick|bd|tom|conga/.test(n) ? Math.sin(2 * Math.PI * f0 * t) * env : noise() * env * (/hat|hh|oh|shaker|ride|crash/.test(n) ? 1 : 0.7);
    }
    return x;
}
// pretend buffer~s by name: kistje_ana / kistje_src get a sample (one channel), kistje_mix (two channels) is written
const bufs = {}, written = {};
function Buffer(name) { this.name = name; if (!bufs[name]) bufs[name] = { ch: name === "kistje_mix" ? 2 : 1, data: [[], []], sr: 44100 }; }
Buffer.prototype.send = function (m, a) {
    const b = bufs[this.name];
    if (m === "replace") { b.data = [soundOf(a), []]; b.ch = 1; b.reads = (b.reads || 0) + 1; }
    if (m === "sizeinsamps") b.data = [new Array(a).fill(0), b.ch > 1 ? new Array(a).fill(0) : []];
    if (m === "writewave") { let pk = 0; for (const d of b.data) for (const x of d) pk = Math.max(pk, Math.abs(x)); written[a] = { frames: b.data[0].length, ch: b.ch, peak: pk }; }
};
Buffer.prototype.framecount = function () { return bufs[this.name].data[0].length; };
Buffer.prototype.channelcount = function () { return bufs[this.name].ch; };
Buffer.prototype.length = function () { return bufs[this.name].data[0].length / bufs[this.name].sr * 1000; };
Buffer.prototype.peek = function (ch, st, n) { return bufs[this.name].data[ch - 1].slice(st, st + n); };
Buffer.prototype.poke = function (ch, st, v) { const d = bufs[this.name].data[ch - 1]; for (let i = 0; i < v.length; i++) d[st + i] = v[i]; };
// Max's Task, run by hand: pump() runs short waits (listening), pumpAll() also the long one (no beat came)
let tasks = [];
function Task(fn) { this.fn = fn; }
Task.prototype.schedule = function (ms) { tasks.push({ t: this, ms: ms || 0 }); };
Task.prototype.cancel = function () { tasks = tasks.filter((x) => x.t !== this); };
function pump(all) { for (let g = 0; g < 10000 && tasks.some((x) => all || x.ms < 1000); g++) { const i = tasks.findIndex((x) => all || x.ms < 1000); const x = tasks.splice(i, 1)[0]; x.t.fn(); } }
const patcherObj = { filepath: "Disk:/Music/Ableton/User Library/MaxforLive/KISTJE/KISTJE.amxd" };
function Folder(p) { this.items = listing(p); this.i = 0; this.pathname = p; this.sync(); }
Folder.prototype.sync = function () {
    this.end = this.i >= this.items.length;
    if (!this.end) { this.filename = this.items[this.i][0]; this.filetype = this.items[this.i][1]; }
};
Folder.prototype.next = function () { this.i++; this.sync(); };
Folder.prototype.close = function () {};

// ------------------------------------------------------------------ a pretend Live Set
// Live's knobs: an inner value from min to max, and what it shows
const P = (name, min, max, value, show) => ({ name, min, max, value, show });
const items = (name, list, value) => P(name, 0, list.length - 1, value, (v) => list[Math.round(v)]);
const hz = (lo, hi) => (v) => { const f = lo * Math.pow(hi / lo, v); return f >= 1000 ? (f / 1000).toFixed(2) + " kHz" : f.toFixed(0) + " Hz"; };
const pct = (k) => (v) => (v * k).toFixed(1) + " %", db = (v) => v.toFixed(1) + " dB";
const ms = (v) => { const t = 2000 * v * v; return t >= 1000 ? (t / 1000).toFixed(2) + " s" : t.toFixed(1) + " ms"; };
const DEVS = {
    // the knobs as Live 12.4 really names them (from KISTJE's own list of a real Simpler, Glue and Drum Buss)
    "Simpler": () => ({ name: "Simpler", class_name: "OriginalSimpler", type: 1, can_have_drum_pads: 0, playback_mode: 0,
        sample: { file_path: "", gain: 0.4, length: 0, start_marker: 0, end_marker: 0 },
        parameters: [items("Device On", ["Off", "On"], 1), items("Snap", ["Off", "On"], 1), P("Sample Selector", 0, 127, 0, String),
                     P("S Start", 0, 1, 0, pct(100)), P("S Length", 0, 1, 1, pct(100)), items("S Loop On", ["Off", "On"], 0),
                     P("S Loop Length", 0, 1, 1, pct(100)), P("S Loop Fade", 0, 1, 0, pct(100)), P("Spread", 0, 100, 0, String),
                     items("Glide Mode", ["Off", "Glide", "Portamento"], 0), P("Glide Time", 0, 1, 0.5, ms),
                     P("Transpose", -48, 48, 0, (v) => Math.round(v) + " st"), P("Detune", -50, 50, 0, (v) => Math.round(v) + " ct"),
                     P("Pitch < LFO", 0, 1, 0, pct(100)), items("Pe On", ["Off", "On"], 1), P("Pe < Env", -48, 48, 0, String),
                     P("Pe Attack", 0, 1, 0, ms), P("Pe Decay", 0, 1, 0.5, ms), P("Pe Sustain", -1, 1, 0, pct(100)), P("Pe Release", 0, 1, 0.2, ms),
                     P("Volume", -36, 36, -12, db), P("Vol < Vel", 0, 1, 0.35, pct(100)), P("Vol < LFO", 0, 1, 0, pct(100)), P("Pan", -1, 1, 0, String),
                     P("Pan < Rnd", 0, 1, 0, pct(100)), P("Pan < LFO", 0, 1, 0, pct(100)), P("Ve Attack", 0, 1, 0, ms), P("Ve Decay", 0, 1, 0.5, ms),
                     P("Ve Sustain", 0, 1, 1, pct(100)), P("Ve Release", 0, 1, 0.2, ms), items("Ve Mode", ["None", "Loop", "Beat", "Sync", "Trigger"], 0),
                     P("Ve Loop", 0, 1, 0.2, ms), P("Ve Retrig", 0, 14, 0, String), P("Fade In", 0, 1, 0, ms),
                     items("Trigger Mode", ["Trigger", "Gate"], 0), P("Fade Out", 0, 1, 0, ms), items("F On", ["Off", "On"], 0),
                     items("Filter Type", ["Lowpass", "Highpass", "Bandpass", "Notch", "Morph"], 0), items("Filter Circuit - LP/HP", ["Clean", "OSR", "MS2", "SMP", "PRD"], 0),
                     items("Filter Circuit - BP/NO/Morph", ["Clean", "OSR"], 0), items("Filter Slope", ["12 dB", "24 dB"], 1),
                     P("Filter Freq", 0, 1, 1, hz(30, 22000)), P("Filter Res", 0, 1.25, 0, pct(100)), P("Filter Morph", 0, 1, 0, String),
                     P("Filter Drive", 0, 24, 0, db), items("Fe On", ["Off", "On"], 1), P("Fe < Env", -72, 72, 0, String), P("Fe Attack", 0, 1, 0, ms),
                     P("Fe Decay", 0, 1, 0.5, ms), P("Fe Sustain", 0, 1, 0, pct(100)), P("Fe Release", 0, 1, 0.2, ms), P("Filt < Key", 0, 1, 1, pct(100)),
                     P("Filt < Vel", 0, 1, 0, pct(100)), P("Filt < LFO", 0, 24, 0, String), items("L On", ["Off", "On"], 1),
                     items("L Wave", ["Sine", "Square", "Triangle", "Saw Down", "Saw Up", "Random"], 0), items("L Sync", ["Free", "Sync"], 0),
                     P("L Rate", 0, 1, 0.3, String), P("L Sync Rate", 0, 21, 0, String), P("L R < Key", 0, 1, 0, pct(100)), P("L Attack", 0, 1, 0, ms),
                     items("L Retrig", ["Off", "On"], 1), P("L Offset", 0, 360, 0, String)] }),
    "Glue Compressor": () => ({ name: "Glue Compressor", class_name: "GlueCompressor", type: 2, parameters: [
        items("Device On", ["Off", "On"], 1), P("Threshold", -40, 0, 0, db), P("Range", 0, 70, 70, db), P("Output", 0, 20, 0, db),
        items("Attack", ["0.01", "0.1", "0.3", "1", "3", "10", "30"], 3), items("Ratio", ["2", "4", "10"], 1),
        items("Release", ["0.1", "0.2", "0.4", "0.6", "0.8", "1.2", "A"], 3), P("Dry/Wet", 0, 1, 1, pct(100)), items("Peak Clip In", ["Off", "On"], 0),
        items("S/C On", ["Off", "On"], 0), P("S/C Gain", 0, 1, 0, db), P("S/C Mix", 0, 1, 1, pct(100))] }),
    "Drum Buss": () => ({ name: "Drum Buss", class_name: "DrumBuss", type: 2, parameters: [
        items("Device On", ["Off", "On"], 1), items("Compressor On", ["Off", "On"], 0), P("Drive", 0, 1, 0, pct(100)),
        items("Drive Type", ["Soft", "Medium", "Hard"], 0), P("Crunch", 0, 1, 0, pct(100)), P("Damping Freq", 0, 1, 1, hz(500, 20000)),
        P("Transients", -1, 1, 0, pct(100)), P("Boom Freq", 0, 1, 0.5, hz(30, 90)), P("Boom Amt", 0, 1, 0, pct(100)),
        P("Boom Decay", 0, 1, 0.5, pct(100)), items("Boom Audition", ["Off", "On"], 0), P("Trim", 0, 1, 0, db), P("Output", 0, 1, 0, db),
        P("Dry/Wet", 0, 1, 1, pct(100))] }),
    "Saturator": () => ({ name: "Saturator", class_name: "Saturator", type: 2, parameters: [
        items("Device On", ["Off", "On"], 1), items("Type", ["Analog Clip", "Soft Sine", "Medium Curve", "Hard Curve", "Sinoid Fold", "Digital Clip", "Waveshaper"], 0), P("Drive", -36, 36, 0, db),
        items("Color", ["Off", "On"], 0), P("Output", -36, 0, 0, db), items("Soft Clip", ["Off", "On"], 0), P("Dry/Wet", 0, 1, 1, pct(100))] }),
    "Compressor": () => ({ name: "Compressor", class_name: "Compressor2", type: 2, parameters: [
        items("Device On", ["Off", "On"], 1), P("Threshold", -70, 6, 0, db), P("Ratio", 1, 100, 4, (v) => v.toFixed(2) + " : 1"),
        P("Attack", 0, 1, 0.1, (v) => (0.01 + 1000 * v * v * v).toFixed(2) + " ms"), P("Release", 0, 1, 0.1, (v) => (1 + 3000 * v * v * v).toFixed(1) + " ms"),
        items("Auto Release On/Off", ["Off", "On"], 0), P("Output Gain", -36, 36, 0, db), items("Makeup", ["Off", "On"], 0), P("Knee", 0, 18, 6, db),
        items("Model", ["Peak", "RMS", "Expand"], 0), P("Dry/Wet", 0, 1, 1, pct(100))] }),
    "Utility": () => ({ name: "Utility", class_name: "StereoGain", type: 2, parameters: [
        items("Device On", ["Off", "On"], 1), P("Stereo Width", 0, 4, 1, pct(100)), items("Bass Mono", ["off", "on"], 0), P("Bass Freq", 0, 1, 0.3, hz(50, 500))] }),
};
const set = {
    is_playing: 0, root_note: 2, tempo: 124, view: { highlighted_clip_slot: null },
    tracks: [{ name: "Drums", devices: [{ name: "KISTJE", class_name: "MxDeviceMidiEffect", type: 4, can_have_drum_pads: 0 }],
               clip_slots: [{ clip: null }, { clip: null }] }],
};
const app = { major: 12, minor: 4 };
const ids = new Map(); let nextId = 1;
function idOf(o) { if (!ids.has(o)) ids.set(o, nextId++); return ids.get(o); }
function pathOf(o) {
    function walk(node, p) {
        if (node === o) return p;
        for (const k of ["tracks", "devices", "chains", "clip_slots", "parameters"]) if (node[k]) for (let i = 0; i < node[k].length; i++) {
            const r = walk(node[k][i], p + " " + k + " " + i);
            if (r) return r;
        }
        if (node.sample && node.sample === o) return p + " sample";
        if (node.clip && node.clip === o) return p + " clip";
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
        if (["tracks", "devices", "chains", "clip_slots", "parameters"].includes(w[i])) { cur = cur[w[i]] && cur[w[i]][+w[i + 1]]; i += 2; }
        else { cur = cur[w[i]]; i++; }
        if (!cur) return null;
    }
    return cur;
}
const calls = [];
const observers = [];
function LiveAPI(a, b) {
    if (typeof a === "function") { this.cb = a; this.path = b; observers.push(this); } else this.path = a;
}
// Live calls an observer back when its property changes (highlighted_clip_slot itself cannot be observed)
function notify(o, k) {
    // clicking a clip slot: Live reports the clip shown and the selected scene (not the slot itself)
    const told = k === "highlighted_clip_slot" ? ["detail_clip", "selected_scene"] : [k];
    for (const ob of observers) if (told.includes(ob.property) && resolve(ob.path) === o) ob.cb([ob.property, "id", 1]);
}
Object.defineProperty(LiveAPI.prototype, "id", { get() { const o = resolve(this.path); return o ? idOf(o) : 0; } });
Object.defineProperty(LiveAPI.prototype, "unquotedpath", { get() { const o = resolve(this.path); return o === app ? "live_app" : pathOf(o); } });
let gets = 0;
LiveAPI.prototype.get = function (k) {
    gets++;
    const o = resolve(this.path);
    if (k === "has_clip") return [o.clip ? 1 : 0];
    const v = o[k];
    if (v === undefined) return [0];
    if (v && typeof v === "object" && !Array.isArray(v)) return ["id", idOf(v)];
    return typeof v === "string" ? v.split(" ") : [v];
};
let sets = 0, strs = 0;
LiveAPI.prototype.set = function (k, v, ...w) { sets++; const o = resolve(this.path); if (k === "highlighted_clip_slot") { o[k] = resolve("id " + w[0]); notify(o, k); } else o[k] = v; };
LiveAPI.prototype.getcount = function (k) { const o = resolve(this.path); return o && o[k] ? o[k].length : 0; };
LiveAPI.prototype.call = function (f, ...a) {
    const o = resolve(this.path);
    calls.push(f + " " + a.join(" "));
    switch (f) {
        case "get_major_version": return o.major;
        case "get_minor_version": return o.minor;
        case "insert_device": {
            const d = a[0] === "Drum Rack" ? { name: "Drum Rack", class_name: "DrumGroupDevice", type: 1, can_have_drum_pads: 1, chains: [] }
                : a[0] === "Instrument Rack" ? { name: "Instrument Rack", class_name: "InstrumentGroupDevice", type: 1, can_have_drum_pads: 0, can_have_chains: 1, chains: [], parameters: [P("Device On", 0, 1, 1, String)] }
                : a[0] === "Audio Effect Rack" ? { name: "Audio Effect Rack", class_name: "AudioEffectGroupDevice", type: 2, can_have_drum_pads: 0, can_have_chains: 1, chains: [], parameters: [P("Device On", 0, 1, 1, String)] }
                : DEVS[a[0]]();
            o.devices.splice(a[1] === undefined ? o.devices.length : a[1], 0, d);
            return ["id", idOf(d)];
        }
        case "insert_chain": { const c = { name: "", in_note: -1, mute: 0, devices: [] }; o.chains.push(c); return ["id", idOf(c)]; }
        case "replace_sample": { const n = soundOf(a[0]).length; o.sample = { file_path: a[0], gain: 0.4, length: n, start_marker: 0, end_marker: n }; return; }
        case "create_scene": for (const t of set.tracks) t.clip_slots.splice(a[0] < 0 ? t.clip_slots.length : a[0], 0, { clip: null }); return;
        case "create_clip": o.clip = { name: "", length: a[0], notes: [], is_midi_clip: 1 }; return;
        case "get_notes_extended": return JSON.stringify({ notes: o.notes.filter((n) => n.start_time >= a[2] && n.start_time < a[2] + a[3]) });
        case "create_audio_track": {
            const t = { name: "Audio", has_audio_input: 1, devices: [], clip_slots: set.tracks[0].clip_slots.map(() => ({ clip: null })) };
            set.tracks.splice(a[0] < 0 ? set.tracks.length : a[0], 0, t); return;
        }
        case "create_audio_clip": o.clip = { name: "", file_path: a[0], is_midi_clip: 0, warping: 0, looping: 0 }; return;
        case "add_new_notes": o.notes = o.notes.concat(a[0].notes); return;
        case "fire": o.fired = 1; return;
        case "str_for_value": return o.show ? o.show(a[0]) : String(a[0]);
        case "delete_device": o.devices.splice(a[0], 1); return;
    }
};

const outs = [];
const env = {
    outlet: (...a) => outs.push(a), post: () => {}, setinletassist: () => {}, setoutletassist: () => {},
    arrayfromargs: (a) => Array.prototype.slice.call(a), LiveAPI, Folder, File, Buffer, Task, patcher: patcherObj,
    Math: Object.assign(Object.create(Math), { random }),
};
const core0 = new Function(...Object.keys(env),
    "var inlet = 0, messagename = '';" + sources["kj_core.js"] +
    ";return function (fn, args) { messagename = fn; return eval(fn).apply(null, args || []); };")(...Object.values(env));
const core = (fn, args) => { const r = core0(fn, args); pump(); return r; };
const lastOf = (n) => { for (let i = outs.length - 1; i >= 0; i--) if (outs[i][0] === n) return outs[i]; };
// conformpath native boot, as Max does it on a Mac for a second disk
const conform = () => { const o = lastOf(4); if (o) core("nativeroot", [o[1].replace(/^Samples:/, "/Volumes/Samples")]); };

// ------------------------------------------------------------------ the session
const menu = () => { const items = []; for (const o of outs) if (o[0] === 6) { if (o[1] === "clear") items.length = 0; else if (o[1] === "append") items.push(o[2]); } return items; };
core("genre_in", [0]); core("kitsound", [1]); core("amount_in", [50]); core("swing_in", [0]);     // Live sends the saved menu values first
core("ready_in");
const firstMenu = menu();
const startView = lastOf(0)[2], startStatus = lastOf(1)[2];       // before any folder: the guide
core("folder_in", [ROOTDIR + "/"]);
conform();
const folderView = lastOf(0)[2], folderStatus = lastOf(1)[2], folderName = outs.filter((o) => o[0] === 3 && o[1] === "name").pop()[3], folderCount = outs.filter((o) => o[0] === 3 && o[1] === "count").pop()[3];
core("make");
const kitDevs = () => set.tracks[0].devices;
// the Drum Rack of the kit in use: inside KISTJE KITS, the chain that is on
const rack = () => { const t = kitDevs()[1]; if (t && t.class_name === "InstrumentGroupDevice") { const c = t.chains.find((x) => !x.mute); return c && c.devices[0]; } return t; };
const padFile = (note) => { const c = rack().chains.find((x) => x.in_note === note); return c && c.devices[0] && c.devices[0].sample.file_path; };
core("lock", [0]);       // keep the kick
core("make");
core("rnd", [2]);         // another snare

const decode = (x) => JSON.parse(decodeURIComponent(x.replace(/_x/g, ",").replace(/_y/g, '"').replace(/_([0-9a-f]{4})/g, (m, h) => "%" + h.slice(2))));
if (process.argv.includes("--test")) {
    const assert = require("assert");
    // the list: before adding anything = User Library samples + Ableton's packs
    assert.deepStrictEqual(firstMenu, ["Big Pack 2025", "· Drums", "· Loops", "<separator>", "Dub & Drums", "· FX", "· Hats", "· Kicks", "· Perc", "· Snares", "<separator>", "User Library samples", "· My Kicks", "· Recorded", "<separator>", "Ableton packs:", "· Drum Essentials"]);
    // after ADD FOLDER: your folder (with its folders) on top, remembered in the text file next to the device
    const m = menu();
    assert.deepStrictEqual(m.slice(0, 11), ["Dub Drums", "· FX", "· Hats", "· Kicks", "· Perc", "· Snares", "<separator>", "Big Pack 2025", "· Drums", "· Loops", "<separator>"]);
    assert.ok(!m.includes("Dub & Drums"), "a Place you also added is listed once");
    assert.deepStrictEqual(files["Disk:/Music/Ableton/User Library/MaxforLive/KISTJE/kistje_folders.txt"], ["Samples:/Dub Drums"]);
    // the KIT SOUND devices go on once, all five; CLEAN switches on only the Glue
    const KS = ["KISTJE Buss", "KISTJE Comp", "KISTJE Glue", "KISTJE Saturator", "KISTJE Wide"];
    const ksDevs = () => (kitDevs()[2] && kitDevs()[2].chains ? kitDevs()[2].chains[0].devices : []);
    const onNames = () => ksDevs().filter((d) => d.parameters[0].value === 1).map((d) => d.name);
    const kdev = (n) => ksDevs().find((d) => d.name === n);
    assert.deepStrictEqual(kitDevs().slice(2).map((d) => d.name), ["KISTJE KIT SOUND"], "a Drum Rack after KISTJE, then the KIT SOUND rack");
    assert.deepStrictEqual(ksDevs().map((d) => d.name), KS, "the five KIT SOUND devices in it");
    assert.deepStrictEqual(onNames(), ["KISTJE Glue"]);
    assert.strictEqual(rack().class_name, "DrumGroupDevice");
    assert.deepStrictEqual(rack().chains.map((c) => c.in_note).sort((a, b) => a - b), [36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 49]);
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
    assert.ok(stored.startsWith("kj2"));
    // BACK all the way: the Drum Rack KISTJE made is removed again
    for (let i = 0; i < 30; i++) core("goback");
    assert.strictEqual(kitDevs().length, 1, "first MAKE KIT undone = Drum Rack and KIT SOUND devices removed");
    // a track with another instrument: no Drum Rack is forced on it
    set.tracks[0].devices.push({ name: "Operator", class_name: "Operator", type: 1, can_have_drum_pads: 0 });
    core("make");
    assert.strictEqual(kitDevs().length, 2);
    assert.ok(/already has an instrument/.test(lastOf(1)[2]));
    set.tracks[0].devices.pop();
    // MIX: any sample may land anywhere, still only audio
    core("anysample", [1]); core("lock", [0]); core("make");
    assert.ok(rack().chains.every((c) => !/readme/.test(c.devices[0].sample.file_path)));
    core("anysample", [0]); core("make");
    // the first MAKE KIT also made a starter beat, and it plays
    const slots = set.tracks[0].clip_slots, beats = slots.filter((x) => x.clip && /KISTJE beat/.test(x.clip.name));
    assert.ok(beats.length >= 1, "starter beat clip");
    assert.ok(beats[0].clip.notes.filter((n) => n.pitch === 36).length >= 4, "kick on every beat");
    assert.ok(beats[0].fired);
    core("beatclip");
    assert.strictEqual(slots.filter((x) => x.clip && /KISTJE beat/.test(x.clip.name)).length, beats.length + 1, "a beat clip more");
    // MIX READY (on by default): hats choke each other, gain set from the loudness, kick tuned to the key (D)
    const chainOf = (note) => rack().chains.find((c) => c.in_note === note);
    assert.strictEqual(chainOf(42).choke_group, 1); assert.strictEqual(chainOf(46).choke_group, 1);
    assert.ok(rack().chains.some((c) => c.devices[0].sample && Math.abs(c.devices[0].sample.gain - 0.4) > 0.01), "loudness matched with the sample's gain");
    const kickSim = chainOf(36).devices[0], tpKnob = () => kickSim.parameters.find((x) => x.name === "Transpose"), tp = tpKnob().value;
    assert.ok(Math.abs(tp) <= 6, "kick transposed by at most 6 st: " + tp);
    core("sound", [0]);
    assert.strictEqual(chainOf(42).choke_group, 0); assert.strictEqual(tpKnob().value, 0);
    core("sound", [1]);
    // MIX READY per pad: low end cut on all but the kick, tails cut to beats at the tempo (124 BPM)
    const prm = (dev, n) => dev.parameters.find((x) => x.name === n);
    const shownAs = (dev, n) => { const q = prm(dev, n); return q.show(q.value); };
    assert.ok(parseFloat(shownAs(chainOf(36).devices[0], "Filter Freq")) <= 35, "kick only loses the rumble");
    const sn = chainOf(38).devices[0];
    assert.strictEqual(prm(sn, "F On").value, 1); assert.strictEqual(shownAs(sn, "Filter Type"), "Highpass");
    assert.ok(Math.abs(parseFloat(shownAs(sn, "Filter Freq")) - 206) <= 4, "snare low cut " + shownAs(sn, "Filter Freq"));
    const hh = chainOf(42).devices[0];
    assert.ok(Math.abs(parseFloat(shownAs(hh, "Filter Freq")) - 1.38) <= 0.03, "hat low cut " + shownAs(hh, "Filter Freq"));
    const oh = chainOf(46).devices[0];
    if (/Long|Open/.test(oh.sample.file_path)) {        // 0.9 s long, 0.79 beat at 124 = 382 ms -> 42.5 %
        assert.ok(Math.abs(oh.sample.end_marker / oh.sample.length * 100 - 42.5) < 1, "open hat tail " + oh.sample.end_marker + " of " + oh.sample.length);
        assert.strictEqual(oh.sample.start_marker, 0);
        assert.ok(parseFloat(shownAs(oh, "Fade Out")) > 100, "fade out " + shownAs(oh, "Fade Out"));
    }
    // GENRE techno: KIT SOUND becomes PUNCHY (Drum Buss tuned to the key + Glue), picks by listening, its own beat
    core("genre_in", [1]);
    assert.deepStrictEqual(outs.filter((o) => o[0] === 7).pop(), [7, "set", 2]);
    assert.ok(/GENRE TECHNO/.test(lastOf(1)[2]), lastOf(1)[2]);
    // PUNCHY = Compressor > Saturator as a clipper, both keep the volume
    assert.deepStrictEqual(onNames(), ["KISTJE Comp", "KISTJE Saturator"]);
    const cp = kdev("KISTJE Comp"), cl = kdev("KISTJE Saturator");
    const devCalls = calls.filter((c) => /insert_device|delete_device/.test(c)).length;
    assert.strictEqual(shownAs(cp, "Model"), "Peak"); assert.ok(Math.abs(parseFloat(shownAs(cp, "Ratio")) - 4) < 0.05, shownAs(cp, "Ratio"));
    assert.ok(Math.abs(parseFloat(shownAs(cp, "Attack")) - 0.01) < 0.02, shownAs(cp, "Attack"));
    assert.ok(Math.abs(parseFloat(shownAs(cp, "Release")) - 30) < 1, shownAs(cp, "Release"));
    // kit -26 dB (MIX READY kick -14 + Simpler -12); 1.25 dB off at AMOUNT 50 -> threshold -26 + 4.5, Output Gain 1.3
    assert.ok(Math.abs(parseFloat(shownAs(cp, "Threshold")) + 21.5) < 0.4, shownAs(cp, "Threshold"));
    assert.ok(Math.abs(parseFloat(shownAs(cp, "Output Gain")) - 1.3) < 0.15, shownAs(cp, "Output Gain"));
    assert.strictEqual(prm(cp, "Makeup").value, 0);
    // the clipper: peaks about -16 dB, 3 dB of them cut -> drive 19 dB, output -19 dB
    assert.strictEqual(shownAs(cl, "Type"), "Digital Clip");
    assert.ok(Math.abs(parseFloat(shownAs(cl, "Drive")) - 19) < 0.3, shownAs(cl, "Drive"));
    assert.ok(Math.abs(parseFloat(shownAs(cl, "Output")) + 19) < 0.3, shownAs(cl, "Output"));
    // CLEAN = the glue with the techno timing (4:1, 3 ms, 0.4 s); it keeps the volume: the threshold follows
    // the kit (-26, plus 1.8 dB for 2.5 dB off at AMOUNT 50) and Output gives the 2.5 dB back
    core("kitsound", [1]);
    assert.deepStrictEqual(onNames(), ["KISTJE Glue"]);
    assert.strictEqual(calls.filter((c) => /insert_device|delete_device/.test(c)).length, devCalls, "switching adds or removes no devices"); assert.ok(devCalls >= 5);
    assert.strictEqual(shownAs(kdev("KISTJE Glue"), "Ratio"), "4"); assert.strictEqual(shownAs(kdev("KISTJE Glue"), "Release"), "0.4");
    assert.ok(Math.abs(parseFloat(shownAs(kdev("KISTJE Glue"), "Output")) - 2.5) < 0.15, "glue makeup on Output: " + shownAs(kdev("KISTJE Glue"), "Output"));
    assert.strictEqual(shownAs(kdev("KISTJE Glue"), "Attack"), "3");
    assert.ok(Math.abs(parseFloat(shownAs(kdev("KISTJE Glue"), "Threshold")) + 24.2) < 0.3, shownAs(kdev("KISTJE Glue"), "Threshold"));
    // louder Simpler on the kick = higher threshold (same pressing, same volume)
    const kv = prm(chainOf(36).devices[0], "Volume"); kv.value = -6; core("amount_in", [51]); pump(true);
    assert.ok(Math.abs(parseFloat(shownAs(kdev("KISTJE Glue"), "Threshold")) + 18.3) < 0.4, "follows the kit: " + shownAs(kdev("KISTJE Glue"), "Threshold"));
    kv.value = -12; core("amount_in", [50]); pump(true);
    // techno: hats cut from about 960 Hz
    assert.ok(Math.abs(parseFloat(shownAs(chainOf(42).devices[0], "Filter Freq")) - 958) <= 15, "techno hat " + shownAs(chainOf(42).devices[0], "Filter Freq"));
    core("kitsound", [2]);
    core("make");
    assert.ok(/MAKE KIT TECHNO: \d+ pads? new/.test(lastOf(1)[2]), lastOf(1)[2]);
    core("beatclip");
    assert.ok(set.tracks[0].clip_slots.some((x) => x.clip && /KISTJE techno beat/.test(x.clip.name)));
    // KIT SOUND by hand: WIDE = Glue + Utility (bass in the middle); AMOUNT changes it; OFF takes it away
    core("kitsound", [4]);
    assert.deepStrictEqual(onNames(), ["KISTJE Glue", "KISTJE Wide"]);
    const ut = kdev("KISTJE Wide");
    assert.strictEqual(prm(ut, "Bass Mono").value, 1);
    assert.ok(Math.abs(parseFloat(shownAs(ut, "Stereo Width")) - 130) < 1, shownAs(ut, "Stereo Width"));
    core("amount_in", [100]); pump(true);
    assert.ok(Math.abs(parseFloat(shownAs(ut, "Stereo Width")) - 160) < 1, shownAs(ut, "Stereo Width"));
    core("kitsound", [3]);
    assert.deepStrictEqual(onNames(), ["KISTJE Buss", "KISTJE Glue", "KISTJE Saturator"]);
    const bu = kdev("KISTJE Buss");
    assert.strictEqual(shownAs(bu, "Drive Type"), "Soft"); assert.strictEqual(prm(bu, "Compressor On").value, 0);
    assert.strictEqual(prm(bu, "Boom Amt").value, 0);
    assert.strictEqual(shownAs(kdev("KISTJE Saturator"), "Type"), "Analog Clip"); assert.strictEqual(prm(kdev("KISTJE Saturator"), "Color").value, 1);
    core("kitsound", [0]);
    assert.deepStrictEqual(onNames(), [], "OFF: all KIT SOUND devices switched off");
    assert.strictEqual(kitDevs().length, 3); assert.strictEqual(ksDevs().length, 5);
    // a device of your own after them is never touched
    kitDevs().push({ name: "My EQ", class_name: "Eq8", type: 2, parameters: [] });
    core("kitsound", [1]);
    assert.deepStrictEqual(kitDevs().slice(2).map((d) => d.name), ["KISTJE KIT SOUND", "My EQ"]); assert.deepStrictEqual(onNames(), ["KISTJE Glue"]);
    kitDevs().pop();
    // every genre: a four-bar beat in its own groove
    const lastClip = () => set.tracks[0].clip_slots.filter((x) => x.clip).pop().clip;
    const at = (c, pitch) => c.notes.filter((n) => n.pitch === pitch).map((n) => Math.round(n.start_time * 8) / 8);   // lo-fi plays a little loose
    for (let g = 1; g <= 15; g++) {
        core("genre_in", [g]); core("beatclip");
        const c = lastClip();
        assert.strictEqual(c.length, 16, "four bars");
        assert.ok([0, 4, 8, 12].every((t) => at(c, 36).includes(t)), "kick on 1 of every bar, genre " + g + ": " + at(c, 36) + " pads " + set.tracks[0].devices.length);
        if (g === 4) assert.ok([38, 39].some((p) => at(c, p).includes(2) && at(c, p).includes(6)), "trap: clap on 3");
        if (g === 6) assert.ok(at(c, 36).includes(2.5) || at(c, 36).includes(6.5), "drum & bass: kick on the and of 3");
        if (g === 2) assert.ok(at(c, 46).some((t) => Math.abs(t - 0.5) < 0.01), "house: open hat on the offbeat");
    }
    // melodic techno: a quick attack and a slower release
    core("genre_in", [9]); core("kitsound", [1]);
    const mg = kdev("KISTJE Glue");
    assert.strictEqual(shownAs(mg, "Attack"), "1"); assert.strictEqual(shownAs(mg, "Release"), "0.6");
    // velocity: kick, clap and snare flat (100, accents 110, soft 80, 90 in a fill); the hats of
    // melodic techno have a touch (the offbeat loud, the rest soft)
    core("beatclip");
    assert.ok(lastClip().notes.filter((n) => [36, 38, 39].includes(n.pitch)).every((n) => [80, 90, 100, 110].includes(n.velocity)), "flat kick, clap, snare");
    const hv = [];
    for (let i = 0; i < 8; i++) { core("beatclip"); for (const n of lastClip().notes) if (n.pitch === 42 || n.pitch === 44) hv.push(n.velocity); }
    assert.ok(new Set(hv).size >= 3 && Math.max(...hv) >= 100 && Math.min(...hv) < 70, "melodic techno hats: loud and soft " + [...new Set(hv)]);
    core("genre_in", [3]); core("beatclip");
    assert.ok(lastClip().notes.some((n) => ![58, 92, 112].includes(n.velocity)), "hip hop keeps its played feel");
    // SWING: ON = the in-between 16ths come later, OFF = straight, AUTO = as often as the genre (trance: never)
    // (house plays its percussion a little late on purpose: not counted here)
    const offs = (c) => c.notes.filter((n) => ![40, 41, 43].includes(n.pitch)).map((n) => (n.start_time * 4) % 1).filter((x) => x > 0.01 && x < 0.99);
    core("genre_in", [2]); core("swing_in", [2]); core("beatclip");
    assert.ok(/swing$/.test(lastClip().name) && offs(lastClip()).length > 0, "house ON swings: " + lastClip().name);
    core("swing_in", [1]); core("beatclip");
    assert.ok(!/swing/.test(lastClip().name) && offs(lastClip()).length === 0, "OFF is straight");
    core("swing_in", [0]); core("genre_in", [13]);
    for (let i = 0; i < 5; i++) { core("beatclip"); assert.strictEqual(offs(lastClip()).length, 0, "trance AUTO is straight"); }
    let sw = 0; core("genre_in", [2]);
    for (let i = 0; i < 40; i++) { core("beatclip"); if (/swing$/.test(lastClip().name)) sw++; }
    assert.ok(sw > 12 && sw < 36, "house AUTO swings about 60 % of the time: " + sw + " of 40");
    // names: a loop, an open bongo and a kick top are not single hits for those pads
    const sc = (f) => core("scores", [f]);
    assert.strictEqual(sc("Hats/Hat Loop 124bpm.wav")[4], 1, "a hat loop only when nothing else fits");
    assert.strictEqual(sc("Perc/Bongo Open.wav")[6], 0, "an open bongo is no open hat");
    assert.strictEqual(sc("Kicks/Kick Top Click.wav")[0], 1, "a kick top is no whole kick");
    assert.ok(sc("FX/Cymbals/Ride Bell.wav")[7] > sc("FX/Cymbals/Crash Washed.wav")[7], "the ride first");
    assert.deepStrictEqual(sc("Chord Stab.wav"), [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]);
    // the extra pads: a shaker, a tom and a conga go to their own pad first (PERC takes them only when nothing else fits)
    const best = (f) => { const v = sc(f); return v.indexOf(Math.max(...v)); };
    assert.strictEqual(best("Perc/Shaker Soft.wav"), 8, "shaker on SHAKER");
    assert.strictEqual(best("Perc/Tom Low.wav"), 11, "tom on TOM");
    assert.strictEqual(best("Perc/Conga Low.wav"), 9, "conga on PERC 2");
    assert.ok(sc("Perc/Conga Low.wav")[5] > 0, "a conga can still go on PERC");
    assert.ok(sc("Hats/Closed Hat 2.wav")[10] >= 4, "a closed hat fits TOP HAT too");
    // afro house: over 20 beats the extra layers play, a cymbal starts the clip, and the fourth bar has fills
    core("genre_in", [12]);
    let xl = { 40: 0, 41: 0, 44: 0, 45: 0 }, cym = 0;
    for (let i = 0; i < 20; i++) {
        core("beatclip"); const c = lastClip();
        for (const k of Object.keys(xl)) if (c.notes.some((n) => n.pitch === Number(k))) xl[k]++;
        if (c.notes.some((n) => n.pitch === 49 && n.start_time === 0)) cym++;
    }
    assert.ok(Object.values(xl).filter((v) => v > 0).length >= 3, "afro: extra layers " + JSON.stringify(xl));
    assert.ok(cym >= 4, "a cymbal on the first beat (when the groove has no ride): " + cym);
    for (let i = 0; i < 8; i++) core("make");
    const onPads = rack().chains.map((c) => c.in_note + " " + c.devices[0].sample.file_path).join("|");
    assert.ok(!/Loop|Kick Top/.test(onPads), "no loops or layers on the pads: " + onPads);
    assert.ok(!/Bongo/.test(padFile(46) || ""), "no bongo on OP HAT");
    core("genre_in", [0]); core("kitsound", [1]); core("amount_in", [50]); pump(true);
    // SIMILAR / OTHER: listen, then load the closest / the most different
    core("lock", [0]);
    core("rndmode", [1]); const h0 = chainOf(42).devices[0].sample.file_path; core("rnd", [4]);
    assert.notStrictEqual(chainOf(42).devices[0].sample.file_path, h0);
    assert.ok(/SIMILAR CL HAT: 1 pad new/.test(lastOf(1)[2]), lastOf(1)[2]);
    core("rndmode", [2]); core("rnd", [2]);
    assert.ok(/OTHER SNARE: 1 pad new/.test(lastOf(1)[2]), lastOf(1)[2]);
    core("rndmode", [0]);
    // NOW (the default): right away, also while Live plays
    set.is_playing = 1;
    { const s1 = chainOf(38).devices[0].sample.file_path; core("rnd", [2]); assert.notStrictEqual(chainOf(38).devices[0].sample.file_path, s1, "NOW: at once"); }
    // BEAT: while Live plays, a change waits for the next beat
    core("kitwhen", [1]);
    const s0 = chainOf(38).devices[0].sample.file_path;
    core("rnd", [2]);
    assert.strictEqual(chainOf(38).devices[0].sample.file_path, s0, "waits");
    assert.ok(/next beat/.test(lastOf(1)[2]));
    core("beat");
    assert.notStrictEqual(chainOf(38).devices[0].sample.file_path, s0, "changed on the beat");
    core("kitwhen", [0]);
    // a kit switch happens right away (NOW), or on the beat with BEAT
    core("kit", [1]); assert.ok(!/next beat/.test(lastOf(1)[2]), "kit NOW: " + lastOf(1)[2]);
    core("kitwhen", [1]); core("kit", [0]); assert.ok(/Kit A on the next beat/.test(lastOf(1)[2]), lastOf(1)[2]);
    core("beat"); core("kitwhen", [0]);
    // BEAT: two switches before the beat (A -> B -> C) and a save in between keep every kit's own samples
    { const ks = () => core("(function () { return JSON.stringify(kits); })");
      core("kit", [1]); const k0 = ks(); const rB = rack().chains.map((c) => c.devices[0] && c.devices[0].sample.file_path).join("|");
      core("kitwhen", [1]); core("kit", [2]); core("kit", [0]); core("store"); core("beat");
      assert.strictEqual(ks(), k0, "kits unchanged by switches waiting for the beat");
      assert.ok(/Kit A/.test(lastOf(1)[2]), lastOf(1)[2]);
      core("kit", [1]); core("kit", [0]); core("kit", [1]); core("beat");
      assert.strictEqual(rack().chains.map((c) => c.devices[0] && c.devices[0].sample.file_path).join("|"), rB, "kit B as it was");
      assert.strictEqual(ks(), k0);
      core("kitwhen", [0]); }
    set.is_playing = 0;
    // hearts: a favourite is remembered in a file; SAMPLES FROM HEARTS uses only favourites
    core("heart", [0]);
    const hf = files["Disk:/Music/Ableton/User Library/MaxforLive/KISTJE/kistje_hearts.txt"];
    assert.strictEqual(hf.length, 1);
    const fav = chainOf(36).devices[0].sample.file_path;
    core("source", [1]); core("make");
    assert.strictEqual(chainOf(36).devices[0].sample.file_path, fav);
    assert.ok(/Nothing in your favourites fits/.test(lastOf(1)[2]), lastOf(1)[2]);
    core("source", [0]);
    // kits: B starts as a copy, changes on its own, A comes back
    core("ready_in");
    const kitA = rack().chains.map((c) => c.devices[0].sample.file_path).join("|");
    const KR = kitDevs()[1];
    assert.strictEqual(KR.name, "KISTJE KITS"); assert.strictEqual(KR.class_name, "InstrumentGroupDevice");
    const nLoads = () => calls.filter((c) => /^replace_sample/.test(c)).length;
    const pk = () => core("(function () { return playKit; })"), ck = () => core("(function () { return curKit; })");
    core("kit", [0]);
    { const l0 = nLoads(); core("kit", [1]);
      // a new kit is a copy: nothing loaded, kit A's Drum Rack plays on
      assert.strictEqual(nLoads(), l0, "a new kit loads nothing");
      assert.strictEqual(KR.chains.filter((c) => c.devices.length).length, 1, "no Drum Rack for B yet");
      assert.strictEqual(ck(), 1); assert.strictEqual(pk(), 0);
      assert.ok(/copy of kit A/.test(lastOf(1)[2]), lastOf(1)[2]);
      // C too, and back to A: nothing loaded
      core("kit", [2]); core("kit", [0]); core("kit", [1]);
      assert.strictEqual(nLoads(), l0, "switching between copies loads nothing");
      // MAKE KIT on B: B gets its own Drum Rack, loaded once (only the new samples, plus locked pads); A plays until then
      const locked = core("(function () { var n = 0; for (var p = 0; p < NPADS; p++) if (pads[p].l && pads[p].np) n++; return n; })");
      core("make");
      const loadsB = nLoads() - l0, newB = Number((lastOf(1)[2].match(/(\d+) pads? new/) || [])[1]);
      assert.ok(newB > 0, lastOf(1)[2]);
      assert.ok(loadsB <= 12 && locked >= 0, "MAKE KIT on a copy loads each pad once: " + loadsB + " (" + newB + " new)");
      assert.strictEqual(pk(), 1); assert.deepStrictEqual(KR.chains.map((c) => c.mute), [1, 0], "B plays now");
      assert.notStrictEqual(rack().chains.map((c) => c.devices[0].sample.file_path).join("|"), kitA);
      // BACK: B is a copy of A again, A plays
      core("goback");
      assert.strictEqual(pk(), 0); assert.deepStrictEqual(KR.chains.map((c) => c.mute), [0, 1]);
      assert.strictEqual(rack().chains.map((c) => c.devices[0].sample.file_path).join("|"), kitA, "BACK: A plays again");
      core("make"); assert.strictEqual(pk(), 1); }
    // MUTE on a copy (C): C gets its own Drum Rack first
    { core("kit", [2]); assert.strictEqual(pk(), 0, "C is still a copy of A: A plays"); assert.deepStrictEqual(KR.chains.map((c) => c.mute), [0, 1]);
      const l0 = nLoads(); core("mute", [2]);
      assert.strictEqual(pk(), 2); assert.ok(nLoads() - l0 >= 10, "C loaded its copy once");
      assert.strictEqual(chainOf(38).mute, 1); core("mute", [2]); assert.strictEqual(chainOf(38).mute, 0);
      core("kit", [1]); }
    const loads0 = calls.filter((c) => /^replace_sample/.test(c)).length;
    { const g0 = gets, s0 = sets, c0 = calls.length; core("kit", [0]); pump(true);
      // a kit switch only changes what is different: no knob set to the value it already has, no text lookups again
      assert.ok(sets - s0 <= 30 && calls.slice(c0).filter((c) => /^str_for_value/.test(c)).length <= 2, "light kit switch: sets " + (sets - s0)); }
    assert.strictEqual(rack().chains.map((c) => c.devices[0].sample.file_path).join("|"), kitA, "kit A back");
    assert.deepStrictEqual(KR.chains.map((c) => c.mute), [0, 1, 1]);
    assert.strictEqual(calls.filter((c) => /^replace_sample/.test(c)).length, loads0, "switching kits loads no samples");
    core("kit", [1]); core("kit", [0]);
    assert.strictEqual(calls.filter((c) => /^replace_sample/.test(c)).length, loads0, "switching back and forth loads nothing");
    // you delete kit B's chain: C is still found by its name; B starts again as a copy (instant, nothing loaded)
    { KR.chains.splice(KR.chains.findIndex((c) => c.name === "Kit B"), 1);
      const l0 = nLoads();
      core("kit", [2]); assert.strictEqual(pk(), 2, "C by its name"); assert.deepStrictEqual(KR.chains.map((c) => c.mute), [1, 0]);
      core("kit", [1]); assert.ok(/was removed/.test(lastOf(1)[2]), lastOf(1)[2]); assert.strictEqual(pk(), 2, "B = a copy of C");
      assert.strictEqual(nLoads(), l0, "nothing loaded");
      // B changed while C plays on: B's own Drum Rack is filled pad by pad, then it plays
      const pk0 = () => core0("(function () { return playKit; })");
      core0("rnd", [2]);
      assert.strictEqual(pk0(), 2, "C plays while B loads");
      pump(); assert.strictEqual(pk(), 1); assert.strictEqual(KR.chains.find((c) => c.name === "Kit B").mute, 0);
      // a kit whose Drum Rack lacks samples: switching loads them pad by pad, the kit that plays goes on until then
      core("kit", [0]);
      const rb = KR.chains.find((c) => c.name === "Kit B").devices[0];
      rb.chains.forEach((c) => { c.devices[0].sample.file_path = ""; });
      core0("kit", [1]);
      assert.ok(/Kit B: 1 of \d+ pads/.test(lastOf(1)[2]), lastOf(1)[2]); assert.strictEqual(pk0(), 0, "A plays while B loads"); assert.ok(/Kit B: 1 of \d+ pads/.test(lastOf(1)[2]), lastOf(1)[2]);
      pump(); assert.strictEqual(pk(), 1); assert.ok(/Kit B: \d+ pads loaded/.test(lastOf(1)[2]), lastOf(1)[2]);
      core("kit", [0]); }
    core("kit", [1]); core("kit", [0]);
    pump(true);
    const dbg = files["Disk:/Music/Ableton/User Library/MaxforLive/KISTJE/kistje_debug.txt"] || [];
    assert.ok(dbg.some((l) => / kit A: loaded 0 pads \(\d+ ms, \d+ Live calls\)/.test(l)), "the debug log: " + dbg.slice(-3).join(" / "));
    // picking a line in the list uses that folder; the line shows as chosen
    const fc = () => outs.filter((o) => o[0] === 3).slice(-2).map((o) => o[3]).join(" ");
    core("place", [m.indexOf("· Kicks")]); conform();
    assert.strictEqual(fc(), "Kicks 5 samples");
    core("place", [0]); conform();
    assert.strictEqual(fc(), "Dub Drums 26 samples");
    core("place", [6]);                       // a line between groups: nothing happens
    assert.strictEqual(fc(), "Dub Drums 26 samples");
    core("place", [m.indexOf("· Drum Essentials")]); conform();
    assert.strictEqual(fc(), "Drum Essentials 2 samples");
    // a new KISTJE (another Set) reads the remembered list
    core("ready_in");
    assert.strictEqual(menu()[0], "Dub Drums");
    // LOOPS: + CLIP makes a four-bar loop with only the loop's pads; WAV mixes the selected clip into a file on an
    // audio track "KISTJE loops"
    core("genre_in", [2]); core("swing_in", [0]);
    const T0 = set.tracks[0], loopPadNotes = [[42, 40, 39, 44], [42, 44, 40, 46], [39, 41, 45, 37], [49, 40], [39, 38, 37]];
    for (let k = 0; k < 5; k++) {
        core("loop_in", [k]); core("loopclip");
        const c = T0.clip_slots.map((x) => x.clip).filter((x) => x && /loop/.test(x.name)).pop();
        assert.ok(c && c.length === 16 && c.notes.length >= 4, "loop " + k + ": " + (c && c.name) + " " + (c && c.notes.length));
        const allowed = loopPadNotes[k].map((n) => n);
        const kinds = ["top", "hat", "perc", "ride", "clap"];
        assert.ok(new RegExp("KISTJE house " + kinds[k] + " loop").test(c.name), c.name);
        for (const n of c.notes) assert.ok(n.start_time >= 0 && n.start_time < 16.2 && n.velocity >= 20 && n.velocity <= 127, JSON.stringify(n));
        // only the loop's pads (by pad, not note number: PADS notes)
        const pitches = [...new Set(c.notes.map((n) => n.pitch))];
        assert.ok(pitches.every((p) => p !== 36), "no kick in a loop: " + pitches);
    }
    // the hat loop of classic house: louder between the beats than on them
    core("loop_in", [1]); core("loopclip");
    const hl = T0.clip_slots.map((x) => x.clip).filter((x) => x && /hat loop/.test(x.name)).pop();
    const vAt = (q) => hl.notes.filter((n) => n.pitch === 42 && Math.round((n.start_time % 1) * 4) % 4 === q).map((n) => n.velocity);
    const avg = (a) => a.reduce((x, y) => x + y, 0) / Math.max(1, a.length);
    if (vAt(2).length && vAt(0).length) assert.ok(avg(vAt(2)) > avg(vAt(0)), "offbeat hats louder: " + avg(vAt(2)) + " vs " + avg(vAt(0)));
    // WAV of the selected loop clip
    core("wav"); pump(true);
    if (process.env.DBG) console.log(outs.filter((o) => o[0] === 1).slice(-3));
    const wfiles = Object.keys(written);
    assert.strictEqual(wfiles.length, 1, "one WAV written");
    assert.ok(/User Library\/Samples\/KISTJE house hat loop \d+.* 124 BPM\.wav$/.test(wfiles[0]), wfiles[0]);
    const W = written[wfiles[0]];
    assert.strictEqual(W.ch, 2); assert.ok(Math.abs(W.frames - Math.round(16 * 60 / 124 * 44100)) <= 1, "four bars: " + W.frames);
    assert.ok(Math.abs(W.peak - 0.891) < 0.01, "1 dB under full scale: " + W.peak);
    const LT = set.tracks.find((t) => t.name === "KISTJE house loops");
    assert.ok(LT && set.tracks.indexOf(LT) === 1, "audio track right after KISTJE's track");
    const ac = LT.clip_slots.map((x) => x.clip).filter(Boolean);
    assert.strictEqual(ac.length, 1); assert.strictEqual(ac[0].file_path, wfiles[0]); assert.strictEqual(ac[0].warping, 1); assert.strictEqual(ac[0].looping, 1);
    // WAV of a beat clip (kick and all): a second file on the same track
    core("beatclip"); core("wav"); pump(true);
    if (process.env.DBG) console.log(outs.filter((o) => o[0] === 1).slice(-2), set.tracks.map((t) => t.name + ":" + t.clip_slots.map((x) => x.clip ? 1 : 0).join("")));
    assert.strictEqual(Object.keys(written).length, 2, "second WAV");
    assert.strictEqual(LT.clip_slots.map((x) => x.clip).filter(Boolean).length, 2);
    assert.strictEqual(set.tracks.filter((t) => t.name === "KISTJE house loops").length, 1, "the same loops track");
    // another genre: its own track, after the house one
    core("genre_in", [1]); core("loop_in", [0]); core("loopclip"); core("wav"); pump(true);
    const TT = set.tracks.find((t) => t.name === "KISTJE techno loops");
    assert.ok(TT && set.tracks.indexOf(TT) === 2, "techno loops track after the house one: " + set.tracks.map((t) => t.name));
    // + NEW CLIP with Beat: a new starter beat, selected; SPLIT BEAT and > WAV work on it
    const nClip = () => T0.clip_slots.filter((x) => x.clip).length, srcNow = () => outs.filter((o) => o[0] === 12).pop()[2];
    const spOn = () => outs.filter((o) => o[0] === 14).pop()[1], wvOn = () => outs.filter((o) => o[0] === 15).pop()[1];
    core("clipkind_in", [0]); core("newclip");
    const bt = T0.clip_slots.map((x) => x.clip).filter(Boolean).pop();
    const btSlot = T0.clip_slots.find((x) => x.clip === bt);
    assert.ok(/KISTJE techno beat/.test(bt.name), "Beat: " + bt.name);
    assert.strictEqual(set.view.highlighted_clip_slot, btSlot, "the new clip is selected");
    // OPEN HAT: in a choke group a closed hat at the same moment stops the open hat, in the WAV as in Live
    { const ns = "[{p: 6, t: 0.5}, {p: 4, t: 0.5}, {p: 4, t: 0.75}, {p: 10, t: 0.5}]";
      assert.strictEqual(core("(function () { return hatStop(" + ns + ", 0); })"), 1, "CUT");
      assert.strictEqual(core("(function () { return hatStop(" + ns + ", 3); })"), -1, "TOP HAT is not stopped");
      // BOTH: Live's Choke off for both hats, and > WAV follows it; CUT: back in one group. A Choke changed by hand in
      // the Drum Rack is what > WAV follows too.
      const ck = (n) => rack().chains.find((c) => c.in_note === n);
      const rc = () => core("(function () { return rackChoke(home()); })");
      core("openhat", [1]); assert.strictEqual(ck(46).choke_group, 0); assert.strictEqual(ck(42).choke_group, 0); assert.strictEqual(rc(), 0);
      // every kit's Drum Rack, also the kits that do not play
      const allHats = () => kitDevs()[1].chains.filter((c) => c.devices[0]).map((c) => c.devices[0].chains.filter((x) => x.in_note === 42 || x.in_note === 46).map((x) => x.choke_group)).flat();
      console.log("  OPEN HAT on " + kitDevs()[1].chains.filter((c) => c.devices[0]).length + " kit racks");
      assert.ok(allHats().every((g) => g === 0), "BOTH on every kit: " + allHats());
      core("openhat", [0]); assert.strictEqual(ck(46).choke_group, 1); assert.strictEqual(ck(42).choke_group, 1); assert.strictEqual(rc(), 1);
      ck(46).choke_group = 0; assert.strictEqual(rc(), 0, "Choke set by hand"); ck(46).choke_group = 1;
      new LiveAPI("live_set view").set("highlighted_clip_slot", "id", idOf(btSlot)); pump(true); }
    pump(true);
    assert.strictEqual(srcNow(), bt.name.length > 24 ? srcNow() : bt.name, "CLICKED CLIP line: the new beat");
    assert.strictEqual(spOn(), 1); assert.strictEqual(wvOn(), 1);
    // > WAV right after: audio of that same clip, no MIDI clip
    { const nw0 = Object.keys(written).length, n0 = nClip(); core("wav"); pump(true);
      assert.strictEqual(Object.keys(written).length, nw0 + 1, "WAV of the new beat");
      assert.ok(Object.keys(written).pop().indexOf(bt.name + " ") >= 0, Object.keys(written).pop());
      assert.strictEqual(nClip(), n0, "> WAV makes no MIDI clip");
      // again: a new file next to it, never over the old one (Live keeps the sound of a file it has read)
      const first = Object.keys(written).pop(); core("wav"); pump(true);
      const second = Object.keys(written).pop();
      assert.ok(second !== first && / 2\.wav$/.test(second), second); }
    // SPLIT BEAT: one clip per part the beat has, same notes, the beat stays selected
    { const n0 = nClip(); core("split");
      const made = T0.clip_slots.map((x) => x.clip).filter(Boolean).slice(n0);
      assert.ok(made.length >= 2, "parts: " + made.map((c) => c.name));
      assert.ok(made.every((c) => c.name.indexOf(bt.name + " - ") === 0 && c.length === bt.length && c.notes.every((n) => n.pitch !== 36)));
      assert.ok(/split into/.test(lastOf(1)[2]), lastOf(1)[2]);
      const tk = made.find((c) => / - top$/.test(c.name)), topNotes = [42, 43, 40, 44];
      const fromBeat = bt.notes.filter((n) => topNotes.includes(n.pitch));
      assert.ok(tk && tk.notes.length === fromBeat.length, "same top notes");
      assert.ok(tk.notes.every((n) => fromBeat.some((m) => m.pitch === n.pitch && m.start_time === n.start_time && m.velocity === n.velocity)));
      assert.strictEqual(set.view.highlighted_clip_slot, btSlot, "the beat stays selected");
      const sigs = made.map((c) => [...new Set(c.notes.map((n) => n.pitch))].sort().join());
      assert.strictEqual(new Set(sigs).size, sigs.length, "no two parts the same");
      // click the top part: the line follows; SPLIT is grey (no beat), > WAV makes audio of it as it is
      const tkSlot = T0.clip_slots.find((x) => x.clip === tk);
      new LiveAPI("live_set view").set("highlighted_clip_slot", "id", idOf(tkSlot)); pump(true);
      assert.strictEqual(srcNow(), tk.name.length > 24 ? srcNow() : tk.name);
      assert.strictEqual(spOn(), 0, "SPLIT grey on a part"); assert.strictEqual(wvOn(), 1);
      const n1 = nClip(); core("split"); assert.ok(/is no beat/.test(lastOf(1)[2]), lastOf(1)[2]); assert.strictEqual(nClip(), n1);
      const nw0 = Object.keys(written).length; core("wav"); pump(true);
      assert.strictEqual(Object.keys(written).length, nw0 + 1);
      assert.ok(Object.keys(written).pop().indexOf(tk.name + " ") >= 0, Object.keys(written).pop()); }
    // a clip on another track: the line and the message say so
    { const LTk = set.tracks.find((t) => t.name === "KISTJE house loops"), osl = LTk.clip_slots.find((x) => x.clip);
      new LiveAPI("live_set view").set("highlighted_clip_slot", "id", idOf(osl)); pump(true);
      assert.strictEqual(srcNow(), "clip on another track");
      core("wav"); assert.ok(/on another track/.test(lastOf(1)[2]), lastOf(1)[2]); }
    // nothing clicked: SPLIT and > WAV grey, + NEW CLIP still makes a new loop (selected)
    set.view.highlighted_clip_slot = null; core("clipkind_in", [2]);
    assert.strictEqual(srcNow(), "click a clip");
    assert.strictEqual(spOn(), 0); assert.strictEqual(wvOn(), 0);
    { const n0 = nClip(); core("wav"); core("split"); assert.strictEqual(nClip(), n0);
      core("newclip");
      const hl2 = T0.clip_slots.map((x) => x.clip).filter(Boolean).pop();
      assert.ok(/techno hat loop/.test(hl2.name), hl2.name);
      assert.strictEqual(set.view.highlighted_clip_slot, T0.clip_slots.find((x) => x.clip === hl2));
      pump(true); assert.strictEqual(wvOn(), 1); assert.strictEqual(spOn(), 0); }
    core("clipkind_in", [0]);
    // MAKE KIT is greyed while KISTJE listens, and back when it is done
    const act = outs.filter((o) => o[0] === 9);
    assert.ok(act.length >= 2 && act.some((o) => o[1] === 0) && act[act.length - 1][1] === 1, "MAKE KIT greyed while listening: " + act.length);
    // a new KISTJE on this track: it starts with the folder picked last and takes the pads from the kit's Drum Rack
    assert.ok(files["Disk:/Music/Ableton/User Library/MaxforLive/KISTJE/kistje_last.txt"], "last folder remembered");
    const fresh = new Function(...Object.keys(env), "var inlet = 0, messagename = '';" + sources["kj_core.js"] +
        ";return function (fn, args) { messagename = fn; return eval(fn).apply(null, args || []); };")(...Object.values(env));
    fresh("ready_in"); pump(true);
    const st = fresh("(function () { return [folder.mp, pads[0].np, pads[0].f]; })");
    assert.strictEqual(st[0], files["Disk:/Music/Ableton/User Library/MaxforLive/KISTJE/kistje_last.txt"][0]);
    assert.strictEqual(st[1], chainOf(36).devices[0].sample.file_path, "kick taken from the rack");
    assert.ok(/Ready/.test(lastOf(1)[2]), lastOf(1)[2]);
    // ---- with the helper (kj_helper.js, run here in this process): the same samples, the same numbers
    {
        const H = require(path.join(DEV, "kj_helper.js"));
        const os = require("os");
        // the pretend folder as real (empty) files, for the helper to look through
        const real = fs.mkdtempSync(path.join(os.tmpdir(), "kj-dub-"));
        (function mk(n, dir) {
            fs.mkdirSync(dir, { recursive: true });
            if (Array.isArray(n)) { for (const f of n) fs.writeFileSync(path.join(dir, f), ""); return; }
            for (const k of Object.keys(n)) { if (k === "") for (const f of n[k]) fs.writeFileSync(path.join(dir, f), ""); else mk(n[k], path.join(dir, k)); }
        })(node(ROOTDIR), real);
        const toMp = (np) => np.replace(real, ROOTDIR);
        H.readAudio = (np) => { const x = soundOf(toMp(np)); return { sr: 44100, ch: 1, frames: x.length, L: x, R: x }; };
        let wrote = null;
        H.writeWav = (np, L, R, sr) => { wrote = { np, L, R, sr }; };
        const hq = [], sent = [];
        let hc0 = null;
        const env2 = Object.assign({}, env, {
            patcher: { filepath: "Disk:/Other/KISTJE/KISTJE.amxd" },      // its own kistje_measured.txt
            outlet: (...a) => {
                outs.push(a);
                if (a[0] === 4) hc0("nativeroot", [a[1].replace(ROOTDIR, real).replace(/^Disk:/, "")]);   // conformpath
                if (a[0] === 10) { hq.push(a.slice(1)); sent.push(a[1]); }
            } });
        hc0 = new Function(...Object.keys(env2), "var inlet = 0, messagename = '';" + sources["kj_core.js"] +
            ";return function (fn, args) { messagename = fn; return eval(fn).apply(null, args || []); };")(...Object.values(env2));
        const dec = decodeURIComponent;
        // what node.script does with each message (the Max part of kj_helper.js does the same)
        const serve = (m) => {
            if (m[0] === "hello") hc0("h_ready", [1, 3]);
            if (m[0] === "measure") { const f = H.measureFile(dec(m[2])); if (f) hc0("h_feat", [m[1], f.loud, f.zcr, f.dec, f.len, f.f0]); else hc0("h_nofeat", [m[1]]); }
            if (m[0] === "scan") { const r = H.scanDir(dec(m[2]), m[3], m[4], m[5]); for (let i = 0; i < r.files.length; i += 40) hc0("h_files", [m[1]].concat(r.files.slice(i, i + 40).map(encodeURIComponent))); hc0("h_scandone", [m[1], r.full, r.files.length]); }
            if (m[0] === "wav") { const why = H.wavJob(JSON.parse(dec(m[2]))); if (why) hc0("h_wavfail", [m[1], encodeURIComponent(why)]); else hc0("h_wavdone", [m[1]]); }
        };
        const hpump = () => { for (let g = 0; g < 10000; g++) { pump(); if (!hq.length) return; serve(hq.shift()); } };
        const hc = (fn, args) => { const r = hc0(fn, args); hpump(); return r; };
        const anaReads = () => (bufs.kistje_ana ? bufs.kistje_ana.reads || 0 : 0);
        hc("ready_in");
        assert.ok(sent.includes("hello"), "asks for the helper");
        hc("folder_in", [ROOTDIR + "/"]);
        assert.ok(sent.includes("scan"), "the helper looks through the folder");
        const relsH = hc0("(function () { return pool.map(function (x) { return x.rel; }); })");
        const relsC = hc0("(function () { var keep = pool, r; scan(); r = pool.map(function (x) { return x.rel; }); pool = keep; return r; })");   // the old way
        assert.deepStrictEqual(relsH, relsC, "the same samples found");
        assert.ok(/Step 2: press MAKE KIT/.test(lastOf(1)[2]), lastOf(1)[2]);
        // MAKE KIT with a genre: all listening goes to the helper, none through buffer~
        const before = anaReads();
        hc("genre_in", [1]); hc("sound", [1]); hc("make");
        const fH = hc0("(function () { return feats; })");
        assert.ok(Object.keys(fH).length >= 12, "listened: " + Object.keys(fH).length);
        assert.strictEqual(anaReads(), before, "nothing read into buffer~");
        // the same numbers as buffer~ + measure() in KISTJE itself
        for (const mp of Object.keys(fH)) {
            const ref = core0("(function (mp) { var b = new Buffer('kistje_ana'); b.send('replace', mp); return measure(b, b.framecount(), 44100); })", [mp]);
            assert.deepStrictEqual(fH[mp], ref, mp);
        }
        assert.ok(!/Listening/.test(lastOf(1)[2]) && outs.filter((o) => o[0] === 9).pop()[1] === 1, "done listening");
        // a file the helper cannot read: KISTJE listens to it itself
        const keep = H.measureFile; H.measureFile = () => null;
        hc0("(function () { feats = {}; })");
        hc("rndmode", [1]); hc("rnd", [0]);
        H.measureFile = keep;
        assert.ok(anaReads() > before, "buffer~ used for what the helper cannot read");
        // WAV: the helper mixes it; the same sound as KISTJE's own mix
        set.view.highlighted_clip_slot = null; hc("clipkind_in", [0]); hc("newclip");
        wrote = null;
        hc("wav"); hpump();
        assert.ok(wrote && wrote.np.indexOf(" BPM.wav") > 0, "the helper wrote the WAV");
        assert.ok(/WAV: .* is saved/.test(lastOf(1)[2]), lastOf(1)[2]);
        hc0("(function () { helper = 0; })");
        hc("wav"); pump(true);
        const mix = bufs.kistje_mix.data;
        assert.strictEqual(mix[0].length, wrote.L.length);
        let d = 0; for (let i = 0; i < mix[0].length; i++) d = Math.max(d, Math.abs(mix[0][i] - wrote.L[i]), Math.abs(mix[1][i] - wrote.R[i]));
        assert.ok(d < 1e-9, "same mix: " + d);
        // the helper stops answering: KISTJE takes over after 8 s
        hc0("(function () { helper = 1; feats = {}; })");
        const t0 = Date.now, rb = anaReads();
        hq.length = 0;
        hc0("rnd", [2]);
        hq.length = 0;                                   // these never come back
        Date.now = () => t0() + 9000;
        pump(true);
        Date.now = t0;
        assert.strictEqual(hc0("(function () { return helper; })"), 0, "helper off");
        assert.ok(anaReads() > rb, "listened itself");
        fs.rmSync(real, { recursive: true, force: true });
    }
    // MUTE: the pad's chain in the kit's Drum Rack; per kit; MAKE KIT keeps it
    { const kNow = core("(function () { return curKit; })"), other = kNow ? 0 : 1;
      core("mute", [2]);
      assert.strictEqual(chainOf(38).mute, 1, "snare chain muted"); assert.ok(/SNARE muted/.test(lastOf(1)[2]));
      assert.strictEqual(decode(lastOf(0)[2]).pads[2].m, 1, "the view shows it");
      core("kit", [other]); assert.strictEqual(core("(function () { return pads[2].m; })"), 0, "the other kit has its own mutes");
      core("kit", [kNow]); assert.strictEqual(core("(function () { return pads[2].m; })"), 1, "back: still muted");
      core("lock", [2]); core("lock", [2]);
      core("mute", [2]); assert.strictEqual(chainOf(38).mute, 0); }
    // MAKE KIT loads one pad at a time: MAKE KIT and BACK wait, a kit switch comes after the last pad
    { const kNow = core("(function () { return curKit; })"), other = kNow ? 0 : 1;
      core("genre_in", [0]); core("rndmode", [0]); core("source", [0]); core("place", [0]); conform();
      core0("make");
      assert.ok(/: 1 of \d+ pads/.test(lastOf(1)[2]), "pad by pad: " + lastOf(1)[2]);
      assert.strictEqual(outs.filter((o) => o[0] === 9).pop()[1], 0, "MAKE KIT greyed while loading");
      core0("make"); assert.ok(/Still loading/.test(lastOf(1)[2]), lastOf(1)[2]);
      core0("goback"); assert.ok(/Still loading/.test(lastOf(1)[2]), lastOf(1)[2]);
      core0("kit", [other]); assert.ok(/after the pads are loaded/.test(lastOf(1)[2]), lastOf(1)[2]);
      assert.strictEqual(core0("(function () { return curKit; })"), kNow, "the switch waits");
      pump();
      assert.strictEqual(core("(function () { return curKit; })"), other, "then it switches");
      assert.strictEqual(outs.filter((o) => o[0] === 9).pop()[1], 1);
      core("kit", [kNow]); }
    // old Live: a clear message
    app.minor = 2; core("ready_in");
    assert.ok(/needs Live 12.4/.test(lastOf(1)[2]));
    console.log("core test ok;", calls.length, "Live API calls,", gets, "reads");
    process.exit(0);
}

core("genre_in", [1]);    // techno (for the image)
core("make");
core("heart", [0]);        // the kick is a favourite (for the image)
core("mute", [8]);         // the shaker is muted (for the image)
core("rnd", [2]);          // another snare, so the last message is about the pads
(async () => {
    const { chromium } = require("playwright");
    fs.mkdirSync(OUT, { recursive: true });
    const browser = await chromium.launch();
    const page = await browser.newPage({ deviceScaleFactor: 2 });
    page.on("pageerror", (e) => console.error("page error:", e.message));
    await page.goto("file://" + path.join(__dirname, "render.html"));
    const shots = [
        ["kistje-start.png", folderView, { places: "Dub Drums", folder_name: folderName, folder_count: folderCount, status: folderStatus }],
        ["kistje.png", lastOf(0)[2], { places: "Dub Drums", folder_name: folderName, folder_count: folderCount, status: lastOf(1)[2], clip_src: lastOf(12)[2] }, { genre: 1, kitsound: 2, amount: 50 }],
    ];
    for (const [file, v, texts, vals] of shots) {
        await page.reload();
        const r = await page.evaluate((o) => render(o),
            { patcher, sources, page: 0, scale: 2, setup: { view_pads: ["json(" + JSON.stringify(v) + ")"] }, texts, values: vals || {},
              inactive: Object.assign({}, outs.filter((o) => o[0] === 14).pop()[1] === 0 ? { btn_split: 1 } : {},
                                  outs.filter((o) => o[0] === 15).pop()[1] === 0 ? { btn_wav: 1 } : {}) });
        await page.setViewportSize({ width: r.w, height: r.h });
        await page.locator("#c").screenshot({ path: path.join(OUT, file) });
        console.log(file, r.w + "x" + r.h);
    }
    await browser.close();
})();
