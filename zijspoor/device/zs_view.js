// ZIJSPOOR - display (jsui): the original and variants A-D side by side as small note pictures.
// Notes that a variant changed are drawn in orange; notes taken out (gaps) as orange outlines, muted notes as outlines.
// Click a cell = play that clip (sends "play <n>" to zs_core.js; 0 = original, 1-4 = A-D).
// Drawing only: everything it shows comes from zs_core.js as "json <encoded text>".
autowatch = 0;
inlets = 1;
outlets = 1;
setinletassist(0, "json <data from zs_core.js>");
setoutletassist(0, "play <n>");

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var D = null;
var down = -1;

// colours: only Live's own colours, the same set NACHTBUS and LOGBOEK use
var BG = [0.094, 0.094, 0.094], CELL = [0.125, 0.125, 0.125], CELLON = [0.212, 0.212, 0.212];
var TXT = [0.88, 0.88, 0.88], DIM = [0.557, 0.557, 0.557];
var ORANGE = [0.953, 0.694, 0.4], BLUE = [0.345, 0.753, 0.816];
var KINDTXT = { notes: "other notes", octave: "octave", timing: "timing", length: "note length", velocity: "velocity", gaps: "gaps", "": "" };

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
function tw(s, size, bold) {
    var g = mgraphics;
    g.select_font_face(bold ? "Arial Bold" : "Arial");
    g.set_font_size(size);
    return g.text_measure(String(s))[0];
}
tw.local = 1;
function fit(s, w, size, bold) {
    s = String(s);
    if (tw(s, size, bold) <= w) return s;
    while (s.length > 1 && tw(s + "...", size, bold) > w) s = s.substr(0, s.length - 1);
    return s + "...";
}
fit.local = 1;

var GAP = 4, HEAD = 26;
function cellRect(i, w, h) {
    var cw = (w - GAP * 4) / 5;
    return [i * (cw + GAP), 0, cw, h];
}
cellRect.local = 1;

function paint() {
    var g = mgraphics, sz = g.size, w = sz[0], h = sz[1], i;
    col(BG);
    g.rectangle(0, 0, w, h);
    g.fill();
    if (!D || !D.cells || !D.cells.length) { paintGuide(w, h); return; }
    // shared pitch range and time range, so the five pictures can be compared
    var lo = 127, hi = 0, k, n, c;
    for (i = 0; i < D.cells.length; i++) {
        c = D.cells[i];
        if (!c.notes) continue;
        for (k = 0; k < c.notes.length; k++) { n = c.notes[k]; lo = Math.min(lo, n[0]); hi = Math.max(hi, n[0]); }
    }
    if (lo > hi) { lo = 60; hi = 72; }
    if (hi - lo < 11) { var mid = (lo + hi) / 2; lo = Math.floor(mid - 5.5); hi = lo + 11; }
    var ls = D.ls || 0, le = D.le || 4;
    for (i = 0; i < 5; i++) paintCell(cellRect(i, w, h), D.cells[i] || { label: "?", there: 0 }, i, lo, hi, ls, le);
}

// no clip yet: show the four steps, big and simple
function paintGuide(w, h) {
    var g = mgraphics, i, y;
    col(CELL);
    g.rectangle(0, 0, w, h);
    g.fill();
    var steps = [
        ["1", "Click a MIDI clip in Session view", "(any track; the clip you want variations of)"],
        ["2", "Press GET CLIP", "(left). Its name appears under the button"],
        ["3", "Press MAKE", "(right). Four variants A-D appear in the slots below your clip"],
        ["4", "Click a picture here to listen", "Below each picture: choose what it changes, LOCK the ones you like"]
    ];
    var top = (D && D.msg) ? 22 : 8;
    if (D && D.msg) txt(D.msg, 10, 15, 9, ORANGE, true);
    var rh = (h - top - 4) / 4;
    for (i = 0; i < 4; i++) {
        y = top + i * rh;
        col(ORANGE);
        g.ellipse(10, y + rh / 2 - 8, 16, 16);
        g.fill();
        txt(steps[i][0], 18 - tw(steps[i][0], 10, true) / 2, y + rh / 2 + 4, 10, BG, true);
        txt(steps[i][1], 34, y + rh / 2 - 1, 10, TXT, true);
        txt(steps[i][2], 34, y + rh / 2 + 9, 8, DIM);
    }
}
paintGuide.local = 1;

