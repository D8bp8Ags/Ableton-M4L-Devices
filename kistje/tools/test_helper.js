// Checks kj_helper.js (the helper that runs in Node for Max) without Max:
//  - it reads wav and aiff files in their common forms the way a buffer~ holds them
//  - it measures a sample exactly as kj_core.js measure() does
//  - it looks through a folder as kj_core.js scan() does
//  - the messages: a pretend max-api sends what kj_core.js sends; the answers, the workers and the WAV file are checked
// Usage (from this folder):  node test_helper.js
"use strict";
const fs = require("fs");
const os = require("os");
const path = require("path");
const assert = require("assert");
const Module = require("module");

const DEV = path.join(__dirname, "..", "device");
const TMP = fs.mkdtempSync(path.join(os.tmpdir(), "kj-helper-"));

// ------------------------------------------------------------------ a pretend max-api (before the helper loads)
const handlers = {}, said = [];
const fakeMax = { addHandler: (n, f) => { handlers[n] = f; }, outlet: (...a) => { said.push(a); return Promise.resolve(); } };
const load0 = Module._load;
Module._load = function (req, ...rest) { return req === "max-api" ? fakeMax : load0.call(this, req, ...rest); };
const H = require(path.join(DEV, "kj_helper.js"));
Module._load = load0;

// ------------------------------------------------------------------ test sounds and files
function sound(sr, sec, f0, noise) {
    const n = Math.round(sr * sec), L = new Float64Array(n), R = new Float64Array(n);
    let r = 7;
    const rnd = () => { r = (r * 16807) % 2147483647; return r / 1073741823 - 1; };
    for (let i = 0; i < n; i++) {
        const t = i / sr, env = Math.exp(-6 * t) * 0.7, s = noise ? rnd() : Math.sin(2 * Math.PI * f0 * t);
        L[i] = s * env; R[i] = (noise ? rnd() : s) * env * 0.8;
    }
    return { L, R };
}
function pcm(x, bits, le, unsigned8) {
    const bps = bits / 8, b = Buffer.alloc(bps);
    if (bits === 8) { b[0] = unsigned8 ? Math.round(x * 127) + 128 : (Math.round(x * 127) & 255); return b; }
    const v = Math.round(x * (Math.pow(2, bits - 1) - 1));
    if (le) b.writeIntLE(v, 0, bps); else b.writeIntBE(v, 0, bps);
    return b;
}
function flt(x, bits, le) {
    const b = Buffer.alloc(bits / 8);
    if (bits === 32) { if (le) b.writeFloatLE(x, 0); else b.writeFloatBE(x, 0); } else if (le) b.writeDoubleLE(x, 0); else b.writeDoubleBE(x, 0);
    return b;
}
function frames(s, ch, enc) {
    const out = [];
    for (let i = 0; i < s.L.length; i++) for (let c = 0; c < ch; c++) out.push(enc(c ? s.R[i] : s.L[i]));
    return Buffer.concat(out);
}
function chunk(id, body, le) {
    const h = Buffer.alloc(8); h.write(id, 0, "latin1");
    if (le) h.writeUInt32LE(body.length, 4); else h.writeUInt32BE(body.length, 4);
    return Buffer.concat([h, body, body.length & 1 ? Buffer.alloc(1) : Buffer.alloc(0)]);
}
function wav(file, s, sr, ch, bits, code, extensible) {
    const bps = bits / 8, enc = code === 3 ? (x) => flt(x, bits, 1) : (x) => pcm(x, bits, 1, true);
    let fmt = Buffer.alloc(extensible ? 40 : 16);
    fmt.writeUInt16LE(extensible ? 0xfffe : code, 0); fmt.writeUInt16LE(ch, 2); fmt.writeUInt32LE(sr, 4);
    fmt.writeUInt32LE(sr * ch * bps, 8); fmt.writeUInt16LE(ch * bps, 12); fmt.writeUInt16LE(bits, 14);
    if (extensible) { fmt.writeUInt16LE(22, 16); fmt.writeUInt16LE(bits, 18); fmt.writeUInt32LE(3, 20); fmt.writeUInt16LE(code, 24); }
    // a chunk before fmt (as many sample packs have) and an odd-sized one before data
    const body = Buffer.concat([Buffer.from("WAVE", "latin1"), chunk("bext", Buffer.alloc(602), 1), chunk("fmt ", fmt, 1),
                                chunk("junk", Buffer.alloc(13), 1), chunk("data", frames(s, ch, enc), 1)]);
    const head = Buffer.alloc(8); head.write("RIFF", 0, "latin1"); head.writeUInt32LE(body.length, 4);
    fs.writeFileSync(file, Buffer.concat([head, body]));
}
function ext80(v) {
    const b = Buffer.alloc(10), e = Math.floor(Math.log2(v)), m = v / Math.pow(2, e - 63);
    b.writeUInt16BE(e + 16383, 0); b.writeUInt32BE(Math.floor(m / 4294967296), 2); b.writeUInt32BE(m % 4294967296, 6);
    return b;
}
function aiff(file, s, sr, ch, bits, comp) {
    const le = comp === "sowt", isF = comp === "fl32" || comp === "fl64";
    const enc = isF ? (x) => flt(x, bits, 0) : (x) => pcm(x, bits, le, false);
    const n = s.L.length, comm = Buffer.alloc(comp ? 22 : 18);
    comm.writeUInt16BE(ch, 0); comm.writeUInt32BE(n, 2); comm.writeUInt16BE(bits, 6); ext80(sr).copy(comm, 8);
    if (comp) comm.write(comp, 18, "latin1");
    const ssnd = Buffer.concat([Buffer.alloc(8), frames(s, ch, enc)]);
    const body = Buffer.concat([Buffer.from(comp ? "AIFC" : "AIFF", "latin1"), chunk("COMM", comm, 0), chunk("SSND", ssnd, 0)]);
    const head = Buffer.alloc(8); head.write("FORM", 0, "latin1"); head.writeUInt32BE(body.length, 4);
    fs.writeFileSync(file, Buffer.concat([head, body]));
}

