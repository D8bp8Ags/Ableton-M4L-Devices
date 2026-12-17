// LOGBOEK - core logic (plain js object, no drawing).
// Keeps everything the device remembers in one state object, stores it in the Live Set through a hidden
// pattr parameter, runs the focus-block timer and takes / recalls mixer snapshots through the Live API.
// The three display panels (lb_view.js) only draw what this script sends them.
autowatch = 0;
inlets = 4;    // 0 = messages from the device, 1 = note text field, 2 = snapshot name field, 3 = to-do field
outlets = 13;
setinletassist(0, "ready, tick, idea, summary, trackstatus, ack, bell, restafter, want, toggletask, deltask, cleardone, abswap, cat, blocklen, start, reset, select, storesnap, recall, goback, txtfile, txtpath, stored state");
setinletassist(1, "note text field");
setinletassist(2, "snapshot name field");
setinletassist(3, "to-do / marker text field");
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
setoutletassist(10, "bell: 1 = one chime (try-out), 3 = three chimes (block done)");
setoutletassist(11, "to-do view");
setoutletassist(12, "to-do text field");

var NSLOT = 8, MAXLOG = 80, MAXTASK = 20;
var BLOCKS = [1, 10, 15, 20, 25, 30, 45, 60];   // minutes, same order as the Block menu
var ORANGE = [0.953, 0.694, 0.4, 1.0], DIM = [0.557, 0.557, 0.557, 1.0];

// everything that is saved in the Set
var S = emptyState();
// this session: counted for the session summary (and saved with every change, so the next time the Set opens
// LOGBOEK can write a summary of the session before)
var sess = newSession();
function newSession() { return { start: Date.now(), last: Date.now(), focus: 0, block: 0, task: 0, mark: 0, idea: 0, snap: 0 }; }
newSession.local = 1;
function emptyState() {
    var s = { v: 1, note: "", noteT: 0, log: [], focus: 0, blocks: 0, snaps: [], txt: "", tasks: [], status: 0, sess: null }, i;
    for (i = 0; i < NSLOT; i++) s.snaps.push(null);
    return s;
}
emptyState.local = 1;

// this session only
var ready = 0, restored = 0, lastOut = "";
var sel = 0, nameField = "";
var blockMin = 20, remain = 20 * 60, running = 0, lastTick = 0, sessionFocus = 0;
var alarm = 0;     // block done: the timer flashes until you click it, START or RESET
var restEvery = 0, streak = 0, lastEnd = 0, restNow = 0;   // break reminder after a number of blocks in a row
var back = null;   // the mixer as it was just before the last recall (for BACK)

// ------------------------------------------------------------------ storing
// The state is stored as one plain symbol: letters, digits and . - : [ ] as they are, comma as _x, quote as _y,
// everything else as _xxxx (hex).
function enc(s) {
    var out = "", i, c, h;
    for (i = 0; i < s.length; i++) {
        c = s.charCodeAt(i);
        if ((c >= 48 && c <= 58) || (c >= 65 && c <= 91) || c === 93 || (c >= 97 && c <= 122) || c === 45 || c === 46)
            out += s.charAt(i);
        else if (c === 44) out += "_x";
        else if (c === 34) out += "_y";
        else { h = c.toString(16); while (h.length < 4) h = "0" + h; out += "_" + h; }
    }
    return out;
}
enc.local = 1;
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

