// LOGBOEK - display panels (jsui). One script, three instances; the argument says which panel:
//   timer  focus-block ring, time left, focus time of this session and of this Set (click = stop the flashing)
//   log    the log book: notes, finished blocks and snapshots, newest on top (drag up / down to scroll)
//   snaps  the 8 mixer snapshot slots (click a slot to select it)
//   tasks  the to-do list (click the box = done / not done, click x = remove, drag up / down to scroll)
// Drawing only: everything it shows comes from lb_core.js as "json <encoded text>".
autowatch = 0;
inlets = 1;
outlets = 1;
setinletassist(0, "json <data from lb_core.js>");
setoutletassist(0, "select <slot> (snapshots), ack (timer), toggletask / deltask <n> (to-do)");

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var ROLE = (jsarguments.length > 1) ? String(jsarguments[1]) : "timer";
var D = null;          // last data from lb_core.js
var scroll = 0, dragY = -1, dragScroll = 0;

// colours: only Live's own colours, the same set NACHTBUS uses (display greys, text, Live orange, Live cyan)
var BG = [0.094, 0.094, 0.094], CELL = [0.125, 0.125, 0.125], CELLON = [0.212, 0.212, 0.212];
var TXT = [0.88, 0.88, 0.88], DIM = [0.557, 0.557, 0.557];
var ORANGE = [0.953, 0.694, 0.4], BLUE = [0.345, 0.753, 0.816];
var GREEN = [0.388, 0.843, 0.365], LIGHTBLUE = [0.725, 0.863, 0.914];
var KINDCOL = { note: TXT, block: ORANGE, rest: ORANGE, snap: BLUE, recall: BLUE, task: GREEN, mark: LIGHTBLUE,
                idea: LIGHTBLUE, open: DIM, summary: DIM, status: ORANGE };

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
    else if (ROLE === "tasks") paintTasks(sz[0], sz[1]);
    else if (ROLE === "snaps") paintSnaps(sz[0], sz[1]);
    else paintTimer(sz[0], sz[1]);
}