const kick = sound(44100, 0.6, 52, false), hat = sound(48000, 0.3, 0, true), long = sound(44100, 2.5, 60, false);
const cases = [
    ["k16.wav", kick, 44100, 1, 16, (f) => wav(f, kick, 44100, 1, 16, 1)],
    ["h24.wav", hat, 48000, 2, 24, (f) => wav(f, hat, 48000, 2, 24, 1)],
    ["k32.wav", kick, 44100, 2, 32, (f) => wav(f, kick, 44100, 2, 32, 1)],
    ["kf.wav", kick, 44100, 2, "f32", (f) => wav(f, kick, 44100, 2, 32, 3)],
    ["kd.wav", kick, 44100, 1, "f64", (f) => wav(f, kick, 44100, 1, 64, 3)],
    ["kx.wav", kick, 44100, 2, 24, (f) => wav(f, kick, 44100, 2, 24, 1, true)],
    ["k8.wav", kick, 44100, 1, 8, (f) => wav(f, kick, 44100, 1, 8, 1)],
    ["k16.aif", kick, 44100, 2, 16, (f) => aiff(f, kick, 44100, 2, 16)],
    ["h24.aiff", hat, 48000, 1, 24, (f) => aiff(f, hat, 48000, 1, 24)],
    ["ks.aifc", kick, 44100, 2, 16, (f) => aiff(f, kick, 44100, 2, 16, "sowt")],
    ["kf.aifc", kick, 44100, 1, "f32", (f) => aiff(f, kick, 44100, 1, 32, "fl32")],
    ["long.wav", long, 44100, 2, 24, (f) => wav(f, long, 44100, 2, 24, 1)],
];
for (const c of cases) c[5](path.join(TMP, c[0]));
fs.writeFileSync(path.join(TMP, "x.mp3"), Buffer.from("ID3 not a wave"));

