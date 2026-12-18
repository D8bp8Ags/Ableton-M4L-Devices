// NACHTBUS - SYNTH page module display (jsui). One instance per module, argument = module index:
// 0 KICK, 1 SUB, 2 CHORD, 3 HATS, 4 ECHO / ROOM.
// Draws the shape the current knob settings give (envelope, pitch / filter curve, waveform, echo repeats)
// and a live trace of what that voice is doing right now (fed by "lvl <peak>" messages).
// Display only: no audio and no parameter changes happen here.
autowatch = 0;
inlets = 1;
outlets = 0;
setinletassist(0, "lvl <peak 0..1>");

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var MOD = (jsarguments.length > 1) ? Number(jsarguments[1]) : 0;
var COL = [[0.925, 0.357, 0.314], [0.278, 0.412, 0.694], [0.725, 0.863, 0.914], [0.388, 0.843, 0.365], [0.345, 0.753, 0.816]][MOD] || [0.633, 0.633, 0.633];
var ACC = [0.953, 0.694, 0.4];   // second curve (pitch / filter / room)
var NH = 96;
var trace = [], i;
for (i = 0; i < NH; i++) trace.push(0);
var peakNow = 0;
var vals = {};
var LY = 9;   // label baseline
var timer = new Task(refresh, this);
timer.interval = 90;   // ~11 times a second, and only for the page that is shown
timer.repeat();

// find a knob by name on whichever page it lives (pg<N>_name); results are cached
var found = {};
function knob(name) {
    if (found[name]) return found[name];
    var base = name.replace(/^pg\d_/, ""), o = this.patcher.getnamed(name), i;
    for (i = 0; !o && i < 10; i++) o = this.patcher.getnamed("pg" + i + "_" + base);
    if (o) found[name] = o;
    return o;
}
knob.local = 1;

var used = {}, quiet = 0, lastKnobs = "";
// the knob values this display drew with last time; a change means the curves must be redrawn
function knobKey() {
    var k = "", n;
    for (n in used) { var o = knob(n); k += o ? o.getvalueof() + "," : ","; }
    return k;
}
knobKey.local = 1;

function v(name, dflt) {
    used[name] = 1;
    var o = knob(name);
    if (!o) return dflt;
    var x = Number(o.getvalueof());
    return isNaN(x) ? dflt : x;
}
v.local = 1;

function lvl(x) { peakNow = Math.max(peakNow, Math.abs(Number(x))); }

function refresh() {
    if (this.box && this.box.hidden) { peakNow = 0; return; }
    var db = peakNow > 0.00001 ? 20 * Math.log(peakNow) / Math.LN10 : -90;
    var nv = Math.max(0, Math.min(1, (db + 48) / 48));
    peakNow = 0;
    // silence and an empty trace: nothing moves, so no redraw (knob changes still redraw the curves)
    if (nv == 0 && trace[NH - 1] == 0 && quiet > NH) { if (knobKey() == lastKnobs) return; }
    quiet = nv == 0 ? quiet + 1 : 0;
    trace.shift();
    trace.push(nv);
    lastKnobs = knobKey();
    mgraphics.redraw();
}
refresh.local = 1;

function bang() { mgraphics.redraw(); }

// ------------------------------------------------------------------ curve helpers
function plot(g, w, h, n, fn, c, a, lw) {
    var k, x, y;
    g.set_source_rgba(c[0], c[1], c[2], a);
    g.set_line_width(lw || 1.5);
    for (k = 0; k <= n; k++) {
        x = 2 + (w - 4) * k / n;
        y = h - 3 - (h - 8) * Math.max(0, Math.min(1, fn(k / n)));
        if (k == 0) g.move_to(x, y); else g.line_to(x, y);
    }
    g.stroke();
}
plot.local = 1;

function label(g, x, y, t, c, a) {
    g.set_source_rgba(c[0], c[1], c[2], a);
    g.move_to(x, y);
    g.show_text(t);
    return x + g.text_measure(t)[0] + 6;   // x where the next label can start
}
label.local = 1;

function logpos(f, lo, hi) { return Math.log(Math.max(lo, f) / lo) / Math.log(hi / lo); }
logpos.local = 1;