// ------------------------------------------------------------------ timer
function paintTimer(w, h) {
    var g = mgraphics, d = D || { remain: 1200, len: 1200, run: 0, flash: 0, session: 0, total: 0, blocks: 0 };
    var cx = w / 2, cy = 32, r = 26, a0 = -Math.PI / 2;
    var done = d.len > 0 ? 1 - d.remain / d.len : 0;
    if (d.flash) {
        var ph = (new Date().getTime() % 1000) / 1000;
        col(ORANGE, 0.25 + 0.2 * Math.sin(ph * Math.PI * 2));
        g.rectangle(0, 0, w, h);
        g.fill();
    }
    g.set_line_width(5);
    col(CELLON);
    g.arc(cx, cy, r, 0, Math.PI * 2);
    g.stroke();
    if (done > 0.001) {
        col(d.flash || d.remain <= 0 ? ORANGE : (d.run ? BLUE : DIM));
        g.arc(cx, cy, r, a0, a0 + Math.PI * 2 * Math.min(1, done));
        g.stroke();
    }
    var sec = Math.ceil(d.remain), t = Math.floor(sec / 60) + ":" + two(sec % 60);
    txt(t, cx - tw(t, 15, true) / 2, cy + 4, 15, d.run ? TXT : DIM, true);
    var sub = d.remain <= 0 ? "DONE" : (d.run ? "FOCUS" : (done > 0.001 ? "PAUSED" : "READY"));
    txt(sub, cx - tw(sub, 7, true) / 2, cy + 14, 7, d.remain <= 0 ? ORANGE : DIM, true);
    if (d.flash) {
        var m1 = d.rest ? "Time for a real break" : "Block done!", m2 = "Click here to stop";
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
    txt(info, w - 4 - tw(info, 8), 10, 8, DIM);
    if (!rows.length) {
        txt("Your notes, focus blocks and snapshots", 4, HEAD + 14, 9, DIM);
        txt("are written here, with the date.", 4, HEAD + 27, 9, DIM);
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
        col(DIM);
        g_rect(w - 3, by, 2, bh);
    }
}
paintLog.local = 1;
function g_rect(x, y, w, h) { mgraphics.rectangle(x, y, w, h); mgraphics.fill(); }
g_rect.local = 1;

// ------------------------------------------------------------------ to-do list
var TROW = 13, tscroll = 0;
function paintTasks(w, h) {
    var g = mgraphics, rows = (D && D.rows) || [], vis = Math.floor(h / TROW), i, y, r, open = 0;
    var maxs = Math.max(0, rows.length - vis);
    tscroll = Math.max(0, Math.min(maxs, tscroll));
    for (i = 0; i < rows.length; i++) if (!rows[i][1]) open++;
    if (!rows.length) {
        txt("Type a task below and press Enter,", 4, 14, 9, DIM);
        txt("for example: finish the break.", 4, 27, 9, DIM);
        return;
    }
    for (i = 0; i < vis && i + tscroll < rows.length; i++) {
        r = rows[i + tscroll];
        y = i * TROW;
        if ((i + tscroll) % 2 === 0) { col(CELL); g_rect(0, y, w, TROW); }
        col(r[1] ? GREEN : DIM);
        g.set_line_width(1);
        g.rectangle(4.5, y + 2.5, 8, 8);
        if (r[1]) g.fill(); else g.stroke();
        var t = fit(r[0], w - 34, 9, !r[1]);
        txt(t, 17, y + 10, 9, r[1] ? DIM : TXT, !r[1]);
        if (r[1]) { col(DIM); g_rect(17, y + 6, tw(t, 9, false), 1); }
        txt("x", w - 10, y + 10, 9, DIM, true);
    }
    if (maxs) {
        var bh = Math.max(8, h * vis / rows.length), by = (h - bh) * tscroll / maxs;
        col(DIM);
        g_rect(w - 2, by, 2, bh);
    }
}
paintTasks.local = 1;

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
        txt(String(i + 1), r[0] + 4, r[1] + 12, 9, c ? BLUE : DIM, true);
        if (c) {
            var abw = (D && D.ab && D.ab.length > 1 && (D.ab[0] === i || D.ab[1] === i)) ? tw(D.ab[0] === i ? "NOW" : "A/B", 7, true) + 4 : 0;
            txt(fit(c[0], r[2] - 20 - abw, 9, true), r[0] + 15, r[1] + 12, 9, TXT, true);
            var tags = c[3] || "", tagw = tags ? tw(tags, 7, true) + 4 : 0;
            txt(fit(c[1], r[2] - 7 - tagw, 8), r[0] + 4, r[1] + 24, 8, DIM);
            if (tags) txt(tags, r[0] + r[2] - 3 - tagw + 4, r[1] + 24, 7, BLUE, true);
        } else {
            txt("empty", r[0] + 15, r[1] + 12, 8, DIM);
        }
        if (D && D.ab && D.ab.length > 1 && (D.ab[0] === i || D.ab[1] === i)) {
            var ab = D.ab[0] === i ? "NOW" : "A/B";
            txt(ab, r[0] + r[2] - 3 - tw(ab, 7, true), r[1] + 12, 7, ORANGE, true);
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
    } else if (ROLE === "tasks") {
        var rows = (D && D.rows) || [], k = Math.floor(y / TROW) + tscroll;
        dragY = y; dragScroll = tscroll; moved = 0;
        if (k < 0 || k >= rows.length) return;
        if (x < 16) outlet(0, "toggletask", k);
        else if (x > sz[0] - 14) outlet(0, "deltask", k);
    }
}
var moved = 0;
function ondrag(x, y, but) {
    if ((ROLE !== "log" && ROLE !== "tasks") || !but) { dragY = -1; return; }
    if (dragY < 0) { dragY = y; dragScroll = ROLE === "log" ? scroll : tscroll; }
    var rh = ROLE === "log" ? ROWH : TROW, v = Math.round(dragScroll + (dragY - y) / rh);
    if (ROLE === "log") scroll = v; else tscroll = v;
    mgraphics.redraw();
}
