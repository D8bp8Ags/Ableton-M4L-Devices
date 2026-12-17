// LOGBOEK - core logic (plain js object, no drawing).
// Keeps everything the device remembers in one state object, stores it in the Live Set through a hidden
// pattr parameter, runs the focus-block timer and takes / recalls mixer snapshots through the Live API.
// The three display panels (lb_view.js) only draw what this script sends them.
autowatch = 0;
inlets = 3;    // 0 = messages from the device, 1 = note text field, 2 = snapshot name field
outlets = 10;
setinletassist(0, "ready, tick, blocklen, start, reset, select, storesnap, recall, goback, txtfile, txtpath, stored state");
setinletassist(1, "note text field");
setinletassist(2, "snapshot name field");
setoutletassist(0, "timer view");
setoutletassist(1, "log view");
setoutletassist(2, "snapshot view");
setoutletassist(3, "stored state (pattr)");
setoutletassist(4, "note text field");
setoutletassist(5, "note header");
setoutletassist(6, "snapshot name field");
setoutletassist(7, "status line");
setoutletassist(8, "start button");
setoutletassist(9, "save dialog (text file location)");

var NSLOT = 8, MAXLOG = 80;
var BLOCKS = [10, 15, 20, 25, 30, 45, 60];   // minutes, same order as the Block menu
var ORANGE = [0.953, 0.694, 0.4, 1.0], DIM = [0.557, 0.557, 0.557, 1.0];

// everything that is saved in the Set
var S = emptyState();
function emptyState() {
    var s = { v: 1, note: "", noteT: 0, log: [], focus: 0, blocks: 0, snaps: [], txt: "" }, i;
    for (i = 0; i < NSLOT; i++) s.snaps.push(null);
    return s;
}
emptyState.local = 1;

// this session only
var ready = 0, restored = 0, lastOut = "";
var sel = 0, nameField = "";
var blockMin = 20, remain = 20 * 60, running = 0, lastTick = 0, sessionFocus = 0, flashUntil = 0;
var back = null;   // the mixer as it was just before the last recall (for BACK)

// ------------------------------------------------------------------ storing
// The state is stored as one plain symbol: letters, digits and . - : [ ] as they are, everything else as _xxxx (hex).
function enc(s) {
    var out = "", i, c, h;
    for (i = 0; i < s.length; i++) {
        c = s.charCodeAt(i);
        if ((c >= 48 && c <= 58) || (c >= 65 && c <= 91) || c === 93 || (c >= 97 && c <= 122) || c === 45 || c === 46)
            out += s.charAt(i);
        else { h = c.toString(16); while (h.length < 4) h = "0" + h; out += "_" + h; }
    }
    return out;
}
enc.local = 1;
function dec(s) {
    var out = "", i = 0;
    while (i < s.length) {
        if (s.charAt(i) === "_") { out += String.fromCharCode(parseInt(s.substr(i + 1, 4), 16)); i += 5; }
        else { out += s.charAt(i); i++; }
    }
    return out;
}
dec.local = 1;

function store() {
    S.focus = Math.round(S.focus);
    var s = "lb1" + enc(JSON.stringify(S));
    lastOut = s;
    outlet(3, s);
    writeText();
}
store.local = 1;

function restore(sym) {
    if (sym === lastOut) return;          // our own value coming back from the pattr
    var st;
    try { st = JSON.parse(dec(sym.substr(3))); } catch (e) { return; }
    if (!st || typeof st !== "object") return;
    S = emptyState();
    if (typeof st.note === "string") S.note = st.note;
    if (st.noteT) S.noteT = Number(st.noteT);
    if (st.log && st.log.length) S.log = st.log.slice(-MAXLOG);
    S.focus = Number(st.focus) || 0;
    S.blocks = Number(st.blocks) || 0;
    if (st.snaps) for (var i = 0; i < NSLOT; i++) S.snaps[i] = st.snaps[i] || null;
    if (typeof st.txt === "string") S.txt = st.txt;
    lastOut = sym;
    restored = 1;
    showAll();
}
restore.local = 1;

