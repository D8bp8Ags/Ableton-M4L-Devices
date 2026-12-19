// KISTJE helper: runs next to Live in its own process (Node for Max, [node.script kj_helper.js]).
// It does the heavy work, so Live and the device stay free while it runs:
//  - listening to samples: reads wav / aiff files itself and measures them (several at once, one per CPU core)
//  - looking through a sample folder
//  - mixing the WAV of a clip and writing the file
// kj_core.js asks, the helper answers. Every path and name goes both ways encoded (encodeURIComponent), so spaces,
// commas and the like arrive as they are. When the helper cannot read a file (mp3, flac, ...) it says so and KISTJE
// listens the old way (buffer~).
"use strict";
const fs = require("fs");
const os = require("os");
const path = require("path");
let wt = null;
try { wt = require("worker_threads"); } catch (e) { wt = null; }
const MAIN = !wt || wt.isMainThread;
const HELPER_VERSION = 1;

// ------------------------------------------------------------------ reading audio files
// {sr, ch, frames, L, R} with the first `sec` seconds (Float32Array, as a buffer~ holds them); null when unknown
function readAudio(np, sec) {
    let fd;
    try { fd = fs.openSync(np, "r"); } catch (e) { return null; }
    try { return readOpen(fd, sec); } catch (e) { return null; } finally { try { fs.closeSync(fd); } catch (e) { } }
}
function readAt(fd, pos, n) {
    const b = Buffer.alloc(n);
    const got = fs.readSync(fd, b, 0, n, pos);
    return got === n ? b : b.subarray(0, got);
}
function ext80(b, o) {
    const e = ((b[o] & 0x7f) << 8 | b[o + 1]) - 16383, hi = b.readUInt32BE(o + 2), lo = b.readUInt32BE(o + 6);
    return (hi * 4294967296 + lo) * Math.pow(2, e - 63);
}
function readOpen(fd, sec) {
    const size = fs.fstatSync(fd).size, head = readAt(fd, 0, 12);
    if (head.length < 12) return null;
    const id = head.toString("latin1", 0, 4), kind = head.toString("latin1", 8, 12);
    let fmt = null, dataPos = -1, dataLen = 0, pos = 12;
    if (id === "RIFF" && kind === "WAVE") {
        while (pos + 8 <= size && (!fmt || dataPos < 0)) {
            const h = readAt(fd, pos, 8), cid = h.toString("latin1", 0, 4), len = h.readUInt32LE(4);
            if (cid === "fmt ") {
                const f = readAt(fd, pos + 8, Math.min(len, 40));
                let code = f.readUInt16LE(0);
                if (code === 0xfffe && f.length >= 26) code = f.readUInt16LE(24);
                fmt = { code: code, ch: f.readUInt16LE(2), sr: f.readUInt32LE(4), align: f.readUInt16LE(12), bits: f.readUInt16LE(14), le: 1 };
            } else if (cid === "data") {
                dataPos = pos + 8;
                dataLen = (len === 0 || len === 0xffffffff || dataPos + len > size) ? size - dataPos : len;
            }
            pos += 8 + len + (len & 1);
        }
        if (!fmt || dataPos < 0 || !fmt.ch || !fmt.align) return null;
        const bps = fmt.align / fmt.ch;
        if (fmt.code === 1 && [1, 2, 3, 4].indexOf(bps) >= 0) fmt.type = bps === 1 ? "u8" : "int";
        else if (fmt.code === 3 && (bps === 4 || bps === 8)) fmt.type = "float";
        else return null;
        fmt.bps = bps;
    } else if (id === "FORM" && (kind === "AIFF" || kind === "AIFC")) {
        let frames = 0;
        while (pos + 8 <= size && (!fmt || dataPos < 0)) {
            const h = readAt(fd, pos, 8), cid = h.toString("latin1", 0, 4), len = h.readUInt32BE(4);
            if (cid === "COMM") {
                const c = readAt(fd, pos + 8, Math.min(len, 22));
                frames = c.readUInt32BE(2);
                fmt = { ch: c.readUInt16BE(0), bits: c.readUInt16BE(6), sr: Math.round(ext80(c, 8)), le: 0, type: "int" };
                if (kind === "AIFC" && c.length >= 22) {
                    const comp = c.toString("latin1", 18, 22);
                    if (comp === "sowt") fmt.le = 1;
                    else if (comp === "fl32" || comp === "FL32") { fmt.type = "float"; fmt.bits = 32; }
                    else if (comp === "fl64" || comp === "FL64") { fmt.type = "float"; fmt.bits = 64; }
                    else if (comp !== "NONE" && comp !== "twos") return null;
                }
            } else if (cid === "SSND") {
                const o = readAt(fd, pos + 8, 4).readUInt32BE(0);
                dataPos = pos + 16 + o;
                dataLen = Math.min(len - 8 - o, size - dataPos);
            }
            pos += 8 + len + (len & 1);
        }
        if (!fmt || dataPos < 0 || !fmt.ch) return null;
        fmt.bps = Math.ceil(fmt.bits / 8);
        if (fmt.type === "int" && [1, 2, 3, 4].indexOf(fmt.bps) < 0) return null;
        fmt.type = fmt.type === "int" && fmt.bps === 1 ? "s8" : fmt.type;
        fmt.align = fmt.bps * fmt.ch;
        dataLen = Math.min(dataLen, frames * fmt.align);
    } else return null;
    if (!(fmt.sr > 0)) return null;
    const frames = Math.floor(dataLen / fmt.align), n = Math.min(frames, Math.ceil(sec * fmt.sr) + 2), raw = readAt(fd, dataPos, n * fmt.align);
    const got = Math.floor(raw.length / fmt.align), L = new Float32Array(got), R = fmt.ch > 1 ? new Float32Array(got) : L;
    for (let c = 0; c < Math.min(2, fmt.ch); c++) {
        const out = c ? R : L;
        for (let i = 0; i < got; i++) out[i] = sampleAt(raw, i * fmt.align + c * fmt.bps, fmt);
    }
    return { sr: fmt.sr, ch: fmt.ch, frames: frames, L: L, R: R };
}
function sampleAt(b, o, f) {
    switch (f.type) {
        case "u8": return (b[o] - 128) / 128;
        case "s8": return (b[o] << 24 >> 24) / 128;
        case "float": return f.bps === 4 ? (f.le ? b.readFloatLE(o) : b.readFloatBE(o)) : (f.le ? b.readDoubleLE(o) : b.readDoubleBE(o));
        default:
            if (f.bps === 2) return (f.le ? b.readInt16LE(o) : b.readInt16BE(o)) / 32768;
            if (f.bps === 3) return (f.le ? b.readIntLE(o, 3) : b.readIntBE(o, 3)) / 8388608;
            return (f.le ? b.readInt32LE(o) : b.readInt32BE(o)) / 2147483648;
    }
}

