// OVERSTAP display: what TENSION is doing now, the last seconds of it, the RIDE countdown,
// how much of each effect is in, and the LINK status.
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var BG = [0.094, 0.094, 0.094], FRAME = [0.27, 0.27, 0.27], TXT = [0.88, 0.88, 0.88], DIM = [0.557, 0.557, 0.557];
var ORANGE = [0.953, 0.694, 0.4], CYAN = [0.345, 0.753, 0.816];
var NAMES = ["FILTER", "NOISE", "ECHO", "RISER", "SPACE", "CHOP", "WIDE"];
var LENS = ["1 BAR", "2 BARS", "4 BARS", "8 BARS", "16 BARS", "HOLD"];
var HN = 150;
var hist = [], tailh = [];
var V = { t: 0, left: 0, st: 8, tail: 0, pos: 0, tot: 4, flash: 0, amt: [70, 40, 50, 0, 40, 0, 30], ftype: 0, etime: 2, curve: 0, dir: 0, end: 0, next: 0,
          len: 2, tails: 1, link: 0, bus: 0, slot: -1, heard: 0 };
var used = 0;

function show(t, left, st, tail, pos, tot, flash, a0, a1, a2, a3, a4, a5, ftype, etime, len, tails, link, bus, slot, heard, ris, curve, dir, end, next, auto) {
    V.t = t; V.left = left; V.st = st; V.tail = tail; V.pos = pos; V.tot = tot; V.flash = flash;
    V.amt = [a0, a1, a2, ris || 0, a3, a4, a5]; V.curve = curve || 0; V.dir = dir || 0; V.end = end || 0; V.next = next || 0; V.auto = auto || 0; V.ftype = ftype; V.etime = etime; V.len = len; V.tails = tails;
    V.link = link; V.bus = bus; V.slot = slot; V.heard = heard;
    if (t > 0.001 || (st & 1)) used = 1;
    hist.push(t); tailh.push(tail);
    if (hist.length > HN) { hist.shift(); tailh.shift(); }
    mgraphics.redraw();
}

function col(c, a) { mgraphics.set_source_rgba(c[0], c[1], c[2], a === undefined ? 1 : a); }
function txt(s, x, y, size, c, bold, align) {
    mgraphics.select_font_face(bold ? "Arial Bold" : "Arial");
    mgraphics.set_font_size(size);
    col(c);
    var w = mgraphics.text_measure(s)[0];
    mgraphics.move_to(align == 1 ? x - w : (align == 2 ? x - w / 2 : x), y);
    mgraphics.show_text(s);
}
function fmtLeft(left) {
    var b = Math.max(1, Math.ceil(left * 4 - 0.001));
    var bars = Math.floor(b / 4), beats = b % 4, s = "";
    if (bars > 0) s = bars + (bars == 1 ? " BAR" : " BARS");
    if (beats > 0) s += (s ? " " : "") + beats + (beats == 1 ? " BEAT" : " BEATS");
    return s;
}
function autoLen() {
    var p = [0, 8, 16, 32][V.auto], l = V.len == 5 ? 4 : [1, 2, 4, 8, 16][V.len];
    l = Math.min(l, p / 2);
    return l + (l == 1 ? " BAR" : " BARS");
}
function shape(k, t) {
    if (k == 1) return t * t;
    if (k == 3 || k == 4) return Math.pow(t, 1.5);
    if (k == 5) return Math.max(0, Math.min(1, (t - 0.5) * 4));
    return t;
}