// ------------------------------------------------------------------ text helpers
var MON = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
function two(n) { return (n < 10 ? "0" : "") + n; }
two.local = 1;
function when(t) {
    if (!t) return "";
    var d = new Date(t), now = new Date(), hm = two(d.getHours()) + ":" + two(d.getMinutes());
    var day0 = new Date(now.getFullYear(), now.getMonth(), now.getDate()).getTime();
    if (t >= day0) return "today " + hm;
    if (t >= day0 - 86400000) return "yesterday " + hm;
    var s = d.getDate() + " " + MON[d.getMonth()];
    if (d.getFullYear() !== now.getFullYear()) s += " " + d.getFullYear();
    return s + " " + hm;
}
when.local = 1;
function dur(sec) {
    sec = Math.max(0, Math.round(sec));
    var h = Math.floor(sec / 3600), m = Math.floor((sec % 3600) / 60);
    return h > 0 ? h + "h " + two(m) + "m" : m + "m";
}
dur.local = 1;
function clean(s) { return String(s).replace(/\s+/g, " ").replace(/^ | $/g, ""); }
clean.local = 1;

function addLog(kind, text) {
    S.log.push({ t: Date.now(), k: kind, s: text });
    if (S.log.length > MAXLOG) S.log.splice(0, S.log.length - MAXLOG);
}
addLog.local = 1;

function status(text) { outlet(7, "set", text); }
status.local = 1;

// ------------------------------------------------------------------ views
function send(o, obj) { outlet(o, "json", enc(JSON.stringify(obj))); }
send.local = 1;

function showTimer() {
    var flash = flashUntil > Date.now() ? 1 : 0;
    send(0, { remain: Math.max(0, remain), len: blockMin * 60, run: running, flash: flash,
              session: sessionFocus, total: S.focus, blocks: S.blocks });
}
showTimer.local = 1;
function showLog() {
    var rows = [], i, e;
    for (i = S.log.length - 1; i >= 0; i--) { e = S.log[i]; rows.push([when(e.t), e.k, e.s]); }
    send(1, { rows: rows });
}
showLog.local = 1;
function showSnaps() {
    var cells = [], i, s;
    for (i = 0; i < NSLOT; i++) {
        s = S.snaps[i];
        cells.push(s ? [s.name, when(s.t), s.tr.length] : null);
    }
    send(2, { cells: cells, sel: sel, back: back ? 1 : 0 });
}
showSnaps.local = 1;
function showNote() {
    outlet(4, "set", S.note);
    if (S.note && restored && !noteEdited) {
        outlet(5, "textcolor", ORANGE);
        outlet(5, "set", "FROM LAST TIME  " + when(S.noteT));
    } else {
        outlet(5, "textcolor", DIM);
        outlet(5, "set", S.noteT ? "NEXT TIME  saved " + when(S.noteT) : "NEXT TIME");
    }
}
showNote.local = 1;
function showName() {
    var s = S.snaps[sel];
    nameField = s ? s.name : "";
    outlet(6, "set", nameField);
}
showName.local = 1;
function showAll() {
    showNote(); showLog(); showSnaps(); showName(); showTimer();
}
showAll.local = 1;
var noteEdited = 0;

// ------------------------------------------------------------------ messages
function ready_in() {
    ready = 1;
    lastTick = Date.now();
    showAll();
    if (!S.note && !S.snaps.join("").length) status("Type what you want to do next time, then press Enter.");
    else status("");
}

function text() {
    var a = arrayfromargs(arguments).join(" ");
    if (inlet === 1) noteIn(a);
    else if (inlet === 2) nameIn(a);
}
function anything() {
    var a = arrayfromargs(messagename, arguments).join(" ");
    if (inlet === 1) { noteIn(a); return; }
    if (inlet === 2) { nameIn(a); return; }
    if (messagename.substr(0, 3) === "lb1") restore(messagename);
}

function noteIn(t) {
    t = clean(t);
    if (t === S.note) { showNote(); return; }
    S.note = t;
    S.noteT = Date.now();
    noteEdited = 1;
    if (t) addLog("note", t);
    store();
    showNote(); showLog();
    status(t ? "Note saved. It will be here when you open this Set again." : "Note cleared.");
}
noteIn.local = 1;

function nameIn(t) {
    t = clean(t).substr(0, 24);
    nameField = t;
    var s = S.snaps[sel];
    if (s && t && t !== s.name) {
        s.name = t;
        store();
        showSnaps();
        status("Snapshot " + (sel + 1) + " renamed to " + t + ".");
    }
}
nameIn.local = 1;

// ------------------------------------------------------------------ focus block timer
function blocklen(i) {
    var m = BLOCKS[Math.max(0, Math.min(BLOCKS.length - 1, Math.round(i)))];
    var full = remain >= blockMin * 60 - 0.5;
    blockMin = m;
    if (!running && full) remain = m * 60;
    if (remain > m * 60) remain = m * 60;
    showTimer();
}