// ------------------------------------------------------------------ measuring (the same as kj_core.js measure())
function measure(a) {
    const sr = a.sr, frames = a.frames, n = Math.min(frames, Math.round(sr * 1.5), a.L.length), x = new Array(n);
    let i, pk = 0;
    for (i = 0; i < n; i++) x[i] = a.ch > 1 ? (a.L[i] + a.R[i]) / 2 : a.L[i];
    for (i = 0; i < n; i++) pk = Math.max(pk, Math.abs(x[i]));
    if (pk <= 0) return { loud: -90, zcr: 0, dec: 0, len: frames / sr, f0: 0 };
    let s;
    for (s = 0; s < n && Math.abs(x[s]) < pk * 0.1; s++) { }
    const w1 = Math.round(sr * 0.15), e1 = Math.min(n, s + w1), e2 = Math.min(n, s + Math.round(sr * 0.6));
    let s1 = 0, s2 = 0, z = 0;
    for (i = s; i < e1; i++) { s1 += x[i] * x[i]; if (i > s && (x[i] >= 0) !== (x[i - 1] >= 0)) z++; }
    for (i = e1; i < e2; i++) s2 += x[i] * x[i];
    const r1 = Math.sqrt(s1 / Math.max(1, e1 - s)), r2 = e2 > e1 ? Math.sqrt(s2 / (e2 - e1)) : 0;
    return { loud: 20 * Math.log(r1 + 1e-9) / Math.LN10, zcr: z / Math.max(1e-3, (e1 - s) / sr),
             dec: r1 > 0 ? r2 / r1 : 0, len: frames / sr, f0: pitchOf(x, s, n, sr) };
}
function pitchOf(x, a, n, sr) {
    let st = a + Math.round(sr * 0.03), len = Math.round(sr * 0.12), i, k;
    const D = 4, y = [];
    if (st + len > n) { st = a; len = Math.min(len, n - a); }
    for (i = 0; i + D <= len; i += D) y.push(x[st + i]);
    const m = y.length, lo = Math.floor(sr / D / 400), hi = Math.min(Math.floor(sr / D / 35), m - 2);
    let best = 0, bk = 0, e0 = 0;
    for (i = 0; i < m; i++) e0 += y[i] * y[i];
    if (e0 <= 0 || hi <= lo) return 0;
    for (k = lo; k <= hi; k++) {
        let s = 0;
        for (i = 0; i + k < m; i++) s += y[i] * y[i + k];
        s /= e0 * (m - k) / m;
        if (s > best) { best = s; bk = k; }
    }
    return best > 0.5 && bk > 0 ? sr / D / bk : 0;
}
// the features of one file, or null when the helper cannot read it
function measureFile(np) {
    const a = H.readAudio(np, 1.6);
    if (!a || !a.frames) return null;
    return measure(a);
}