function store() {
    S.focus = Math.round(S.focus);
    sess.last = Date.now();
    sess.focus = Math.round(sess.focus);
    S.sess = sess;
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
    if (st.tasks && st.tasks.length) S.tasks = st.tasks.slice(0, MAXTASK);
    S.status = Number(st.status) || 0;
    if (st.sess && st.sess.start) S.sess = st.sess;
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
// short form for the snapshot cells: "21:05" today, otherwise "14 Dec"
function whenShort(t) {
    if (!t) return "";
    var d = new Date(t), now = new Date();
    if (d.toDateString() === now.toDateString()) return two(d.getHours()) + ":" + two(d.getMinutes());
    return d.getDate() + " " + MON[d.getMonth()];
}
whenShort.local = 1;
function dur(sec) {
    sec = Math.max(0, Math.round(sec));
    var h = Math.floor(sec / 3600), m = Math.floor((sec % 3600) / 60);
    return h > 0 ? h + "h " + two(m) + "m" : m + "m";
}
dur.local = 1;
function clean(s) { return String(s).replace(/\s+/g, " ").replace(/^ | $/g, ""); }
clean.local = 1;

function addLog(kind, text) {
    if (sess[kind] !== undefined) sess[kind]++;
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
    var flash = alarm;
    var rest = alarm && restNow ? 1 : 0;
    send(0, { remain: Math.max(0, remain), len: blockMin * 60, run: running, flash: flash,
              session: sessionFocus, total: S.focus, blocks: S.blocks, rest: rest });
}
showTimer.local = 1;
function showLog() {
    var rows = [], i, e;
    for (i = S.log.length - 1; i >= 0; i--) { e = S.log[i]; rows.push([when(e.t), e.k, e.s]); }
    send(1, { rows: rows });
}
showLog.local = 1;
// short letters for what a snapshot holds: M mix, S solo, D devices on/off, K knobs, T tempo, X crossfader, C clips
function tagsOf(snap) {
    var sc = snap.c || { mix: 1 }, L = { mix: "M", solo: "S", dev: "D", knobs: "K", tempo: "T", xfade: "X", clips: "C" }, out = "", k;
    for (k in L) if (sc[k]) out += L[k];
    return out;
}
tagsOf.local = 1;
function showSnaps() {
    var cells = [], i, s;
    for (i = 0; i < NSLOT; i++) {
        s = S.snaps[i];
        cells.push(s ? [s.name, whenShort(s.t), s.tr.length, tagsOf(s)] : null);
    }
    send(2, { cells: cells, sel: sel, back: back ? 1 : 0, ab: recent.length > 1 ? recent : [] });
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
    showNote(); showLog(); showSnaps(); showName(); showTimer(); showTasks();
}
showAll.local = 1;
var noteEdited = 0;

// ------------------------------------------------------------------ messages
function ready_in() {
    ready = 1;
    lastTick = Date.now();
    // Note the opening in the log. It is not stored right away (that would mark the Set as changed every
    // time you open it): it is saved together with the next real change.
    if (restored) {
        if (S.sess && S.sess.start) addLog("summary", sessionText(S.sess, "Last session"));
        addLog("open", "Set opened");
    }
    showAll();
    if (!S.note && !S.snaps.join("").length) status("Tip: hover over a button to read what it does (Info View).");
    else status("");
}

function text() {
    var a = arrayfromargs(arguments).join(" ");
    if (inlet === 1) noteIn(a);
    else if (inlet === 2) nameIn(a);
    else if (inlet === 3) todoIn(a);
}
function anything() {
    var a = arrayfromargs(messagename, arguments).join(" ");
    if (inlet === 1) { noteIn(a); return; }
    if (inlet === 2) { nameIn(a); return; }
    if (inlet === 3) { todoIn(a); return; }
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
    alarm = 0;
    restNow = 0;
    if (v && lastEnd && Date.now() - lastEnd > 10 * 60000) streak = 0;   // you already had a long pause
    if (v && remain <= 0) remain = blockMin * 60;
    running = v ? 1 : 0;
    lastTick = Date.now();
    if (!running) store();           // pausing saves the focus time
    outlet(8, "set", running);       // START stays lit (PAUSE) while the block runs
    showTimer();
}

function reset() {
    if (running) store();
    running = 0;
    remain = blockMin * 60;
    alarm = 0;
    restNow = 0;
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
        sess.focus += dt;
        sessionFocus += dt;
        if (remain <= 0) {
            remain = 0;
            running = 0;
            S.blocks++;
            alarm = 1;
            if (bellOn) outlet(10, 3);
            addLog("block", "Focus block done (" + blockMin + " min)");
            streak++;
            lastEnd = now;
            restNow = (restEvery && streak >= restEvery) ? 1 : 0;
            if (restNow) { streak = 0; addLog("rest", "Break suggested after " + restEvery + " blocks"); }
            store();
            outlet(8, "set", 0);
            showLog();
            status(restNow ? "That was " + restEvery + " blocks in a row: take a real break (about 15 min). Good for your ears."
                           : "Block done. Take a short break, and write your next step in the note.");
        }
        showTimer();
    } else if (alarm) {
        showTimer();      // keeps the flashing going
    }
}

