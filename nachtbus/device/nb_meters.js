// NACHTBUS - MASTER displays (jsui): GR dB, LUFS-S, PEAK dBFS and 4-band crossover meters.
// Reads the output only; never touches the sound.
autowatch = 0;
inlets = 1;
outlets = 0;
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var gr = 0, lufs = -70, peak = 0;
var bands = [0, 0, 0, 0];
var holds = [-48, -48, -48, -48];
var holdT = [0, 0, 0, 0];
var NAMES = ["SUB", "LOW", "MID", "HIGH"];
var SEG = 28, LO = -48;
var COL = [0.345, 0.753, 0.816];

// redraw at most 12.5 times a second, only when the MASTER page is shown and a value changed
var lastKey = "";
var tsk = new Task(function () {
    if (this.box && this.box.hidden) return;
    var k = [gr.toFixed(1), lufs.toFixed(1), peak.toFixed(3)].concat(bands.map(function (x) { return Math.round(todb(x)); }), holds.map(Math.round)).join(",");
    if (k == lastKey) return;
    lastKey = k;
    mgraphics.redraw();
}, this);
tsk.interval = 80;
tsk.repeat();
function notifydeleted() { tsk.cancel(); tsk.freepeer(); }
function onresize(w, h) { lastKey = ""; }

function grval(v) { gr = Math.max(0, v); }
function lufsval(v) { lufs = v; }
function peakval(v) { peak = v; }
function band(i, v) {
    i = Math.max(0, Math.min(3, Math.round(i)));
    bands[i] = v;
    var db = todb(v), now = Date.now();
    if (db >= holds[i] || now - holdT[i] > 1000) { holds[i] = db; holdT[i] = now; }
}

function todb(v) { return v > 0.0000001 ? 20 * Math.log(v) / Math.LN10 : -120; }
function fmt(v, d) { var p = Math.pow(10, d); return (Math.round(v * p) / p).toFixed(d); }

function paint() {
    var g = mgraphics, sz = g.size, w = sz[0], h = sz[1], i, s;
    g.set_source_rgba(0.094, 0.094, 0.094, 1);
    g.rectangle(0, 0, w, h);
    g.fill();
    g.select_font_face("Arial Bold");

    // readouts
    var rows = [["GR dB", gr > 0.05 ? "-" + fmt(gr, 1) : "0.0"],
                ["LUFS-S", lufs <= -69.9 ? "-inf" : fmt(lufs, 1)],
                ["PEAK dBFS", todb(peak) < -99 ? "-inf" : fmt(todb(peak), 1)]];
    for (i = 0; i < 3; i++) {
        var y = 4 + i * 25;
        g.set_source_rgba(0.14, 0.14, 0.14, 1);
        g.rectangle(0, y, 96, 22);
        g.fill();
        g.set_font_size(7);
        g.set_source_rgba(1, 1, 1, 0.5);
        g.move_to(4, y + 9);
        g.show_text(rows[i][0]);
        g.set_font_size(11);
        g.set_source_rgba(COL[0], COL[1], COL[2], 1);
        var m = g.text_measure(rows[i][1]);
        g.move_to(92 - m[0], y + 19);
        g.show_text(rows[i][1]);
    }

    // crossover meters: 4 bands, -48..0 dB in 28 segments, 1 s peak hold
    var x0 = 132, bw = w - x0 - 4, segw = bw / SEG;
    g.set_font_size(7);
    for (i = 0; i < 4; i++) {
        var by = 6 + i * 18, db = todb(bands[i]);
        g.set_source_rgba(1, 1, 1, 0.55);
        g.move_to(104, by + 9);
        g.show_text(NAMES[i]);
        for (s = 0; s < SEG; s++) {
            var segDb = LO + (s + 1) * (-LO / SEG);
            var lit = db >= segDb - (-LO / SEG);
            var hot = segDb > -6, warm = segDb > -18;
            var c = hot ? [0.925, 0.357, 0.314] : (warm ? [0.88, 0.88, 0.88] : COL);
            g.set_source_rgba(c[0], c[1], c[2], lit ? 0.95 : 0.12);
            g.rectangle(x0 + s * segw, by, segw - 1, 11);
            g.fill();
        }
        if (holds[i] > LO) {
            var hs = Math.min(SEG - 1, Math.floor((holds[i] - LO) / (-LO / SEG)));
            g.set_source_rgba(1, 1, 1, 0.9);
            g.rectangle(x0 + hs * segw, by, 2, 11);
            g.fill();
        }
    }
}