// ------------------------------------------------------------------ looking through a folder (as kj_core.js scan())
const AUDIO = /\.(wav|wave|aif|aiff|aifc|flac|mp3|ogg|m4a)$/i;
function scanDir(root, maxFiles, maxDepth, maxDirs) {
    const files = [], stack = [{ p: root, rel: "", d: 0 }];
    let dirs = 0;
    while (stack.length && files.length < maxFiles && dirs < maxDirs) {
        const it = stack.pop();
        dirs++;
        let list = [];
        try { list = fs.readdirSync(it.p, { withFileTypes: true }); } catch (e) { list = []; }
        list.sort((a, b) => (a.name < b.name ? -1 : a.name > b.name ? 1 : 0));
        for (const e of list) {
            if (files.length >= maxFiles) break;
            const nm = e.name;
            if (!nm || nm.charAt(0) === ".") continue;
            let dir = e.isDirectory();
            if (!dir && e.isSymbolicLink()) { try { dir = fs.statSync(path.join(it.p, nm)).isDirectory(); } catch (x) { dir = false; } }
            if (dir) { if (it.d < maxDepth) stack.push({ p: path.join(it.p, nm), rel: it.rel + nm + "/", d: it.d + 1 }); }
            else if (AUDIO.test(nm)) files.push(it.rel + nm);
        }
    }
    return { files: files, full: files.length >= maxFiles || dirs >= maxDirs ? 1 : 0 };
}