// BELL switch. Switching it on plays one chime right away, so you hear where the bell will sound.
var bellOn = 0;
function bell(v) {
    v = v ? 1 : 0;
    if (v && !bellOn && ready) {
        outlet(10, 1);
        status("Bell on. Did you hear a chime? If not, check this track's volume, or put LOGBOEK on the Main track.");
    }
    bellOn = v;
}

// break reminder: 0 = off, otherwise after this many blocks in a row (a pause of 10 min or more starts a new row)
function restafter(i) {
    restEvery = [0, 2, 3, 4][Math.max(0, Math.min(3, Math.round(i)))];
}

// a click on the timer display stops the flashing
function ack() {
    if (!alarm) return;
    alarm = 0;
    restNow = 0;
    showTimer();
}

// ------------------------------------------------------------------ mixer snapshots (Live API)
// What STORE saves and RECALL puts back is chosen with six switches (each one is a "category"):
//   mix   volume, pan, sends and mute (track on/off) of every track and return track; volume + pan of the main
//   solo  solo of every track and return track
//   dev   which devices are switched on or off (top level of each track)
//   knobs every control of those devices (can be a lot of data: off by default)
//   tempo the song tempo
//   xfade the crossfader and each track's A / B assignment
//   clips which Session clip plays on each track (or that the track is stopped); RECALL launches them again
// STORE saves only the switched-on categories. RECALL puts back what the snapshot has AND is switched on,
// so you can, for example, recall only the volumes of a snapshot that also holds device settings.
var CATS = ["mix", "solo", "dev", "knobs", "tempo", "xfade", "clips"];
var CATNAME = { mix: "mix", solo: "solo", dev: "devices on/off", knobs: "device knobs", tempo: "tempo", xfade: "crossfader", clips: "playing clips" };
var cats = { mix: 1, solo: 1, dev: 1, knobs: 0, tempo: 0, xfade: 0, clips: 0 };
function cat(name, v) {
    if (cats[name] === undefined) return;
    cats[name] = v ? 1 : 0;
}

var api = null, selfId = -1;
function at(path) {
    if (!api) api = new LiveAPI(path);
    else api.path = path;
    return api;
}
at.local = 1;
function ok(a) { return a.id && Number(a.id) !== 0; }
ok.local = 1;
function r4(x) { return Math.round(Number(x) * 10000) / 10000; }
r4.local = 1;
function getNum(path, prop) {
    var a = at(path);
    if (!ok(a)) return null;
    var r = a.get(prop);
    return (r && r.length) ? r4(r[0]) : null;
}
getNum.local = 1;
function setNum(path, prop, v) {
    if (v === null || v === undefined) return;
    var a = at(path);
    if (!ok(a)) return;
    a.set(prop, v);
}
setNum.local = 1;
function nameOf(path) {
    var a = at(path);
    if (!ok(a)) return "";
    var r = a.get("name");
    return clean(r && r.length ? r.join(" ") : "");
}
nameOf.local = 1;
function myId() {
    if (selfId < 0) { var a = new LiveAPI("this_device"); selfId = ok(a) ? Number(a.id) : 0; }
    return selfId;
}
myId.local = 1;