// ------------------------------------------------------------------ 1. reading
for (const [name, s, sr, ch, bits] of cases) {
    const a = H.readAudio(path.join(TMP, name), 10);
    assert.ok(a, name + " is read");
    assert.strictEqual(a.sr, sr, name + " sample rate");
    assert.strictEqual(a.ch, ch, name + " channels");
    assert.strictEqual(a.frames, s.L.length, name + " length");
    const tol = bits === 8 ? 1 / 100 : bits === 16 ? 1 / 30000 : 1e-6;
    for (let i = 0; i < a.frames; i += 97) {
        assert.ok(Math.abs(a.L[i] - s.L[i]) < tol, name + " left " + i + ": " + a.L[i] + " vs " + s.L[i]);
        if (ch > 1) assert.ok(Math.abs(a.R[i] - s.R[i]) < tol, name + " right " + i);
    }
}
assert.strictEqual(H.readAudio(path.join(TMP, "x.mp3"), 1), null, "mp3: not read here (KISTJE does it the old way)");
assert.strictEqual(H.readAudio(path.join(TMP, "none.wav"), 1), null, "a missing file");
// only what is asked for is read, the length is the whole file
const part = H.readAudio(path.join(TMP, "long.wav"), 1.6);
assert.ok(part.L.length < 44100 * 1.7 && part.frames === long.L.length);

// ------------------------------------------------------------------ 2. measuring = kj_core.js measure()
const core = fs.readFileSync(path.join(DEV, "kj_core.js"), "utf8");
function grab(name) {
    const i = core.indexOf("function " + name + "(");
    let d = 0;
    for (let k = core.indexOf("{", i); k < core.length; k++) {
        if (core[k] === "{") d++;
        else if (core[k] === "}" && !--d) return core.slice(i, k + 1);
    }
}
const coreMeasure = new Function(grab("measure") + grab("pitchOf") + "; return measure;")();
for (const [name] of cases) {
    const a = H.readAudio(path.join(TMP, name), 10);
    // a buffer~ with the file in it, as kj_core.js reads it
    const buf = { peek: (c, o, n) => Array.from((c === 1 ? a.L : a.R).subarray(o, o + n)), channelcount: () => a.ch };
    assert.deepStrictEqual(H.measureFile(path.join(TMP, name)), coreMeasure(buf, a.frames, a.sr), name + " measured the same");
}
assert.ok(Math.abs(H.measureFile(path.join(TMP, "k16.wav")).f0 - 52) < 2, "kick pitch");

// ------------------------------------------------------------------ 3. a folder
const F = path.join(TMP, "Pack");
const mk = (rel) => { fs.mkdirSync(path.dirname(path.join(F, rel)), { recursive: true }); fs.writeFileSync(path.join(F, rel), ""); };
["Kicks/Kick 1.wav", "Kicks/Kick, Hard; 2.aif", "Hats/Closed/Hat 1.WAV", ".hidden/Kick.wav", "Hats/.DS_Store", "readme.txt",
 "Loops/Top 124.mp3", "a/b/c/d/e/f/g/deep.wav", "a/b/c/d/e/f/ok.wav", "Snare #1 (100%).flac"].forEach(mk);
const r = H.scanDir(F, 4000, 6, 1500);
assert.deepStrictEqual(r.files.slice().sort(), ["Hats/Closed/Hat 1.WAV", "Kicks/Kick 1.wav", "Kicks/Kick, Hard; 2.aif", "Loops/Top 124.mp3",
    "Snare #1 (100%).flac", "a/b/c/d/e/f/ok.wav"].sort());
assert.strictEqual(r.full, 0);
assert.strictEqual(H.scanDir(F, 2, 6, 1500).full, 1, "stops at the most files");