// ------------------------------------------------------------------ the WAV of a clip (as kj_core.js readPad() + wavMix())
// job: {sr, bpm, len (beats), notes: [{p, t, db}], pads: {p: {np, mix, lvl, kick, key, tail, hz}}, out (native path)}
function highpass(x, hz, SR) {
    const w = 2 * Math.PI * Math.min(hz, SR * 0.45) / SR, cs = Math.cos(w), al = Math.sin(w) / (2 * 0.7071);
    const b0 = (1 + cs) / 2, b1 = -(1 + cs), b2 = (1 + cs) / 2, a0 = 1 + al, a1 = -2 * cs, a2 = 1 - al;
    let x1 = 0, x2 = 0, y1 = 0, y2 = 0, i, y;
    for (i = 0; i < x.length; i++) {
        y = (b0 * x[i] + b1 * x1 + b2 * x2 - a1 * y1 - a2 * y2) / a0;
        x2 = x1; x1 = x[i]; y2 = y1; y1 = y; x[i] = y;
    }
}
function renderPad(q, a, SR) {
    const sr = a.sr, n = a.frames, f = measure(a);
    const gain = q.mix ? Math.max(-24, Math.min(24, q.lvl - f.loud)) : 0;
    let st = 0, i;
    if (q.kick && q.mix && f.f0 > 0) {
        st = ((q.key - Math.round(69 + 12 * Math.log(f.f0 / 440) / Math.LN2)) % 12 + 12) % 12;
        if (st > 6) st -= 12;
    }
    const rate = sr / SR * Math.pow(2, st / 12);
    const tailS = q.tail, lenS = Math.min(n / sr / Math.pow(2, st / 12), 4);
    const cut = q.mix && lenS * 1000 > tailS * 1000 * 1.15, outLen = Math.floor((cut ? tailS : lenS) * SR);
    const A = a.L, B = a.R, have = A.length, L = [], R = [], g = Math.pow(10, gain / 20);
    for (i = 0; i < outLen; i++) {
        const x = i * rate, k = Math.floor(x), fr = x - k;
        if (k + 1 >= n || k + 1 >= have) break;
        L.push((A[k] + (A[k + 1] - A[k]) * fr) * g);
        R.push((B[k] + (B[k + 1] - B[k]) * fr) * g);
    }
    if (cut) { const fl = Math.floor(L.length * 0.35); for (i = 0; i < fl; i++) { const w = i / fl; L[L.length - 1 - i] *= w; R[R.length - 1 - i] *= w; } }
    if (q.mix && q.hz > 0) { highpass(L, q.hz, SR); highpass(L, q.hz, SR); highpass(R, q.hz, SR); highpass(R, q.hz, SR); }
    return { L: L, R: R };
}
// {L, R} of the whole loop, or {why} when a sample cannot be read here
function mixJob(J) {
    const SR = J.sr, snd = {};
    for (const p of Object.keys(J.pads)) {
        const a = H.readAudio(J.pads[p].np, 16);
        if (!a || !a.frames) return { why: "cannot read " + path.basename(String(J.pads[p].np)) };
        snd[p] = renderPad(J.pads[p], a, SR);
    }
    const N = Math.round(J.len * 60 / J.bpm * SR), L = new Array(N).fill(0), R = new Array(N).fill(0);
    let i, k, e;
    const ns = J.notes.slice().sort((a, b) => a.t - b.t);
    for (i = 0; i < ns.length; i++) {
        const nt = ns[i], s = snd[nt.p];
        if (!s) continue;
        const start = Math.round(nt.t * 60 / J.bpm * SR), g = Math.pow(10, nt.db / 20);
        let end = s.L.length;
        if (J.choke && (nt.p === 6 || nt.p === 4)) for (k = 0; k < ns.length; k++) if (k !== i && (ns[k].p === 4 || ns[k].p === 6) && (ns[k].t > nt.t || (ns[k].t === nt.t && nt.p === 6 && ns[k].p === 4 && !J.ring))) { end = Math.min(end, Math.round((ns[k].t - nt.t) * 60 / J.bpm * SR)); break; }
        for (e = 0; e < end; e++) {
            const w = end - e < 88 && end < s.L.length ? (end - e) / 88 : 1, at2 = (start + e) % N;
            L[at2] += s.L[e] * g * w; R[at2] += s.R[e] * g * w;
        }
    }
    let pk = 0;
    for (i = 0; i < N; i++) pk = Math.max(pk, Math.abs(L[i]), Math.abs(R[i]));
    const norm = pk > 0 ? Math.pow(10, -1 / 20) / pk : 1;
    for (i = 0; i < N; i++) { L[i] *= norm; R[i] *= norm; }
    return { L: L, R: R };
}
// a 24-bit stereo WAV file
function writeWav(np, L, R, sr) {
    const n = L.length, data = n * 6, b = Buffer.alloc(44 + data);
    b.write("RIFF", 0, "latin1"); b.writeUInt32LE(36 + data, 4); b.write("WAVE", 8, "latin1");
    b.write("fmt ", 12, "latin1"); b.writeUInt32LE(16, 16); b.writeUInt16LE(1, 20); b.writeUInt16LE(2, 22);
    b.writeUInt32LE(sr, 24); b.writeUInt32LE(sr * 6, 28); b.writeUInt16LE(6, 32); b.writeUInt16LE(24, 34);
    b.write("data", 36, "latin1"); b.writeUInt32LE(data, 40);
    const q = (x) => Math.max(-8388608, Math.min(8388607, Math.round(x * 8388608)));
    for (let i = 0, o = 44; i < n; i++, o += 6) { b.writeIntLE(q(L[i]), o, 3); b.writeIntLE(q(R[i]), o + 3, 3); }
    const tmp = np + ".part";
    fs.writeFileSync(tmp, b);
    fs.renameSync(tmp, np);
}
function wavJob(J) {
    const m = mixJob(J);
    if (m.why) return m.why;
    try { H.writeWav(J.out, m.L, m.R, J.sr); } catch (e) { return "cannot write the file (" + e.message + ")"; }
    return "";
}