// devices on one track: [[name, on (or null), [knob values] (or null)], ...]; LOGBOEK itself is left out
function readDevices(base, c) {
    var list = [], n = at(base).getcount("devices"), d, p, np, dp, on, knobs, nm;
    for (d = 0; d < n; d++) {
        dp = base + " devices " + d;
        if (Number(at(dp).id) === myId()) { list.push(null); continue; }
        nm = nameOf(dp);
        on = null; knobs = null;
        np = at(dp).getcount("parameters");
        if (c.dev && np > 0 && nameOf(dp + " parameters 0") === "Device On") on = getNum(dp + " parameters 0", "value");
        if (c.knobs) {
            knobs = [];
            for (p = 1; p < np; p++) knobs.push(getNum(dp + " parameters " + p, "value"));
        }
        list.push([nm, on, knobs]);
    }
    return list;
}
readDevices.local = 1;
function writeDevices(base, list, c) {
    var n = at(base).getcount("devices"), d, p, dp, e, pp;
    for (d = 0; d < n && d < list.length; d++) {
        e = list[d];
        if (!e) continue;
        dp = base + " devices " + d;
        if (Number(at(dp).id) === myId() || nameOf(dp) !== e[0]) continue;   // a different device now: leave it
        if (c.knobs && e[2]) {
            for (p = 0; p < e[2].length; p++) {
                pp = dp + " parameters " + (p + 1);
                var a = at(pp);
                if (!ok(a) || Number(a.get("is_enabled")[0]) !== 1) continue;
                if (e[2][p] !== null && getNum(pp, "value") !== e[2][p]) a.set("value", e[2][p]);
            }
        }
        if (c.dev && e[1] !== null && e[1] !== undefined && getNum(dp + " parameters 0", "value") !== e[1])
            setNum(dp + " parameters 0", "value", e[1]);
    }
}
writeDevices.local = 1;

// one track: [name, volume, pan, mute, [sends], solo, crossfade A/B, [devices], [clip slot, clip name]] (null = not saved)
function readTrack(base, isMain, c) {
    var md = base + " mixer_device", sends = [], k, ns, t = [nameOf(base), null, null, null, null, null, null, null, null];
    if (c.mix) {
        t[1] = getNum(md + " volume", "value");
        t[2] = getNum(md + " panning", "value");
        if (!isMain) {
            t[3] = getNum(base, "mute");
            ns = at(md).getcount("sends");
            for (k = 0; k < ns; k++) sends.push(getNum(md + " sends " + k, "value"));
            t[4] = sends;
        }
    }
    if (c.solo && !isMain) t[5] = getNum(base, "solo");
    if (c.xfade && !isMain) t[6] = getNum(md, "crossfade_assign");
    if (c.dev || c.knobs) t[7] = readDevices(base, c);
    if (c.clips && !isMain && !isGroup(base)) {
        var ps = getNum(base, "playing_slot_index");
        t[8] = (ps !== null && ps >= 0) ? [ps, nameOf(base + " clip_slots " + ps + " clip")] : [-1, ""];
    }
    return t;
}
readTrack.local = 1;
function differs(path, prop, v) { return v !== null && v !== undefined && getNum(path, prop) !== v; }
differs.local = 1;
function writeTrack(base, t, isMain, c) {
    var md = base + " mixer_device", k, ns;
    if (c.mix) {
        if (differs(md + " volume", "value", t[1])) setNum(md + " volume", "value", t[1]);
        if (differs(md + " panning", "value", t[2])) setNum(md + " panning", "value", t[2]);
        if (!isMain && t[4]) {
            ns = at(md).getcount("sends");
            for (k = 0; k < ns && k < t[4].length; k++)
                if (differs(md + " sends " + k, "value", t[4][k])) setNum(md + " sends " + k, "value", t[4][k]);
        }
        if (!isMain && differs(base, "mute", t[3])) setNum(base, "mute", t[3]);
    }
    if (c.solo && !isMain && differs(base, "solo", t[5])) setNum(base, "solo", t[5]);
    if (c.xfade && !isMain && differs(md, "crossfade_assign", t[6])) setNum(md, "crossfade_assign", t[6]);
    if ((c.dev || c.knobs) && t[7]) writeDevices(base, t[7], c);
    if (c.clips && !isMain && t[8] && !isGroup(base)) writeClip(base, t[8]);
}

// group tracks are skipped: launching a group slot would launch every track in the group
function isGroup(base) { return getNum(base, "is_foldable") === 1; }
isGroup.local = 1;
// launch the saved clip again (only if that slot still holds a clip with the same name), or stop the track.
// Launching follows Live's launch quantization, like pressing the clip yourself.
function writeClip(base, cl) {
    var now = getNum(base, "playing_slot_index");
    if (cl[0] >= 0) {
        if (now === cl[0]) return;
        var sp = base + " clip_slots " + cl[0];
        if (getNum(sp, "has_clip") !== 1 || nameOf(sp + " clip") !== cl[1]) return;
        at(sp).call("fire");
    } else if (now !== null && now >= 0) {
        at(base).call("stop_all_clips");
    }
}
writeClip.local = 1;
writeTrack.local = 1;

