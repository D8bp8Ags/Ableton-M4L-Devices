// Runs overstap.genexpr in Node, for tests (no Max needed). Handles only the small part of GenExpr
// that overstap.genexpr uses: Param / History / Delay declarations, assignments, ternaries, and
// the operators max min floor pow exp tan tanh clamp abs sqrt noise.
const fs = require("fs");
const path = require("path");

function load(file, sr, seed) {
    let src = fs.readFileSync(file || path.join(__dirname, "..", "source", "overstap.genexpr"), "utf8");
    src = src.replace(/\/\/.*$/gm, "");
    const params = {}, hist = {}, delays = {};
    const body = [];
    for (let st of src.split(";")) {
        st = st.trim();
        if (!st) continue;
        let m;
        if ((m = /^Param\s+(\w+)\(([-\d.]+)\)$/.exec(st))) { params[m[1]] = +m[2]; continue; }
        if ((m = /^History\s+(\w+)\(([-\d.]+)\)$/.exec(st))) { hist[m[1]] = +m[2]; continue; }
        if ((m = /^Delay\s+(\w+)\((\d+)\)$/.exec(st))) { delays[m[1]] = +m[2]; continue; }
        body.push(st);
    }
    const isH = (n) => Object.prototype.hasOwnProperty.call(hist, n);
    const isP = (n) => Object.prototype.hasOwnProperty.call(params, n);
    const locals = new Set();
    const js = body.map((st) => {
        st = st.replace(/\b([A-Za-z_]\w*)\b/g, (w) => {
            if (isH(w)) return "H." + w;
            if (isP(w)) return "P." + w;
            if (delays[w] !== undefined) return "D." + w;
            if (/^in\d$/.test(w)) return "I[" + (+w.slice(2) - 1) + "]";
            if (/^out\d+$/.test(w)) return "O[" + (+w.slice(3) - 1) + "]";
            if (w === "samplerate") return "SR";
            return w;
        });
        const m = /^(\w+)\s*=/.exec(st);
        if (m && !locals.has(m[1]) && !/^(H|P|D|O|I)$/.test(m[1])) { locals.add(m[1]); return "let " + st + ";"; }
        return st + ";";
    }).join("\n");
    let s = seed || 1;
    const noise = () => { s = (s * 1664525 + 1013904223) % 4294967296; return s / 2147483648 - 1; };
    function Delay(n) { this.b = new Float64Array(n); this.w = 0; this.n = n; }
    Delay.prototype.read = function (d) {
        d = Math.max(0, Math.min(this.n - 1, d));
        const i = Math.floor(d), f = d - i;
        const a = this.b[(this.w - i + this.n * 2) % this.n], b = this.b[(this.w - i - 1 + this.n * 2) % this.n];
        return a + (b - a) * f;
    };
    Delay.prototype.write = function (v) { this.w = (this.w + 1) % this.n; this.b[this.w] = v; };
    // read(d): d samples ago; the write of this sample happens after the reads (as in gen~)
    Delay.prototype.read = (function (orig) { return function (d) { return orig.call(this, d - 1 < 0 ? 0 : d - 1); }; })(Delay.prototype.read);
    const D = {};
    for (const k in delays) D[k] = new Delay(delays[k]);
    const H = Object.assign({}, hist), P = Object.assign({}, params);
    const fn = new Function("H", "P", "D", "I", "O", "SR", "max", "min", "floor", "pow", "exp", "tan", "tanh", "clamp", "abs", "noise", "sqrt", "sin", js);
    const clamp = (x, a, b) => Math.min(b, Math.max(a, x));
    const O = new Float64Array(16);
    return {
        P, H,
        tick(I) { fn(H, P, D, I, O, sr, Math.max, Math.min, Math.floor, Math.pow, Math.exp, Math.tan, Math.tanh, clamp, Math.abs, noise, Math.sqrt, Math.sin); return O; },
    };
}
module.exports = { load };
