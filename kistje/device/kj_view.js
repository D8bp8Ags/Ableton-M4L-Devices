// KISTJE - display (jsui): the twelve pads of the kit, in two rows of six.
// Per pad: its name and note, a heart (favourite), the sample on it, and three small buttons: RND, LOCK and MUTE.
// Click a pad = hear it. Sends "hit <n>", "rnd <n>", "lock <n>" or "heart <n>" to kj_core.js.
// Drawing only: everything it shows comes from kj_core.js as "json <encoded text>".
autowatch = 0;
inlets = 1;
outlets = 1;
setinletassist(0, "json <data from kj_core.js>");
setoutletassist(0, "hit / rnd / lock / mute / heart <n>");

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var D = null;
var down = -1, downPart = "", fresh = [];
// pads that just got a new sample light up for a moment
var unfresh = new Task(function () { fresh = []; mgraphics.redraw(); });

// colours: only Live's own colours, the same set the other devices use
var BG = [0.094, 0.094, 0.094], CELL = [0.125, 0.125, 0.125], CELLON = [0.212, 0.212, 0.212];
var BTN = [0.30, 0.30, 0.30], TXT = [0.88, 0.88, 0.88], DIM = [0.557, 0.557, 0.557];
var ORANGE = [0.953, 0.694, 0.4], BLUE = [0.345, 0.753, 0.816], RED = [0.86, 0.42, 0.40];
var NOTES = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"];

function dec(s) {
    var out = "", i = 0;
    while (i < s.length) {
        if (s.charAt(i) === "_") {
            var k = s.charAt(i + 1);
            if (k === "x") { out += ","; i += 2; }
            else if (k === "y") { out += "\""; i += 2; }
            else { out += String.fromCharCode(parseInt(s.substr(i + 1, 4), 16)); i += 5; }
        }
        else { out += s.charAt(i); i++; }
    }
    return out;
}
dec.local = 1;
function json(s) {
    try { D = JSON.parse(dec(String(s))); } catch (e) { return; }
    if (D.fresh && D.fresh.length) { fresh = D.fresh; unfresh.cancel(); unfresh.schedule(700); }
    mgraphics.redraw();
}

function col(c, a) { mgraphics.set_source_rgba(c[0], c[1], c[2], a === undefined ? 1 : a); }
col.local = 1;
function txt(s, x, y, size, c, bold) {
    var g = mgraphics;
    g.select_font_face(bold ? "Arial Bold" : "Arial");
    g.set_font_size(size);
    col(c);
    g.move_to(x, y);
    g.show_text(String(s));
}
txt.local = 1;
// text widths and shortened names are worked out once and remembered: Live redraws the display often (for example
// while you scroll the device chain), and measuring text letter by letter on every redraw made that feel slow
var widths = {}, nwidths = 0, fits = {}, nfits = 0;
function tw(s, size, bold) {
    var k = size + (bold ? "b" : "") + "|" + s;
    if (widths[k] !== undefined) return widths[k];
    if (++nwidths > 4000) { widths = {}; nwidths = 1; }
    var g = mgraphics;
    g.select_font_face(bold ? "Arial Bold" : "Arial");
    g.set_font_size(size);
    return (widths[k] = g.text_measure(String(s))[0]);
}
tw.local = 1;
function fit(s, w, size, bold) {
    s = String(s);
    var k = Math.round(w) + "|" + size + (bold ? "b" : "") + "|" + s, t = s;
    if (fits[k] !== undefined) return fits[k];
    if (++nfits > 2000) { fits = {}; nfits = 1; }
    if (tw(t, size, bold) > w) {
        // halve the search instead of taking one letter off at a time
        var lo = 1, hi = t.length - 1, mid;
        while (lo < hi) { mid = Math.ceil((lo + hi) / 2); if (tw(t.substr(0, mid) + "...", size, bold) <= w) lo = mid; else hi = mid - 1; }
        t = t.substr(0, lo) + "...";
    }
    return (fits[k] = t);
}
fit.local = 1;
function noteName(n) { return NOTES[n % 12] + (Math.floor(n / 12) - 2); }
noteName.local = 1;

var GAP = 4, BH = 15;
// where each pad sits: bottom row KICK SNARE CLAP RIM TOM PERC, top row CL HAT OP HAT TOP HAT SHAKER CYMBAL PERC 2
var SLOT = [0, 3, 1, 2, 6, 5, 7, 10, 9, 11, 8, 4];
function cellRect(i, w, h) {
    var cols = 6, cw = (w - GAP * (cols - 1)) / cols, ch = (h - GAP) / 2;
    var s = SLOT[i] === undefined ? i : SLOT[i], row = s < cols ? 1 : 0, c = s % cols;
    return [c * (cw + GAP), row * (ch + GAP), cw, ch];
}
cellRect.local = 1;
function buttons(r) {
    var bw = (r[2] - 16) / 3, by = r[1] + r[3] - BH - 4;
    return { rnd: [r[0] + 4, by, bw, BH], lock: [r[0] + 8 + bw, by, bw, BH], mute: [r[0] + 12 + 2 * bw, by, bw, BH],
             heart: [r[0] + r[2] - 42, r[1] + 2, 16, 14] };
}
// a small heart: filled = favourite
function paintHeart(r, on) {
    var g = mgraphics, cx = r[0] + r[2] / 2, cy = r[1] + r[3] / 2, s = 4.2;
    g.move_to(cx, cy + s * 1.1);
    g.curve_to(cx - s * 2.1, cy - s * 0.2, cx - s * 1.1, cy - s * 1.6, cx, cy - s * 0.55);
    g.curve_to(cx + s * 1.1, cy - s * 1.6, cx + s * 2.1, cy - s * 0.2, cx, cy + s * 1.1);
    g.close_path();
    if (on) { col(ORANGE); g.fill(); }
    else { col(DIM, 0.8); g.set_line_width(1); g.stroke(); }
}
paintHeart.local = 1;
buttons.local = 1;