function readMixer(c) {
    var snap = { t: Date.now(), c: {}, tr: [], rt: [], ms: null, tempo: null, xf: null }, i, n;
    for (i = 0; i < CATS.length; i++) snap.c[CATS[i]] = c[CATS[i]] ? 1 : 0;
    n = at("live_set").getcount("tracks");
    for (i = 0; i < n; i++) snap.tr.push(readTrack("live_set tracks " + i, 0, c));
    n = at("live_set").getcount("return_tracks");
    for (i = 0; i < n; i++) snap.rt.push(readTrack("live_set return_tracks " + i, 0, c));
    snap.ms = readTrack("live_set master_track", 1, c);
    if (c.tempo) snap.tempo = getNum("live_set", "tempo");
    if (c.xfade) snap.xf = getNum("live_set master_track mixer_device crossfader", "value");
    return snap;
}
readMixer.local = 1;

// old snapshots (v1.0/v1.1) hold [name, vol, pan, mute, sends] and only the mix
function snapCats(snap) { return snap.c || { mix: 1 }; }
snapCats.local = 1;
// categories to recall: in the snapshot AND switched on
function both(snap) {
    var sc = snapCats(snap), c = {}, i, any = 0;
    for (i = 0; i < CATS.length; i++) { c[CATS[i]] = (sc[CATS[i]] && cats[CATS[i]]) ? 1 : 0; any += c[CATS[i]]; }
    c.any = any;
    return c;
}
both.local = 1;
function catList(c) {
    var out = [], i;
    for (i = 0; i < CATS.length; i++) if (c[CATS[i]]) out.push(CATNAME[CATS[i]]);
    return out.join(", ");
}
catList.local = 1;

// put saved tracks back on the tracks with the same name (in order, so two tracks called "Audio" both work)
function applyList(list, kind, c) {
    var n = at("live_set").getcount(kind), names = [], used = [], i, j, missing = 0, done = 0;
    for (i = 0; i < n; i++) { names.push(nameOf("live_set " + kind + " " + i)); used.push(0); }
    for (j = 0; j < list.length; j++) {
        var hit = -1;
        for (i = 0; i < n; i++) if (!used[i] && names[i] === list[j][0]) { hit = i; break; }
        if (hit < 0) { missing++; continue; }
        used[hit] = 1;
        writeTrack("live_set " + kind + " " + hit, list[j], 0, c);
        done++;
    }
    return [done, missing];
}
applyList.local = 1;
function applyMixer(snap, c) {
    var a = applyList(snap.tr, "tracks", c), b = applyList(snap.rt, "return_tracks", c);
    if (snap.ms) writeTrack("live_set master_track", snap.ms, 1, c);
    if (c.tempo && snap.tempo && differs("live_set", "tempo", snap.tempo)) setNum("live_set", "tempo", snap.tempo);
    if (c.xfade && snap.xf !== null && snap.xf !== undefined) setNum("live_set master_track mixer_device crossfader", "value", snap.xf);
    return [a[0] + b[0], a[1] + b[1]];
}
applyMixer.local = 1;

function select(i) {
    sel = Math.max(0, Math.min(NSLOT - 1, Math.round(i)));
    showSnaps(); showName();
}

function storesnap() {
    if (!ready) return;
    var c = {}, i, any = 0;
    for (i = 0; i < CATS.length; i++) { c[CATS[i]] = cats[CATS[i]]; any += cats[CATS[i]]; }
    if (!any) { status("Switch on at least one of MIX ... CLIPS first."); return; }
    var snap = readMixer(c), old = S.snaps[sel];
    snap.name = nameField || (old ? old.name : "") || ("Mix " + (sel + 1));
    S.snaps[sel] = snap;
    addLog("snap", "Snapshot " + (sel + 1) + " stored: " + snap.name);
    store();
    showSnaps(); showName(); showLog();
    status("Stored " + catList(c) + " of " + (snap.tr.length + snap.rt.length) + " tracks in " + (sel + 1) + ".");
}