// everything here is reachable for a test (and readAudio / writeWav can be swapped there)
const H = { readAudio, measure, measureFile, scanDir, mixJob, wavJob, writeWav, AUDIO };
module.exports = H;

// ------------------------------------------------------------------ in a worker: measure what the main process sends
if (!MAIN) {
    wt.parentPort.on("message", (m) => {
        let f = null;
        try { f = measureFile(m.np); } catch (e) { f = null; }
        wt.parentPort.postMessage({ id: m.id, f: f });
    });
}

// ------------------------------------------------------------------ in Max: the messages from and to kj_core.js
let Max = null;
if (MAIN) { try { Max = require("max-api"); } catch (e) { Max = null; } }
if (Max) {
    const enc = (s) => encodeURIComponent(String(s));
    const dec = (s) => { try { return decodeURIComponent(String(s)); } catch (e) { return String(s); } };
    const send = (...a) => { try { Max.outlet(...a); } catch (e) { } };
    const answer = (id, f) => { if (f) send("h_feat", id, f.loud, f.zcr, f.dec, f.len, f.f0); else send("h_nofeat", id); };
    // the workers: one per core (at most 4, one core left for Live)
    const queue = [], idle = [];
    const N = Math.max(1, Math.min(4, (os.cpus() || []).length - 1));
    let workers = 0;
    function startWorker() {
        try {
            const w = new wt.Worker(__filename);
            w.job = null;
            w.on("message", (m) => { w.job = null; answer(m.id, m.f); idle.push(w); pump(); });
            w.on("error", () => { gone(w); });
            w.on("exit", () => { gone(w); });
            workers++;
            idle.push(w);
        } catch (e) { }
    }
    function gone(w) {
        if (w.dead) return;
        w.dead = 1;
        workers--;
        const i = idle.indexOf(w);
        if (i >= 0) idle.splice(i, 1);
        if (w.job) queue.unshift(w.job);
        pump();
    }
    let local = 0;
    function pump() {
        while (queue.length && idle.length) {
            const w = idle.pop();
            if (w.dead) continue;
            w.job = queue.shift();
            w.postMessage(w.job);
        }
        // no workers: measure here, one at a time, with room for other messages in between
        if (queue.length && !workers && !local) {
            local = 1;
            setImmediate(() => {
                local = 0;
                const j = queue.shift();
                if (j) { let f = null; try { f = measureFile(j.np); } catch (e) { f = null; } answer(j.id, f); }
                pump();
            });
        }
    }
    if (wt) for (let i = 0; i < N; i++) startWorker();
    Max.addHandler("hello", () => send("h_ready", HELPER_VERSION, workers));
    Max.addHandler("measure", (id, np) => { queue.push({ id: id, np: dec(np) }); pump(); });
    Max.addHandler("scan", (id, root, maxFiles, maxDepth, maxDirs) => {
        let r = { files: [], full: 0 };
        try { r = scanDir(dec(root), Number(maxFiles), Number(maxDepth), Number(maxDirs)); } catch (e) { }
        for (let i = 0; i < r.files.length; i += 40) send("h_files", id, ...r.files.slice(i, i + 40).map(enc));
        send("h_scandone", id, r.full, r.files.length);
    });
    Max.addHandler("wav", (id, job) => {
        let why = "";
        try { why = wavJob(JSON.parse(dec(job))); } catch (e) { why = String(e.message || e); }
        if (why) send("h_wavfail", id, enc(why)); else send("h_wavdone", id);
    });
    send("h_ready", HELPER_VERSION, workers);
}