function start(v) {
    if (v && remain <= 0) remain = blockMin * 60;
    running = v ? 1 : 0;
    lastTick = Date.now();
    if (!running) store();           // pausing saves the focus time
    showTimer();
}

function reset() {
    if (running) store();
    running = 0;
    remain = blockMin * 60;
    flashUntil = 0;
    outlet(8, "set", 0);
    showTimer();
}

function tick() {
    var now = Date.now(), dt = (now - lastTick) / 1000;
    lastTick = now;
    if (dt < 0 || dt > 5) dt = 0;     // the computer slept or the clock jumped: don't count it
    if (running) {
        remain -= dt;
        S.focus += dt;
        sessionFocus += dt;
        if (remain <= 0) {
            remain = 0;
            running = 0;
            S.blocks++;
            flashUntil = now + 10000;
            addLog("block", "Focus block done (" + blockMin + " min)");
            store();
            outlet(8, "set", 0);
            showLog();
            status("Block done. Take a break, and write your next step in the note.");
        }
        showTimer();
    } else if (flashUntil) {
        if (now > flashUntil) flashUntil = 0;
        showTimer();
    }
}

// ------------------------------------------------------------------ mixer snapshots (Live API)
var api = null;
function at(path) {
    if (!api) api = new LiveAPI(path);
    else api.path = path;
    return api;
}
at.local = 1;
function getNum(path, prop) {
    var a = at(path);
    if (!a.id || Number(a.id) === 0) return null;
    var r = a.get(prop);
    return (r && r.length) ? Math.round(Number(r[0]) * 10000) / 10000 : null;
}
getNum.local = 1;
function setNum(path, prop, v) {
    if (v === null || v === undefined) return;
    var a = at(path);
    if (!a.id || Number(a.id) === 0) return;
    a.set(prop, v);
}
setNum.local = 1;
function nameOf(path) {
    var a = at(path);
    var r = a.get("name");
    return clean(r && r.length ? r.join(" ") : "");
}
nameOf.local = 1;

// one track as [name, volume, pan, mute (or null), [sends]]
function readTrack(base, hasMute) {
    var md = base + " mixer_device", sends = [], k, ns;
    ns = at(md).getcount("sends");
    for (k = 0; k < ns; k++) sends.push(getNum(md + " sends " + k, "value"));
    return [nameOf(base), getNum(md + " volume", "value"), getNum(md + " panning", "value"),
            hasMute ? getNum(base, "mute") : null, sends];
}
readTrack.local = 1;
function writeTrack(base, t, hasMute) {
    var md = base + " mixer_device", k, ns;
    setNum(md + " volume", "value", t[1]);
    setNum(md + " panning", "value", t[2]);
    ns = at(md).getcount("sends");
    for (k = 0; k < ns && k < t[4].length; k++) setNum(md + " sends " + k, "value", t[4][k]);
    if (hasMute && t[3] !== null && t[3] !== undefined && getNum(base, "mute") !== t[3]) setNum(base, "mute", t[3]);
}
writeTrack.local = 1;

function readMixer() {
    var snap = { t: Date.now(), tr: [], rt: [], ms: null }, i, n;
    n = at("live_set").getcount("tracks");
    for (i = 0; i < n; i++) snap.tr.push(readTrack("live_set tracks " + i, 1));
    n = at("live_set").getcount("return_tracks");
    for (i = 0; i < n; i++) snap.rt.push(readTrack("live_set return_tracks " + i, 1));
    snap.ms = readTrack("live_set master_track", 0);
    return snap;
}
readMixer.local = 1;

// put saved tracks back on the tracks with the same name (in order, so two tracks called "Audio" both work)
function applyList(list, kind) {
    var n = at("live_set").getcount(kind), names = [], used = [], i, j, missing = 0, done = 0;
    for (i = 0; i < n; i++) { names.push(nameOf("live_set " + kind + " " + i)); used.push(0); }
    for (j = 0; j < list.length; j++) {
        var hit = -1;
        for (i = 0; i < n; i++) if (!used[i] && names[i] === list[j][0]) { hit = i; break; }
        if (hit < 0) { missing++; continue; }
        used[hit] = 1;
        writeTrack("live_set " + kind + " " + hit, list[j], 1);
        done++;
    }
    return [done, missing];
}
applyList.local = 1;
function applyMixer(snap) {
    var a = applyList(snap.tr, "tracks"), b = applyList(snap.rt, "return_tracks");
    if (snap.ms) writeTrack("live_set master_track", snap.ms, 0);
    return [a[0] + b[0], a[1] + b[1]];
}
applyMixer.local = 1;