function recall() {
    if (!ready) return;
    recallSlot(sel, 0);
}

// A/B: switch between the last two snapshots you recalled, to hear two mixes one after the other
var recent = [];   // slot numbers, most recent first
function abswap() {
    if (!ready) return;
    if (recent.length < 2 || !S.snaps[recent[1]]) {
        status("Recall two different snapshots first; then A/B switches between them.");
        return;
    }
    sel = recent[1];
    showName();
    recallSlot(sel, 1);
}

function recallSlot(i, quiet) {
    var snap = S.snaps[i];
    if (!snap) { status("Snapshot " + (i + 1) + " is empty. Press STORE first."); return; }
    var c = both(snap);
    if (!c.any) { status("This snapshot has none of the switched-on parts (it has: " + catList(snapCats(snap)) + ")."); return; }
    back = readMixer(c);
    backCats = c;
    var r = applyMixer(snap, c);
    if (recent[0] !== i) { recent.unshift(i); if (recent.length > 2) recent.length = 2; }
    if (!quiet) { addLog("recall", "Snapshot " + (i + 1) + " recalled: " + snap.name); store(); }
    showSnaps(); showLog();
    if (quiet) {
        var other = S.snaps[recent[1]];
        status("A/B: now " + snap.name + (other ? ". Press A/B again for " + other.name + "." : "."));
    } else {
        status("Recalled " + catList(c) + " on " + r[0] + " tracks" +
               (r[1] ? ", " + r[1] + " not found (renamed or deleted)." : ". BACK undoes it."));
    }
}
recallSlot.local = 1;

