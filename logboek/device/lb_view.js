// LOGBOEK - display panels (jsui). One script, three instances; the argument says which panel:
//   timer  focus-block ring, time left, focus time of this session and of this Set (click = stop the flashing)
//   log    the log book: notes, finished blocks and snapshots, newest on top (drag up / down to scroll)
//   snaps  the 8 mixer snapshot slots (click a slot to select it)
// Drawing only: everything it shows comes from lb_core.js as "json <encoded text>".
autowatch = 0;
inlets = 1;
outlets = 1;
setinletassist(0, "json <data from lb_core.js>");
setoutletassist(0, "select <slot> (snapshot panel), ack (timer panel)");

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var ROLE = (jsarguments.length > 1) ? String(jsarguments[1]) : "timer";
var D = null;          // last data from lb_core.js
var scroll = 0, dragY = -1, dragScroll = 0;

// colours: only Live theme colours (display background, text greys, Live orange, theme blue)
var BG = [0.094, 0.094, 0.094], CELL = [0.125, 0.125, 0.125], CELLON = [0.212, 0.212, 0.212];
var TXT = [0.86, 0.86, 0.86], DIM = [0.557, 0.557, 0.557], FAINT = [0.33, 0.33, 0.33];
var ORANGE = [0.953, 0.694, 0.4], BLUE = [0.345, 0.753, 0.816];
var KINDCOL = { note: TXT, block: ORANGE, snap: BLUE, recall: BLUE };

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
// cut text so it fits in w pixels
function fit(s, w, size, bold) {
    s = String(s);
    if (tw(s, size, bold) <= w) return s;
    while (s.length > 1 && tw(s + "...", size, bold) > w) s = s.substr(0, s.length - 1);
    return s + "...";
}
fit.local = 1;
function two(n) { return (n < 10 ? "0" : "") + n; }
two.local = 1;
function dur(sec) {
    sec = Math.max(0, Math.round(sec));
    var h = Math.floor(sec / 3600), m = Math.floor((sec % 3600) / 60);
    return h > 0 ? h + "h " + two(m) + "m" : m + "m";
}
dur.local = 1;

function paint() {
    var g = mgraphics, sz = g.size;
    col(BG);
    g.rectangle(0, 0, sz[0], sz[1]);
    g.fill();
    if (ROLE === "log") paintLog(sz[0], sz[1]);
    else if (ROLE === "snaps") paintSnaps(sz[0], sz[1]);
    else paintTimer(sz[0], sz[1]);
}

// ------------------------------------------------------------------ timer
function paintTimer(w, h) {
    var g = mgraphics, d = D || { remain: 1200, len: 1200, run: 0, flash: 0, session: 0, total: 0, blocks: 0 };
    var cx = w / 2, cy = 40, r = 31, a0 = -Math.PI / 2;
    var done = d.len > 0 ? 1 - d.remain / d.len : 0;
    if (d.flash) {
        var ph = (new Date().getTime() % 1000) / 1000;
        col(ORANGE, 0.25 + 0.2 * Math.sin(ph * Math.PI * 2));
        g.rectangle(0, 0, w, h);
        g.fill();
    }
    g.set_line_width(5);
    col(FAINT);
    g.arc(cx, cy, r, 0, Math.PI * 2);
    g.stroke();
    if (done > 0.001) {
        col(d.flash || d.remain <= 0 ? ORANGE : (d.run ? BLUE : DIM));
        g.arc(cx, cy, r, a0, a0 + Math.PI * 2 * Math.min(1, done));
        g.stroke();
    }
    var sec = Math.ceil(d.remain), t = Math.floor(sec / 60) + ":" + two(sec % 60);
    txt(t, cx - tw(t, 17, true) / 2, cy + 5, 17, d.run ? TXT : DIM, true);
    var sub = d.remain <= 0 ? "DONE" : (d.run ? "FOCUS" : (done > 0.001 ? "PAUSED" : "READY"));
    txt(sub, cx - tw(sub, 8, true) / 2, cy + 17, 8, d.remain <= 0 ? ORANGE : DIM, true);
    if (d.flash) {
        var m1 = "Block done!", m2 = "Click here to stop";
        txt(m1, cx - tw(m1, 10, true) / 2, h - 18, 10, ORANGE, true);
        txt(m2, cx - tw(m2, 9) / 2, h - 5, 9, TXT);
        return;
    }
    var l1 = "This session  " + dur(d.session), l2 = "This Set  " + dur(d.total) + ", " + d.blocks + (d.blocks === 1 ? " block" : " blocks");
    txt(l1, cx - tw(l1, 9) / 2, h - 18, 9, DIM);
    txt(l2, cx - tw(l2, 9) / 2, h - 5, 9, DIM);
}
paintTimer.local = 1;