// ------------------------------------------------------------------ drawing
function paint() {
    var g = mgraphics, w = g.size[0], h = g.size[1], k;
    g.set_source_rgba(0.094, 0.094, 0.094, 1);
    g.rectangle(0, 0, w, h);
    g.fill();
    g.select_font_face("Arial Bold");
    g.set_font_size(h > 80 ? 10 : 8);

    // live activity: filled trace, newest on the right
    g.set_source_rgba(COL[0], COL[1], COL[2], 0.13);
    g.move_to(0, h);
    for (k = 0; k < NH; k++) g.line_to(w * k / (NH - 1), h - (h - 14) * trace[k]);
    g.line_to(w, h);
    g.close_path();
    g.fill();

    LY = h > 80 ? 13 : 9;
    if (MOD == 0) drawKick(g, w, h);
    else if (MOD == 1) drawSub(g, w, h);
    else if (MOD == 2) drawChord(g, w, h);
    else if (MOD == 3) drawHats(g, w, h);
    else drawFx(g, w, h);
    // time span of the curves (bottom right)
    var span = ["0,6 s", "1 s", "1,2 s", "0,45 s", ""][MOD] || "";
    if (span != "" && h > 80) {
        g.set_font_size(8);
        g.set_source_rgba(1, 1, 1, 0.35);
        g.move_to(w - g.text_measure(span)[0] - 4, h - 4);
        g.show_text(span);
    }
}

function drawKick(g, w, h) {
    var T = 0.6;
    var att = v("pg2_k_att", 0.4) * 0.001, hold = v("pg2_k_hold", 10) * 0.001, dec = v("pg1_kick_dec", 170) * 0.001;
    var tune = v("pg1_kick_tune", 46), sweep = v("pg1_kick_sweep", 110), st = v("pg2_k_stime", 22) * 0.001;
    var chirp = v("pg2_k_chirp", 700);
    plot(g, w, h, 80, function (x) {
        var t = x * T, e = Math.min(1, t / Math.max(0.00002, att));
        return e * (t < hold ? 1 : Math.exp(-(t - hold) * 4.6 / Math.max(0.02, dec - hold)));
    }, COL, 1, 1.8);
    plot(g, w, h, 80, function (x) {
        var t = x * T * 0.25, f = tune + (sweep - tune) * Math.exp(-t / Math.max(0.001, st)) + chirp * Math.exp(-t / 0.0016);
        return logpos(f, 25, 3000);
    }, ACC, 0.9, 1.2);
    label(g, label(g, 4, LY, "VOLUME", COL, 0.9), LY, "TOONHOOGTE", ACC, 0.9);
}
drawKick.local = 1;

function drawSub(g, w, h) {
    var half = w * 0.55;
    var att = v("pg2_s_att", 4) * 0.001, rel = v("pg2_s_rel", 4) * 0.001, dec = v("pg1_sub_dec", 2000);
    var T = 1.0;
    plot(g, half, h, 60, function (x) {
        var t = x * T, e = 1 - Math.exp(-t / Math.max(0.001, att));
        var d = dec >= 1990 ? 1 : Math.exp(-t * 4.6 / (dec * 0.001));
        if (x > 0.85) e *= Math.exp(-(x - 0.85) * T / Math.max(0.001, rel));
        return e * d;
    }, COL, 1, 1.8);
    // one cycle of the waveform (Shape + Harm), right side
    var sh = v("pg2_s_shape", 0) * 0.01, hm = v("pg2_s_harm", 12) * 0.01;
    var x0 = half + 4, ww = w - x0 - 2, k, n = 48, ph, y, s;
    g.set_source_rgba(ACC[0], ACC[1], ACC[2], 0.95);
    g.set_line_width(1.3);
    for (k = 0; k <= n; k++) {
        ph = k / n;
        var tri = Math.abs(4 * ((ph + 0.75) % 1) - 2) - 1;
        s = Math.sin(2 * Math.PI * ph) * (1 - sh) + tri * sh + hm * Math.sin(4 * Math.PI * ph);
        y = h / 2 - s / (1 + hm) * (h / 2 - 6);
        if (k == 0) g.move_to(x0 + ww * ph, y); else g.line_to(x0 + ww * ph, y);
    }
    g.stroke();
    label(g, 4, LY, dec >= 1990 ? "VOLUME (DRONE)" : "VOLUME", COL, 0.9);
    label(g, x0, LY, "GOLFVORM", ACC, 0.9);
}
drawSub.local = 1;