function paint() {
    var g = mgraphics, sz = g.size, w = sz[0], h = sz[1], i;
    col(BG);
    g.rectangle(0, 0, w, h);
    g.fill();
    if (!D || !D.pads) return;
    if (!D.folder || !D.kit) { paintGuide(w, h); return; }
    for (i = 0; i < D.pads.length; i++) paintPad(cellRect(i, w, h), D.pads[i], i);
}

// no kit yet: show the steps, big and simple
function paintGuide(w, h) {
    var g = mgraphics, i, y;
    col(CELL);
    g.rectangle(0, 0, w, h);
    g.fill();
    var steps = [
        ["1", "Pick your samples in the list", "(left): your Places from Live's browser, User Library, packs, or a folder you ADD. A whole pack works best"],
        ["2", "Press MAKE KIT", "(right). A Drum Rack appears after KISTJE, a sample on each pad, and a starter beat"],
        ["3", "Click a pad here to hear it", "RND = another sample (ANY, SIMILAR or OTHER, right). LOCK = keep it. MUTE = silent. Heart = favourite"]
    ];
    var done = D.folder ? 1 : 0;
    var rh = (h - 8) / 3;
    for (i = 0; i < 3; i++) {
        y = 4 + i * rh;
        col(i < done ? BLUE : ORANGE);
        g.ellipse(10, y + rh / 2 - 9, 18, 18);
        g.fill();
        txt(i < done ? "ok" : steps[i][0], 19 - tw(i < done ? "ok" : steps[i][0], 9, true) / 2, y + rh / 2 + 3.5, 9, BG, true);
        txt(steps[i][1], 36, y + rh / 2 - 1, 11, i < done ? DIM : TXT, true);
        txt(steps[i][2], 36, y + rh / 2 + 11, 8.5, DIM);
    }
}
paintGuide.local = 1;

function paintPad(r, p, i) {
    var g = mgraphics, x = r[0], y = r[1], w = r[2], h = r[3];
    col(p.s ? CELLON : CELL);
    g.rectangle(x, y, w, h);
    g.fill();
    txt(p.n, x + 5, y + 12, 9.5, ORANGE, true);
    var nn = noteName(p.note);
    txt(nn, x + w - 5 - tw(nn, 8), y + 12, 8, DIM);
    if (p.o) {
        txt("own instrument", x + 5, y + 26, 8.5, DIM);
        txt("left alone", x + 5, y + 37, 8, DIM);
    } else if (p.s) {
        txt(fit(p.s, w - 10, 9, true), x + 5, y + 26, 9, TXT, true);
        if (p.d) txt(fit(p.d, w - 10, 8), x + 5, y + 37, 8, DIM);
    } else {
        txt("empty", x + 5, y + 26, 8.5, DIM);
    }
    var b = buttons(r);
    if (p.s) paintHeart(b.heart, p.h);
    paintBtn(b.rnd, "RND", down === i && downPart === "rnd" ? 1 : 0, ORANGE);
    paintBtn(b.lock, "LOCK", p.l, BLUE);
    paintBtn(b.mute, "MUTE", p.m, RED);
    // a muted pad: its name and sample greyed out
    if (p.m) { col(BG, 0.55); g.rectangle(x, y, w, b.rnd[1] - y - 2); g.fill(); }
    if (fresh.indexOf(i) >= 0) {
        col(ORANGE, 0.25);
        g.rectangle(x, y, w, h);
        g.fill();
        col(ORANGE);
        g.set_line_width(2);
        g.rectangle(x + 1, y + 1, w - 2, h - 2);
        g.stroke();
    } else if (down === i && downPart === "hit") {
        col(ORANGE);
        g.set_line_width(2);
        g.rectangle(x + 1, y + 1, w - 2, h - 2);
        g.stroke();
    } else if (p.l) {
        col(BLUE, 0.8);
        g.set_line_width(1);
        g.rectangle(x + 0.5, y + 0.5, w - 1, h - 1);
        g.stroke();
    }
}
paintPad.local = 1;
function paintBtn(r, label, on, c) {
    var g = mgraphics;
    col(on ? c : BTN);
    g.rectangle(r[0], r[1], r[2], r[3]);
    g.fill();
    txt(label, r[0] + r[2] / 2 - tw(label, 8, true) / 2, r[1] + r[3] / 2 + 3, 8, on ? BG : TXT, true);
}
paintBtn.local = 1;

function inside(x, y, r) { return x >= r[0] && x < r[0] + r[2] && y >= r[1] && y < r[1] + r[3]; }
inside.local = 1;
var release = new Task(function () { down = -1; downPart = ""; mgraphics.redraw(); });
function onclick(x, y) {
    if (!D || !D.pads || !D.folder || !D.kit) return;
    var sz = mgraphics.size;
    for (var i = 0; i < D.pads.length; i++) {
        var r = cellRect(i, sz[0], sz[1]);
        if (!inside(x, y, r)) continue;
        var b = buttons(r);
        downPart = inside(x, y, b.rnd) ? "rnd" : (inside(x, y, b.lock) ? "lock" : (inside(x, y, b.mute) ? "mute" :
                   (inside(x, y, b.heart) && D.pads[i].s ? "heart" : "hit")));
        down = i;
        mgraphics.redraw();
        outlet(0, downPart, i);
        release.cancel();
        release.schedule(300);
        return;
    }
}