// ------------------------------------------------------------------ 4. the messages (with the workers)
(async () => {
    const wait = async (test) => { for (let i = 0; i < 400 && !test(); i++) await new Promise((r) => setTimeout(r, 25)); assert.ok(test(), "an answer came"); };
    const enc = encodeURIComponent;
    await wait(() => said.some((a) => a[0] === "h_ready"));
    const workers = said.find((a) => a[0] === "h_ready")[2];
    assert.ok(workers >= 1, "workers: " + workers);
    said.length = 0;
    handlers.hello();
    assert.strictEqual(said[0][0], "h_ready");
    // every file at once, as KISTJE sends them; the mp3 comes back as nofeat
    said.length = 0;
    const names = cases.map((c) => c[0]).concat(["x.mp3"]);
    names.forEach((n, i) => handlers.measure(i + 1, enc(path.join(TMP, n))));
    await wait(() => said.length === names.length);
    for (let i = 0; i < names.length; i++) {
        const a = said.find((x) => x[1] === i + 1), f = H.measureFile(path.join(TMP, names[i]));
        if (!f) { assert.strictEqual(a[0], "h_nofeat", names[i]); continue; }
        assert.deepStrictEqual(a, ["h_feat", i + 1, f.loud, f.zcr, f.dec, f.len, f.f0], names[i]);
    }
    // the folder: names come back encoded, 40 per message
    said.length = 0;
    for (let i = 0; i < 50; i++) mk("Many/Hit " + i + ".wav");
    handlers.scan(7, enc(F), 4000, 6, 1500);
    const got = [].concat(...said.filter((a) => a[0] === "h_files" && a[1] === 7).map((a) => a.slice(2).map(decodeURIComponent)));
    assert.ok(said.filter((a) => a[0] === "h_files").every((a) => a.length <= 42));
    assert.deepStrictEqual(got.slice().sort(), H.scanDir(F, 4000, 6, 1500).files.slice().sort());
    assert.deepStrictEqual(said[said.length - 1], ["h_scandone", 7, 0, 56]);
    // a WAV: kick + hats, written as a 24-bit file and the same as the mix
    said.length = 0;
    const out = path.join(TMP, "Beat 125 BPM.wav");
    const job = { sr: 44100, bpm: 125, len: 4, out: out,
        notes: [{ p: 0, t: 0, db: 0 }, { p: 0, t: 1, db: 0 }, { p: 0, t: 2, db: 0 }, { p: 0, t: 3, db: -2 }, { p: 4, t: 0.5, db: -6 }, { p: 6, t: 1.5, db: 0 }, { p: 4, t: 1.75, db: -3 }],
        pads: { 0: { np: path.join(TMP, "k16.wav"), mix: 1, lvl: -14, kick: 1, key: 9, tail: 0.5, hz: 30 },
                4: { np: path.join(TMP, "h24.wav"), mix: 1, lvl: -31, kick: 0, key: 9, tail: 0.25, hz: 900 },
                6: { np: path.join(TMP, "kf.aifc"), mix: 0, lvl: -28, kick: 0, key: 9, tail: 4, hz: 0 } } };
    handlers.wav(3, enc(JSON.stringify(job)));
    assert.deepStrictEqual(said.pop(), ["h_wavdone", 3]);
    const w = H.readAudio(out, 100), m = H.mixJob(job);
    assert.strictEqual(w.frames, Math.round(4 * 60 / 125 * 44100));
    assert.strictEqual(w.ch, 2);
    let pk = 0;
    for (let i = 0; i < w.frames; i++) { pk = Math.max(pk, Math.abs(w.L[i])); assert.ok(Math.abs(w.L[i] - m.L[i]) < 1e-6 && Math.abs(w.R[i] - m.R[i]) < 1e-6); }
    assert.ok(Math.abs(20 * Math.log10(pk) + 1) < 0.01, "1 dB under full scale: " + pk);
    assert.ok(!fs.existsSync(out + ".part"));
    // a file it cannot read: KISTJE is told why (and mixes it itself)
    job.pads[0].np = path.join(TMP, "x.mp3");
    handlers.wav(4, enc(JSON.stringify(job)));
    const fail = said.pop();
    assert.strictEqual(fail[0], "h_wavfail"); assert.ok(/x\.mp3/.test(decodeURIComponent(fail[2])));
    fs.rmSync(TMP, { recursive: true, force: true });
    console.log("helper test ok;", workers, "workers");
    process.exit(0);
})().catch((e) => { console.error(e); process.exit(1); });