// ------------------------------------------------------------------ log
var ROWH = 13, HEAD = 13;
function paintLog(w, h) {
    var rows = (D && D.rows) || [], vis = Math.floor((h - HEAD) / ROWH), i, y, r;
    var maxs = Math.max(0, rows.length - vis);
    scroll = Math.max(0, Math.min(maxs, scroll));
    txt("LOG", 4, 10, 8, DIM, true);
    var info = rows.length ? (rows.length + (rows.length === 1 ? " entry" : " entries") + (maxs ? ", drag to scroll" : "")) : "";
    txt(info, w - 4 - tw(info, 8), 10, 8, FAINT);
    if (!rows.length) {
        txt("Your notes, focus blocks and snapshots", 4, HEAD + 14, 9, FAINT);
        txt("are written here, with the date.", 4, HEAD + 27, 9, FAINT);
        return;
    }
    for (i = 0; i < vis && i + scroll < rows.length; i++) {
        r = rows[i + scroll];
        y = HEAD + i * ROWH;
        if ((i + scroll) % 2 === 0) { col(CELL); g_rect(0, y + 1, w, ROWH); }
        txt(fit(r[0], 76, 8), 4, y + 10, 8, DIM);
        col(KINDCOL[r[1]] || TXT);
        mgraphics.rectangle(82, y + 4, 3, 5);
        mgraphics.fill();
        txt(fit(r[2], w - 94, 9, r[1] === "note"), 90, y + 10, 9, r[1] === "note" ? TXT : (KINDCOL[r[1]] || TXT), r[1] === "note");
    }
    if (maxs) {   // scroll bar
        var bh = Math.max(8, (h - HEAD) * vis / rows.length), by = HEAD + (h - HEAD - bh) * scroll / maxs;
        col(FAINT);
        g_rect(w - 3, by, 2, bh);
    }
}
paintLog.local = 1;
function g_rect(x, y, w, h) { mgraphics.rectangle(x, y, w, h); mgraphics.fill(); }
g_rect.local = 1;

// ------------------------------------------------------------------ snapshots
var COLS = 4, ROWS = 2, GAP = 3;
function cellRect(i, w, h) {
    var cw = (w - GAP * (COLS - 1)) / COLS, ch = (h - GAP * (ROWS - 1)) / ROWS;
    return [(i % COLS) * (cw + GAP), Math.floor(i / COLS) * (ch + GAP), cw, ch];
}
cellRect.local = 1;
function paintSnaps(w, h) {
    var g = mgraphics, cells = (D && D.cells) || [], sel = D ? D.sel : 0, i, r, c;
    for (i = 0; i < COLS * ROWS; i++) {
        r = cellRect(i, w, h);
        c = cells[i];
        col(c ? CELLON : CELL);
        g.rectangle(r[0], r[1], r[2], r[3]);
        g.fill();
        if (c) { col(BLUE); g.rectangle(r[0], r[1], r[2], 2); g.fill(); }
        txt(String(i + 1), r[0] + 4, r[1] + 12, 9, c ? BLUE : FAINT, true);
        if (c) {
            txt(fit(c[0], r[2] - 20, 9, true), r[0] + 15, r[1] + 12, 9, TXT, true);
            var tags = c[3] || "", tagw = tags ? tw(tags, 7, true) + 4 : 0;
            txt(fit(c[1], r[2] - 7 - tagw, 8), r[0] + 4, r[1] + 24, 8, DIM);
            if (tags) txt(tags, r[0] + r[2] - 3 - tagw + 4, r[1] + 24, 7, BLUE, true);
        } else {
            txt("empty", r[0] + 15, r[1] + 12, 8, FAINT);
        }
        if (i === sel) {
            col(ORANGE);
            g.set_line_width(1.5);
            g.rectangle(r[0] + 0.75, r[1] + 0.75, r[2] - 1.5, r[3] - 1.5);
            g.stroke();
        }
    }
}
paintSnaps.local = 1;

// ------------------------------------------------------------------ mouse
function onclick(x, y) {
    var sz = mgraphics.size;
    if (ROLE === "snaps") {
        for (var i = 0; i < COLS * ROWS; i++) {
            var r = cellRect(i, sz[0], sz[1]);
            if (x >= r[0] && x < r[0] + r[2] && y >= r[1] && y < r[1] + r[3]) { outlet(0, "select", i); return; }
        }
    } else if (ROLE === "log") {
        dragY = y; dragScroll = scroll;
    } else if (ROLE === "timer") {
        outlet(0, "ack");
    }
}
function ondrag(x, y, but) {
    if (ROLE !== "log" || !but) { dragY = -1; return; }
    if (dragY < 0) { dragY = y; dragScroll = scroll; }
    scroll = Math.round(dragScroll + (dragY - y) / ROWH);
    mgraphics.redraw();
}