function paintCell(r, c, i, lo, hi, ls, le) {
    var g = mgraphics, x = r[0], y = r[1], w = r[2], h = r[3], k, n;
    var locked = i > 0 && D.locks && D.locks[i - 1];
    col(c.there ? CELLON : CELL);
    g.rectangle(x, y, w, h);
    g.fill();
    // header: letter + what changed
    txt(c.label, x + 5, y + 12, 9, i === 0 ? TXT : (c.there ? ORANGE : DIM), true);
    var sub = i === 0 ? (c.name || "") : (c.there ? KINDTXT[c.kind || ""] || "" : "empty");
    txt(fit(sub, w - 10, 8), x + 5, y + 22, 8, DIM);
    if (locked) txt("LOCKED", x + w - 4 - tw("LOCKED", 7, true), y + 12, 7, BLUE, true);
    // the notes
    var px = x + 4, py = y + HEAD + 2, pw = w - 8, ph = h - HEAD - 6;
    col(BG);
    g.rectangle(px, py, pw, ph);
    g.fill();
    if (c.there && c.notes) {
        var rows = hi - lo + 1, nh = Math.max(1, Math.min(4, ph / rows)), span = Math.max(0.25, le - ls);
        // beat lines
        for (k = 0; k <= Math.floor(span); k++) {
            col(CELL, k % 4 === 0 ? 1 : 0.6);
            g.rectangle(px + pw * k / span, py, 1, ph);
            g.fill();
        }
        for (k = 0; k < c.notes.length; k++) {
            n = c.notes[k];
            var s = n[1] - ls;
            if (s < 0 || s >= span) continue;
            var nx = px + pw * s / span, nw = Math.max(1.5, Math.min(pw * n[2] / span, px + pw - nx));
            var ny = py + ph - (n[0] - lo + 1) * (ph / rows) + (ph / rows - nh) / 2;
            var cc = n[5] ? ORANGE : (i === 0 ? TXT : DIM), a = 0.45 + 0.55 * n[3] / 127;
            if (n[4]) {
                col(cc, 0.8);
                g.set_line_width(1);
                g.rectangle(nx + 0.5, ny + 0.5, Math.max(1, nw - 1), Math.max(1, nh - 1));
                g.stroke();
            } else {
                col(cc, a);
                g.rectangle(nx, ny, nw, nh);
                g.fill();
            }
        }
    } else if (i > 0) {
        var t = (D.step === 3) ? "3: press MAKE" : "press MAKE";
        txt(t, px + pw / 2 - tw(t, 8) / 2, py + ph / 2 + 3, 8, DIM);
    }
    // playing = cyan frame; clicked or waiting to start (launch quantization) = orange frame
    if (down === i || c.trig) col(ORANGE);
    else if (c.play) col(BLUE);
    else return;
    g.set_line_width(2);
    g.rectangle(x + 1, y + 1, w - 2, h - 2);
    g.stroke();
}
paintCell.local = 1;

var release = new Task(function () { down = -1; mgraphics.redraw(); });
function onclick(x, y) {
    var sz = mgraphics.size;
    for (var i = 0; i < 5; i++) {
        var r = cellRect(i, sz[0], sz[1]);
        if (x >= r[0] && x < r[0] + r[2]) {
            down = i;
            mgraphics.redraw();
            outlet(0, "play", i);
            release.cancel();
            release.schedule(400);
            return;
        }
    }
}