function drawChord(g, w, h) {
    var T = 1.2;
    var att = v("pg2_c_att", 2) * 0.001, sdec = v("pg1_stab_dec", 220) * 0.001;
    var cut = v("pg1_cutoff", 700), famt = v("pg2_c_famt", 2.2), fdec = v("pg2_c_fdec", 55) * 0.01;
    plot(g, w, h, 80, function (x) {
        var t = x * T;
        return Math.min(1, t / Math.max(0.0002, att)) * Math.exp(-t * 4.6 / sdec);
    }, COL, 1, 1.8);
    plot(g, w, h, 80, function (x) {
        var t = x * T, fe = Math.exp(-t * 4.6 / Math.max(0.001, sdec * fdec));
        return logpos(cut * Math.pow(2, famt * fe * 0.9), 60, 16000);
    }, ACC, 0.9, 1.2);
    label(g, label(g, 4, LY, "VOLUME", COL, 0.9), LY, "FILTER", ACC, 0.9);
}
drawChord.local = 1;

function drawHats(g, w, h) {
    var T = 0.45;
    var att = v("pg2_h_att", 0) * 0.001, od = v("pg1_open_dec", 110) * 0.001, cd = v("pg1_closed_dec", 12) * 0.001;
    var choke = v("pg2_h_choke", 0) * 0.01;
    var chokeAt = 0.5;   // drawn as if a closed hat follows halfway
    plot(g, w, h, 90, function (x) {
        var t = x * T, e = Math.min(1, t / Math.max(0.00002, att)) * Math.exp(-t * 4.6 / od);
        return x > chokeAt ? e * (1 - choke) : e;
    }, COL, 1, 1.8);
    plot(g, w, h, 90, function (x) {
        var t = x * T;
        return 0.7 * Math.min(1, t / Math.max(0.00002, att)) * Math.exp(-t * 4.6 / cd);
    }, ACC, 0.9, 1.2);
    var nx = label(g, label(g, 4, LY, "OPEN", COL, 0.9), LY, "CLOSED", ACC, 0.9);
    if (choke > 0.01) label(g, Math.max(nx, w * chokeAt + 2), LY, "CHOKE", COL, 0.6);
}
drawHats.local = 1;

function drawFx(g, w, h) {
    var fb = v("pg1_feedback", 62) * 0.01, rdec = v("pg1_room_dec", 4.5) * v("pg2_r_size", 1.3) / 1.3;
    var k, n = 12, x, a = 1;
    // echo repeats: each bar is one repeat, height = how loud it still is
    for (k = 0; k < n; k++) {
        x = 4 + k * (w * 0.6 - 8) / n;
        g.set_source_rgba(COL[0], COL[1], COL[2], 0.9);
        g.rectangle(x, h - 3 - (h - 12) * a, 4, (h - 12) * a);
        g.fill();
        a *= fb;
    }
    // room tail (RT60) on the right
    var x0 = w * 0.62;
    g.set_source_rgba(ACC[0], ACC[1], ACC[2], 0.9);
    g.set_line_width(1.2);
    for (k = 0; k <= 40; k++) {
        var t = k / 40 * 8, yy = h - 3 - (h - 12) * Math.pow(10, -3 * t / Math.max(0.3, rdec));
        if (k == 0) g.move_to(x0 + (w - x0 - 2) * k / 40, yy); else g.line_to(x0 + (w - x0 - 2) * k / 40, yy);
    }
    g.stroke();
    label(g, 4, LY, "ECHO", COL, 0.9);
    label(g, x0 + 2, LY, "GALM", ACC, 0.9);
}
drawFx.local = 1;

function onresize(w, h) { mgraphics.redraw(); }
onresize.local = 1;