function select(i) {
    sel = Math.max(0, Math.min(NSLOT - 1, Math.round(i)));
    showSnaps(); showName();
}

function storesnap() {
    if (!ready) return;
    var snap = readMixer(), old = S.snaps[sel];
    snap.name = nameField || (old ? old.name : "") || ("Mix " + (sel + 1));
    S.snaps[sel] = snap;
    addLog("snap", "Snapshot " + (sel + 1) + " stored: " + snap.name);
    store();
    showSnaps(); showName(); showLog();
    status("Stored " + (snap.tr.length + snap.rt.length) + " tracks in snapshot " + (sel + 1) + ".");
}

function recall() {
    if (!ready) return;
    var snap = S.snaps[sel];
    if (!snap) { status("Snapshot " + (sel + 1) + " is empty. Press STORE first."); return; }
    back = readMixer();
    var r = applyMixer(snap);
    addLog("recall", "Snapshot " + (sel + 1) + " recalled: " + snap.name);
    store();
    showSnaps(); showLog();
    status("Recalled " + snap.name + " on " + r[0] + " tracks" +
           (r[1] ? ", " + r[1] + " not found (renamed or deleted)." : ". BACK undoes it."));
}

function goback() {
    if (!ready) return;
    if (!back) { status("Nothing to go back to yet."); return; }
    var b = back;
    back = null;
    applyMixer(b);
    showSnaps();
    status("Mixer is back to how it was before the recall.");
}

// ------------------------------------------------------------------ text file (a readable copy of the log book)
// TXT FILE asks once where to save it (for example in the project folder, next to the Set).
// After that the file is rewritten every time the log book changes. The location is saved in the Set.
function txtfile() {
    var nm = "LOGBOEK.txt";
    if (S.txt) nm = S.txt.replace(/^.*[\/:]/, "");
    outlet(9, "name", nm);
    outlet(9, "bang");
}

function txtpath(p) {
    p = arrayfromargs(arguments).join(" ");
    if (!p) return;
    if (!/\.txt$/i.test(p)) p += ".txt";
    S.txt = p;
    store();
    if (fileOk) status("Text file: " + p.replace(/^.*[\/:]/, "") + ". It is updated after every change.");
}

var fileOk = 0;
function stamp(t) {
    if (!t) return "";
    var d = new Date(t);
    return d.getFullYear() + "-" + two(d.getMonth() + 1) + "-" + two(d.getDate()) + " " + two(d.getHours()) + ":" + two(d.getMinutes());
}
stamp.local = 1;
function textLines() {
    var L = [], i, s, e;
    L.push("LOGBOEK");
    L.push("Updated " + stamp(Date.now()));
    L.push("");
    L.push("NEXT TIME" + (S.noteT ? "  (saved " + stamp(S.noteT) + ")" : ""));
    L.push(S.note || "-");
    L.push("");
    L.push("FOCUS");
    L.push("Total focus time " + dur(S.focus) + ", " + S.blocks + (S.blocks === 1 ? " block" : " blocks") + " finished");
    L.push("");
    L.push("MIXER SNAPSHOTS");
    for (i = 0; i < NSLOT; i++) {
        s = S.snaps[i];
        L.push((i + 1) + "  " + (s ? s.name + "  (" + stamp(s.t) + ", " + (s.tr.length + s.rt.length) + " tracks)" : "-"));
    }
    L.push("");
    L.push("LOG (newest first)");
    for (i = S.log.length - 1; i >= 0; i--) { e = S.log[i]; L.push(stamp(e.t) + "  " + e.s); }
    return L;
}
textLines.local = 1;
function writeText() {
    fileOk = 0;
    if (!S.txt) return;
    var f, L, i;
    try {
        f = new File(S.txt, "write", "TEXT");
        if (!f.isopen) { status("Could not write the text file. Press TXT FILE to choose another place."); return; }
        f.eof = 0;
        L = textLines();
        for (i = 0; i < L.length; i++) f.writeline(L[i]);
        f.close();
        fileOk = 1;
    } catch (e) {
        status("Could not write the text file. Press TXT FILE to choose another place.");
    }
}
writeText.local = 1;