function paint() {
    var w = box.rect[2] - box.rect[0], h = box.rect[3] - box.rect[1];
    var g = mgraphics, i;
    col(BG); g.rectangle_rounded(0, 0, w, h, 6, 6); g.fill();
    var riding = V.st & 1, hold = V.st & 2, armed = V.st & 4, stopped = V.st & 8, down = V.st & 16, gap = V.st & 32, tape = V.st & 64;

    // ---- top line: what is happening, and the tension in %
    var head = "READY", hc = DIM;
    if (V.flash) { head = "DROP!"; hc = ORANGE; }
    else if (gap) { head = "SILENCE..."; hc = ORANGE; }
    else if (tape) { head = "TAPE STOP..."; hc = ORANGE; }
    else if (riding && down && !stopped) { head = "DOWN, 0 IN " + fmtLeft(V.left); hc = CYAN; }
    else if (riding && stopped) { head = "RIDE WAITS FOR PLAY"; hc = ORANGE; }
    else if (riding && hold && V.left <= 0.0001) { head = "HOLD - PRESS DROP"; hc = ORANGE; }
    else if (riding && hold) { head = "RIDE, THEN HOLD"; hc = ORANGE; }
    else if (riding) { head = "DROP IN " + fmtLeft(V.left); hc = ORANGE; }
    else if (armed) { head = "DROP AT NEXT BAR"; hc = ORANGE; }
    else if (V.t > 0.005) { head = "TENSION"; hc = TXT; }
    else if (V.auto && !stopped && V.tail <= 0.05) { head = "AUTO RIDE"; hc = DIM; }
    else if (V.tail > 0.05) { head = "TAIL"; hc = CYAN; }
    txt(head, 6, 14, 10, hc, true);
    txt(Math.round(V.t * 100) + "%", w - 6, 15, 13, V.t > 0.005 ? ORANGE : DIM, true, 1);

    // ---- graph: the last seconds of TENSION (orange) and the tail (cyan)
    var gx = 4, gy = 20, gw = w - 8, gh = 62;
    col(FRAME); g.set_line_width(1); g.rectangle(gx + 0.5, gy + 0.5, gw - 1, gh - 1); g.stroke();
    for (i = 1; i < 4; i++) { col(FRAME, 0.5); g.move_to(gx + 1, gy + gh * i / 4 + 0.5); g.line_to(gx + gw - 1, gy + gh * i / 4 + 0.5); g.stroke(); }
    var n = hist.length, step = (gw - 2) / (HN - 1);
    if (n > 1) {
        var x0 = gx + gw - 1 - (n - 1) * step;
        col(CYAN, 0.25);
        g.move_to(x0, gy + gh - 1);
        for (i = 0; i < n; i++) g.line_to(x0 + i * step, gy + gh - 1 - tailh[i] * (gh - 3));
        g.line_to(x0 + (n - 1) * step, gy + gh - 1); g.close_path(); g.fill();
        col(ORANGE, 0.3);
        g.move_to(x0, gy + gh - 1);
        for (i = 0; i < n; i++) g.line_to(x0 + i * step, gy + gh - 1 - hist[i] * (gh - 3));
        g.line_to(x0 + (n - 1) * step, gy + gh - 1); g.close_path(); g.fill();
        col(ORANGE); g.set_line_width(1.5);
        g.move_to(x0, gy + gh - 1 - hist[0] * (gh - 3));
        for (i = 1; i < n; i++) g.line_to(x0 + i * step, gy + gh - 1 - hist[i] * (gh - 3));
        g.stroke();
    }
    if (!used) {
        txt("1. Press Play in Live", gx + 8, gy + 18, 9, TXT, false);
        txt("2. Press RIDE, or turn TENSION", gx + 8, gy + 34, 9, TXT, false);
        txt("3. It drops on the bar line", gx + 8, gy + 50, 9, TXT, false);
    }

    // ---- ride bar: how far the RIDE is, one tick per bar
    var by = gy + gh + 4;
    col(FRAME); g.rectangle(gx, by, gw, 5); g.fill();
    if (riding) {
        var tot = Math.max(0.25, V.tot), done = hold ? Math.min(1, 1 - V.left / tot) : 1 - V.left / tot;
        col(ORANGE); g.rectangle(gx, by, gw * Math.max(0, Math.min(1, done)), 5); g.fill();
        col(BG);
        for (i = 1; i < tot - 0.01 && i < 32; i++) { g.rectangle(gx + gw * (1 - i / tot), by, 1, 5); g.fill(); }
    }
    var CURV = ["EVEN", "LATE", "EARLY"];
    txt((V.dir ? "DOWN " : "RIDE ") + (riding && !hold ? fmtLeft(V.tot) : (V.auto ? autoLen() : (V.dir && V.len == 5 ? "4 BARS" : LENS[V.len]))) + (V.auto ? "" : " - " + CURV[V.curve]), gx, by + 15, 8, DIM, false);
    txt((V.auto ? "AUTO EVERY " + [0, 8, 16, 32][V.auto] + " - " : "") + (V.tails ? "TAILS ON" : "TAILS OFF"), gx + gw, by + 15, 8, V.auto ? ORANGE : DIM, false, 1);

    // ---- effects: grey = how much TENSION can bring in, orange = in now
    var ey = by + 21, eh = 22, ew = (gw - 6 * 3) / 7;
    for (i = 0; i < 7; i++) {
        var ex = gx + i * (ew + 3), a = V.amt[i] / 100, now = a * shape(i, V.t);
        col(FRAME); g.rectangle(ex, ey, ew, eh); g.fill();
        col(DIM, 0.45); g.rectangle(ex, ey + eh * (1 - a), ew, eh * a); g.fill();
        col(ORANGE); g.rectangle(ex, ey + eh * (1 - now), ew, eh * now); g.fill();
        txt(NAMES[i], ex + ew / 2, ey + eh + 9, 6.5, a > 0 ? TXT : DIM, false, 2);
    }

    // ---- LINK
    var ly = h - 4, lt, lc = DIM;
    var bn = "BUS " + "ABCDEFGH".charAt(V.bus);
    if (!V.link) lt = "LINK OFF";
    else if (V.slot >= 0) { lt = "NACHTBUS " + bn + " - PATTERN " + "ABCDEFGH".charAt(V.slot) + (V.next > 0 ? ", NEXT " + "ABCDEFGH".charAt(V.next - 1) : ""); lc = CYAN; }
    else lt = bn + ": NO NACHTBUS HEARD YET";
    txt(lt, gx, ly, 8, lc, true);
}

function onresize() { mgraphics.redraw(); }