var backCats = null;
function goback() {
    if (!ready) return;
    if (!back) { status("Nothing to go back to yet."); return; }
    var b = back;
    back = null;
    applyMixer(b, backCats);
    showSnaps();
    status("Back to how it was before the recall.");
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
    L.push("Track status: " + STATUSNAMES[S.status || 0]);
    L.push(sessionText(sess, "This session, since"));
    L.push("");
    L.push("NEXT TIME" + (S.noteT ? "  (saved " + stamp(S.noteT) + ")" : ""));
    L.push(S.note || "-");
    L.push("");
    L.push("FOCUS");
    L.push("Total focus time " + dur(S.focus) + ", " + S.blocks + (S.blocks === 1 ? " block" : " blocks") + " finished");
    L.push("");
    L.push("TO DO");
    if (!S.tasks.length) L.push("-");
    for (i = 0; i < S.tasks.length; i++) L.push((S.tasks[i][1] ? "[x] " : "[ ] ") + S.tasks[i][0]);
    L.push("");
    L.push("MIXER SNAPSHOTS");
    for (i = 0; i < NSLOT; i++) {
        s = S.snaps[i];
        L.push((i + 1) + "  " + (s ? s.name + "  (" + stamp(s.t) + ", " + (s.tr.length + s.rt.length) + " tracks: " + catList(snapCats(s)) + ")" : "-"));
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

// ------------------------------------------------------------------ to-do list + markers
// One text field: Enter (or + TASK) adds it as a task; MARK puts it as a locator in the Arrangement.
var intent = "task";
function want(what) { intent = what; }

function todoIn(t) {
    t = clean(t);
    var what = intent;
    intent = "task";
    if (what === "mark") { mark(t); return; }
    if (!t) return;
    if (S.tasks.length >= MAXTASK) { status("The list is full (" + MAXTASK + "). Remove done tasks first."); return; }
    S.tasks.push([t.substr(0, 60), 0, Date.now()]);
    store();
    outlet(12, "set", "");
    showTasks();
    status("Task added.");
}
todoIn.local = 1;

function showTasks() {
    var rows = [], i;
    for (i = 0; i < S.tasks.length; i++) rows.push([S.tasks[i][0], S.tasks[i][1]]);
    send(11, { rows: rows });
}
showTasks.local = 1;

function toggletask(i) {
    var t = S.tasks[i];
    if (!t) return;
    t[1] = t[1] ? 0 : 1;
    if (t[1]) addLog("task", "Done: " + t[0]);
    store();
    showTasks(); showLog();
}

function deltask(i) {
    if (!S.tasks[i]) return;
    S.tasks.splice(i, 1);
    store();
    showTasks();
}

function cleardone() {
    var keep = [], i, n = 0;
    for (i = 0; i < S.tasks.length; i++) { if (S.tasks[i][1]) n++; else keep.push(S.tasks[i]); }
    if (!n) { status("No ticked tasks to remove."); return; }
    S.tasks = keep;
    store();
    showTasks();
    status("Removed " + n + (n === 1 ? " done task." : " done tasks."));
}

// a locator in the Arrangement at the play position, named with the text (also written in the log)
function cueAt(pos) {
    var n = at("live_set").getcount("cue_points"), i, ct;
    for (i = 0; i < n; i++) {
        ct = getNum("live_set cue_points " + i, "time");
        if (ct !== null && Math.abs(ct - pos) < 0.001) return i;
    }
    return -1;
}
cueAt.local = 1;
function mark(t) {
    if (!ready) return;
    var pos = getNum("live_set", "current_song_time"), hit, name = t || "Note";
    if (pos === null) return;
    hit = cueAt(pos);
    if (hit < 0) {
        at("live_set").call("set_or_delete_cue");     // there is no locator here, so this adds one
        hit = cueAt(pos);
    }
    if (hit < 0) { status("Could not add a locator here."); return; }
    at("live_set cue_points " + hit).set("name", name);
    var num = getNum("live_set", "signature_numerator") || 4, den = getNum("live_set", "signature_denominator") || 4;
    var bpb = num * 4 / den, bar = Math.floor(pos / bpb + 0.0001) + 1, beat = Math.floor(pos - (bar - 1) * bpb + 0.0001) + 1;
    addLog("mark", "Marker " + bar + "." + beat + ": " + name);
    store();
    outlet(12, "set", "");
    showLog();
    status("Locator \"" + name + "\" at bar " + bar + "." + beat + " in the Arrangement.");
}
mark.local = 1;

// ------------------------------------------------------------------ idea button, session summary, track status
// IDEA: one press writes "idea" in the log with the time and the bar. It is a Live parameter, so you can
// map it to a key or a button on your controller (MIDI Map mode) and press it while playing.
function idea() {
    if (!ready) return;
    var pos = getNum("live_set", "current_song_time"), where = "";
    if (pos !== null) {
        var num = getNum("live_set", "signature_numerator") || 4, den = getNum("live_set", "signature_denominator") || 4;
        var bpb = num * 4 / den, bar = Math.floor(pos / bpb + 0.0001) + 1, beat = Math.floor(pos - (bar - 1) * bpb + 0.0001) + 1;
        where = " at bar " + bar + "." + beat;
    }
    addLog("idea", "Idea" + where);
    store();
    showLog();
    status("Idea written in the log" + where + ".");
}

function plural(n, one, more) { return n + " " + (n === 1 ? one : more); }
plural.local = 1;
function sessionText(x, label) {
    var parts = [dur(x.focus) + " focus", plural(x.block || 0, "block", "blocks")];
    if (x.task) parts.push(plural(x.task, "task done", "tasks done"));
    if (x.mark) parts.push(plural(x.mark, "marker", "markers"));
    if (x.idea) parts.push(plural(x.idea, "idea", "ideas"));
    if (x.snap) parts.push(plural(x.snap, "snapshot", "snapshots"));
    var t = label + " " + when(x.start);
    var len = (x.last || x.start) - x.start;
    if (len > 60000) t += " (" + dur(len / 1000) + " open)";
    return t + ": " + parts.join(", ");
}
sessionText.local = 1;
function summary() {
    if (!ready) return;
    var t = sessionText(sess, "This session, since");
    addLog("summary", t);
    store();
    showLog();
    status(t);
}

var STATUSNAMES = ["Idea", "Arrange", "Mix", "Done"];
function trackstatus(i) {
    i = Math.max(0, Math.min(STATUSNAMES.length - 1, Math.round(i)));
    if (i === S.status) return;
    S.status = i;
    if (!ready) return;           // the menu sending its saved value when the Set opens is not a change
    addLog("status", "Track status: " + STATUSNAMES[i]);
    store();
    showLog();
}
