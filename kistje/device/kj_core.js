// KISTJE - core (js). Makes a drum kit from a folder of samples, on the Drum Rack of its own track.
//
//   the list       your sample folders: the samples in your User Library, Ableton's packs, and every folder you
//                  added with ADD FOLDER (with the folders inside it). Pick one = the samples KISTJE picks from;
//                  folders inside it are searched too. Added folders are remembered in kistje_folders.txt next to
//                  the device, so the list is the same in every Set.
//   MAKE KIT       puts a Drum Rack right after KISTJE when the track has none, then gives every pad that is
//                  not locked a random sample that fits it (a kick on KICK, a snare on SNARE, ...)
//   per pad        click = hear it, RND = another sample for that pad only, LOCK = MAKE KIT leaves it alone
//   BACK           undoes the last MAKE KIT or RND (the first MAKE KIT: the Drum Rack it made is removed again)
//   ANY SAMPLE     off (normal) = a pad only takes samples whose name or folder says what it is ("kick", "BD",
//                  "Hats" ...); on = any sample can land on any pad
//
// Samples are loaded with the Live API: insert_device / insert_chain / in_note / Simpler replace_sample (Live 12.4+).
// The folder, the pads and the locks are stored as one hidden Live parameter, so they are there when you open
// the Set again. No polling: KISTJE only talks to Live when you press something.
autowatch = 0;
inlets = 1;
outlets = 7;
setinletassist(0, "messages");
setoutletassist(0, "display data (jsui)");
setoutletassist(1, "status text");
setoutletassist(2, "stored state (pattr)");
setoutletassist(3, "folder text");
setoutletassist(4, "folder path to make native (conformpath)");
setoutletassist(5, "note to play (audition)");
setoutletassist(6, "the list of sample folders (umenu)");

// the eight pads: name, MIDI note (Live's names: 36 = C1), words in a file or folder name that say "this is one"
var PADS = [
    { n: "KICK",    note: 36, words: ["kick", "kik", "kck", "bd", "bassdrum", "kickdrum", "bdrum"] },
    { n: "RIM",     note: 37, words: ["rim", "rimshot", "rs", "stick", "sidestick", "xstick"] },
    { n: "SNARE",   note: 38, words: ["snare", "snr", "sd", "sn", "snares"] },
    { n: "CLAP",    note: 39, words: ["clap", "clp", "cp", "handclap", "snap", "claps"] },
    { n: "CL HAT",  note: 42, words: ["hat", "hats", "hihat", "hihats", "hh", "chh", "ch", "closed", "closedhat", "chat"], not: 5 },
    { n: "PERC",    note: 43, words: ["perc", "percussion", "conga", "bongo", "tom", "toms", "shaker", "shake", "tamb",
                                      "tambourine", "cowbell", "cow", "block", "woodblock", "clave", "claves", "bell", "tabla", "cabasa", "guiro"] },
    { n: "OP HAT",  note: 46, words: ["open", "ohh", "oh", "openhat", "ohat", "opened"] },
    { n: "CYMBAL",  note: 49, words: ["crash", "ride", "cymbal", "cymbals", "cym", "splash", "china"] }
];
var NPADS = PADS.length;
var AUDIO = /\.(wav|wave|aif|aiff|aifc|flac|mp3|ogg|m4a)$/i;
var MAXFILES = 4000, MAXDEPTH = 6, MAXDIRS = 1500;
var scanFull = 0;

var folder = { mp: "", np: "", name: "" };    // max path, native path (for Live), shown name
var pads = [];                                 // per pad: {f: path inside the folder, l: locked, o: other instrument}
for (var i0 = 0; i0 < NPADS; i0++) pads.push({ f: "", l: 0, o: 0 });
var byName = 1;
var pool = [];                                 // samples found: {rel, name, sc: [score per pad]}
var undo = [];                                 // BACK steps, newest last
var ready = 0, lastOut = "", lastView = "";

// ------------------------------------------------------------------ storing (one plain symbol)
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
    var p = [], i;
    for (i = 0; i < NPADS; i++) p.push({ f: pads[i].f, l: pads[i].l });
    var s = "kj1" + enc(JSON.stringify({ mp: folder.mp, np: folder.np, pads: p }));
    lastOut = s;
    outlet(2, s);
}
store.local = 1;
function restore(sym) {
    sym = String(sym);
    if (sym === lastOut || sym.substr(0, 3) !== "kj1") return;
    var st;
    try { st = JSON.parse(dec(sym.substr(3))); } catch (e) { return; }
    lastOut = sym;
    if (!st) return;
    if (st.pads) for (var i = 0; i < NPADS && i < st.pads.length; i++) {
        pads[i].f = String(st.pads[i].f || "");
        pads[i].l = st.pads[i].l ? 1 : 0;
    }
    if (st.mp) {
        folder.mp = String(st.mp);
        folder.np = String(st.np || "");
        folder.name = lastPart(folder.mp);
        pool = [];          // read again when it is needed (first MAKE KIT / RND), not while the Set opens
    }
    folderText();
    if (ready) buildList();
    show();
}
restore.local = 1;

// ------------------------------------------------------------------ the sample folder
function lastPart(p) {
    var s = String(p).replace(/[\/\\]+$/, ""), k = Math.max(s.lastIndexOf("/"), s.lastIndexOf("\\"), s.lastIndexOf(":"));
    return k >= 0 ? s.substr(k + 1) : s;
}
lastPart.local = 1;
function parentOf(p) {
    var s = String(p).replace(/[\/\\]+$/, ""), k = Math.max(s.lastIndexOf("/"), s.lastIndexOf("\\"));
    return k > 0 ? s.substr(0, k) : s;
}
parentOf.local = 1;
function stem(f) { return lastPart(f).replace(/\.[^.]*$/, ""); }
stem.local = 1;

// words in a name: "Kick_Deep-01.wav" -> kick, deep; "OpenHat" -> open, hat
function words(s) {
    s = String(s).replace(/\.[^.\/]*$/, "").replace(/([a-z])([A-Z])/g, "$1 $2").toLowerCase();
    var w = s.split(/[^a-z]+/), out = [], i;
    for (i = 0; i < w.length; i++) if (w[i]) out.push(w[i]);
    return out;
}
words.local = 1;
function hits(ws, pad) {
    var i, j, k, w, n = 0;
    for (i = 0; i < ws.length; i++) {
        w = ws[i];
        for (j = 0; j < pad.words.length; j++) {
            k = pad.words[j];
            // short words (bd, sd, oh ...) must be the whole word; longer ones may start a word (kicks, snare2)
            if (w === k || (k.length >= 4 && w.indexOf(k) === 0)) { n++; break; }
        }
    }
    return n;
}
hits.local = 1;
// how well a sample fits each pad: the file name counts most, then the folder it is in, then the folders above
function scores(rel) {
    var parts = String(rel).split("/"), file = parts.pop(), sc = [], p, d, s, fw = words(file);
    var dirw = [];
    for (d = parts.length - 1; d >= 0; d--) dirw.push(words(parts[d]));
    for (p = 0; p < NPADS; p++) {
        s = hits(fw, PADS[p]) * 4;
        for (d = 0; d < dirw.length && d < 3; d++) s += hits(dirw[d], PADS[p]) * (d === 0 ? 2 : 1);
        sc.push(s);
    }
    // an open hat is not a closed hat
    for (p = 0; p < NPADS; p++) if (PADS[p].not !== undefined && hits(fw, PADS[PADS[p].not]) > 0) sc[p] = 0;
    return sc;
}
scores.local = 1;

function scan() {
    pool = [];
    if (!folder.mp) return 0;
    var stack = [{ p: folder.mp, rel: "", d: 0 }], it, f, nm, dirs = 0;
    while (stack.length && pool.length < MAXFILES && dirs < MAXDIRS) {
        it = stack.pop();
        dirs++;
        f = new Folder(it.p);
        f.typelist = [];
        while (!f.end && pool.length < MAXFILES) {
            nm = String(f.filename);
            if (nm && nm.charAt(0) !== ".") {
                if (f.filetype === "fold") {
                    if (it.d < MAXDEPTH) stack.push({ p: it.p + "/" + nm, rel: it.rel + nm + "/", d: it.d + 1 });
                } else if (AUDIO.test(nm)) {
                    pool.push({ rel: it.rel + nm, sc: scores(it.rel + nm) });
                }
            }
            f.next();
        }
        f.close();
    }
    scanFull = pool.length >= MAXFILES || dirs >= MAXDIRS ? 1 : 0;
    pool.sort(function (a, b) { return a.rel < b.rel ? -1 : (a.rel > b.rel ? 1 : 0); });
    return pool.length;
}
scan.local = 1;
function needPool() {
    if (!pool.length && folder.mp) scan();
    return pool.length;
}
needPool.local = 1;

function folderText() {
    // two lines: Live does not wrap comment text, so the name and the count each get their own line
    outlet(3, "name", "set", folder.mp ? folder.name : "");
    outlet(3, "count", "set", folder.mp ? (pool.length ? pool.length + " samples" : "") : "pick in the list");
}
folderText.local = 1;

// the samples that fit pad p (all samples when ANY SAMPLE is on, or when none fit)
function candidates(p) {
    var out = [], i, best = 0;
    if (byName) {
        for (i = 0; i < pool.length; i++) best = Math.max(best, pool[i].sc[p]);
        if (best > 0) {
            // only the clear matches: a file called "kick" beats a file that is only in a folder called "Kicks"
            var min = best >= 4 ? 4 : best;
            for (i = 0; i < pool.length; i++) if (pool[i].sc[p] >= min) out.push(pool[i].rel);
            return { list: out, fit: 1 };
        }
    }
    if (byName) return { list: [], fit: 0 };      // BY NAME: nothing fits this pad -> leave it as it is
    for (i = 0; i < pool.length; i++) out.push(pool[i].rel);
    return { list: out, fit: 0 };
}
candidates.local = 1;
function pick(p, avoid) {
    var c = candidates(p), list = c.list;
    if (!list.length) return null;
    // not the same sample again, and not a sample another pad already has (when there is a choice)
    var free = [], i, j, used;
    for (i = 0; i < list.length; i++) {
        if (list[i] === pads[p].f) continue;
        used = 0;
        for (j = 0; j < NPADS; j++) if (j !== p && pads[j].f === list[i]) used = 1;
        if (!used && avoid.indexOf(list[i]) < 0) free.push(list[i]);
    }
    if (!free.length) for (i = 0; i < list.length; i++) if (list[i] !== pads[p].f) free.push(list[i]);
    if (!free.length) free = list;
    return { rel: free[Math.floor(Math.random() * free.length)], fit: c.fit };
}
pick.local = 1;
function nativeOf(rel) {
    var root = folder.np || folder.mp, sep = root.indexOf("\\") >= 0 && root.indexOf("/") < 0 ? "\\" : "/";
    return root.replace(/[\/\\]+$/, "") + sep + (sep === "\\" ? rel.replace(/\//g, "\\") : rel);
}
nativeOf.local = 1;

// ------------------------------------------------------------------ Live API helpers
var api = null, why = "";
function at(path) {
    if (!api) api = new LiveAPI(path);
    else api.path = path;
    return api;
}
at.local = 1;
function ok(a) { return a.id && Number(a.id) !== 0; }
ok.local = 1;
function get1(path, prop) {
    var a = at(path);
    if (!ok(a)) return null;
    var r = a.get(prop);
    return (r && r.length) ? r[0] : null;
}
get1.local = 1;
function clean(s) { return String(s).replace(/^"|"$/g, ""); }
clean.local = 1;
// where KISTJE sits: {t: track path, i: device index}
function home() {
    var a = new LiveAPI("this_device"), p = String(a.unquotedpath || a.path || "").replace(/^"|"$/g, "");
    var m = /^(live_set (?:tracks|return_tracks) \d+) devices (\d+)$/.exec(p);
    if (!m) return null;
    return { t: m[1], i: Number(m[2]) };
}
home.local = 1;
// the Drum Rack on KISTJE's track (the first one after KISTJE, else any), or null
function findRack(h) {
    var n = at(h.t).getcount("devices"), d, best = null;
    for (d = 0; d < n; d++) {
        if (Number(get1(h.t + " devices " + d, "can_have_drum_pads")) === 1) {
            if (d > h.i) return h.t + " devices " + d;
            if (best === null) best = h.t + " devices " + d;
        }
    }
    return best;
}
findRack.local = 1;
function hasInstrument(h) {
    var n = at(h.t).getcount("devices"), d;
    for (d = 0; d < n; d++) if (Number(get1(h.t + " devices " + d, "type")) === 1) return 1;
    return 0;
}
hasInstrument.local = 1;
// the chain of pad p in the rack, or "" (make = 1: make one when the pad is empty)
function padChain(rack, p, make) {
    var n = at(rack).getcount("chains"), c, note = PADS[p].note;
    for (c = 0; c < n; c++) if (Number(get1(rack + " chains " + c, "in_note")) === note) return rack + " chains " + c;
    if (!make) return "";
    // a new chain is added at the end; found by its place, not by id (paths are what works reliably here)
    var r = at(rack).call("insert_chain"), n2 = at(rack).getcount("chains"), cp;
    if (n2 <= n) { why = "insert_chain gave " + r; return ""; }
    cp = rack + " chains " + (n2 - 1);
    at(cp).set("in_note", note);
    at(cp).set("name", PADS[p].n);
    return cp;
}
padChain.local = 1;
// the Simpler on a pad: {p: path} | {other: 1} (another instrument) | null
function padSimpler(chain, make) {
    var n = at(chain).getcount("devices"), d;
    for (d = 0; d < n; d++) {
        var cls = clean(get1(chain + " devices " + d, "class_name") || "");
        if (cls === "OriginalSimpler") return { p: chain + " devices " + d };
        if (Number(get1(chain + " devices " + d, "type")) === 1) return { other: 1 };
    }
    if (!make) return null;
    var r = at(chain).call("insert_device", "Simpler", 0);
    if (at(chain).getcount("devices") > n) return { p: chain + " devices 0", made: 1 };
    why = "insert_device Simpler gave " + r;
    return null;
}
padSimpler.local = 1;
function samplePath(simpler) {
    var a = at(simpler + " sample");
    if (!ok(a)) return "";
    var r = a.get("file_path");
    return r && r.length ? clean(r.join(" ")) : "";
}
samplePath.local = 1;
function load(simpler, chain, file, name) {
    at(simpler).call("replace_sample", file);
    at(simpler).set("playback_mode", 1);          // one-shot: the whole hit plays, like a drum pad should
    if (chain) at(chain).set("name", name);
}
load.local = 1;

// ------------------------------------------------------------------ display
function padView() {
    var out = [], i;
    for (i = 0; i < NPADS; i++)
        out.push({ n: PADS[i].n, note: PADS[i].note, s: pads[i].f ? stem(pads[i].f) : "",
                   d: pads[i].f && pads[i].f.indexOf("/") > 0 ? lastPart(parentOf(pads[i].f)) : "",
                   l: pads[i].l, o: pads[i].o });
    return out;
}
padView.local = 1;
function show() {
    var D = { pads: padView(), folder: folder.mp ? 1 : 0, kit: 0, fresh: fresh, n: ++showN };
    fresh = [];
    for (var i = 0; i < NPADS; i++) if (pads[i].f) D.kit = 1;
    var s = enc(JSON.stringify(D));
    if (s === lastView) return;
    lastView = s;
    outlet(0, "json", s);
}
show.local = 1;
var lastMsg = "", fresh = [], showN = 0;
function status(s) { lastMsg = s; outlet(1, "set", s); }
status.local = 1;

// ------------------------------------------------------------------ messages
function ready_in() {
    ready = 1;
    readMine();
    buildList();
    var v = new LiveAPI("live_app"), maj = 0, min = 0;
    try { maj = Number(v.call("get_major_version")); min = Number(v.call("get_minor_version")); } catch (e) { }
    folderText();
    if (maj && (maj < 12 || (maj === 12 && min < 4))) status("KISTJE needs Live 12.4 or newer to load samples (this is Live " + maj + "." + min + ").");
    else if (!folder.mp) status("Step 1: pick your samples in the list (left), or ADD FOLDER.");
    else status("Ready. MAKE KIT for a new kit, RND for one pad.");
    show();
}
function data(sym) { restore(sym); }
function anysample(v) { byName = Number(v) ? 0 : 1; }

// a folder was chosen, or a sample was dropped (Live only lets you drop files, not folders: KISTJE takes its folder)
// ADD FOLDER: a folder chosen in the dialog goes into the list (remembered for every Set) and is used right away
function folder_in() {
    var a = arrayfromargs(arguments).join(" ");
    a = String(a).replace(/^"|"$/g, "").replace(/[\/\\]+$/, "");
    if (!a) return;
    if (AUDIO.test(a)) a = parentOf(a);
    remember(a);
    setFolder(a);
    buildList();
}
// a line in the list was picked
function place(i) {
    i = Number(i);
    if (!entries[i] || !entries[i].mp) { markList(); return; }
    setFolder(entries[i].mp);
}

// ------------------------------------------------------------------ the list of sample folders
var mine = [];          // folders added with ADD FOLDER (max paths), newest first
var entries = [];       // what each line of the list stands for: {mp} or null (a heading or a line between groups)
function deviceDir() {
    var fp = "";
    try { fp = String(patcher.filepath || ""); } catch (e) { fp = ""; }
    return fp ? parentOf(fp) : "";
}
deviceDir.local = 1;
function listFile() { var d = deviceDir(); return d ? d + "/kistje_folders.txt" : ""; }
listFile.local = 1;
function readMine() {
    var fn = listFile(), f, line;
    mine = [];
    if (!fn) return;
    try {
        f = new File(fn, "read");
        if (!f.isopen) return;
        while (f.position < f.eof) {
            line = String(f.readline(4096) || "").replace(/[\r\n]+$/, "");
            if (line && mine.indexOf(line) < 0) mine.push(line);
        }
        f.close();
    } catch (e) { }
}
readMine.local = 1;
function writeMine() {
    var fn = listFile(), f, i;
    if (!fn) return;
    try {
        f = new File(fn, "write", "TEXT");
        if (!f.isopen) return;
        f.eof = 0;
        for (i = 0; i < mine.length; i++) f.writeline(mine[i]);
        f.close();
    } catch (e) { }
}
writeMine.local = 1;
function remember(mp) {
    var i = mine.indexOf(mp);
    if (i >= 0) mine.splice(i, 1);
    mine.unshift(mp);
    if (mine.length > 12) mine.length = 12;
    writeMine();
}
remember.local = 1;
// folders directly inside mp (names), or [] when mp is not there
function subfolders(mp) {
    var out = [], f;
    try {
        f = new Folder(mp);
        f.typelist = [];
        while (!f.end) {
            var nm = String(f.filename);
            if (f.filetype === "fold" && nm && nm.charAt(0) !== ".") out.push(nm);
            f.next();
        }
        f.close();
    } catch (e) { }
    out.sort(function (a, b) { return a.toLowerCase() < b.toLowerCase() ? -1 : 1; });
    return out;
}
subfolders.local = 1;
function clean_label(s) { return String(s).replace(/[,;{}\\\[\]]/g, " ").replace(/\s+/g, " ").replace(/^ | $/g, ""); }
clean_label.local = 1;
// fill the list: your folders (with what is inside them), the User Library samples, Ableton's packs
function buildList() {
    var lines = [], i, j, sub, mp;
    entries = [];
    function line(label, mp) { lines.push(clean_label(label)); entries.push(mp ? { mp: mp } : null); }
    function gap() { if (lines.length) { lines.push("<separator>"); entries.push(null); } }
    for (i = 0; i < mine.length; i++) {
        line(lastPart(mine[i]), mine[i]);
        sub = subfolders(mine[i]);
        for (j = 0; j < sub.length && j < 30; j++) line("\u00b7 " + sub[j], mine[i] + "/" + sub[j]);
    }
    var dd = deviceDir(), k = dd.indexOf("/User Library");
    if (k > 0) {
        var ulib = dd.substr(0, k + "/User Library".length), abl = dd.substr(0, k);
        mp = ulib + "/Samples";
        sub = subfolders(mp);
        if (sub.length) {
            gap();
            line("User Library samples", mp);
            for (j = 0; j < sub.length && j < 30; j++) line("\u00b7 " + sub[j], mp + "/" + sub[j]);
        }
        mp = abl + "/Factory Packs";
        sub = subfolders(mp);
        if (sub.length) {
            gap();
            line("Ableton packs:", null);
            for (j = 0; j < sub.length && j < 80; j++) line("\u00b7 " + sub[j], mp + "/" + sub[j]);
        }
    }
    // the folder this KISTJE uses (saved with the Set) is always in the list
    if (folder.mp && !insideList(folder.mp)) {
        if (lines.length) { lines.unshift("<separator>"); entries.unshift(null); }
        lines.unshift(clean_label(folder.name || lastPart(folder.mp)));
        entries.unshift({ mp: folder.mp });
    }
    outlet(6, "clear");
    if (!lines.length) { outlet(6, "append", "use ADD FOLDER"); entries = [null]; }
    for (i = 0; i < lines.length; i++) outlet(6, "append", lines[i]);
    markList();
}
buildList.local = 1;
function insideList(mp) {
    for (var i = 0; i < entries.length; i++) if (entries[i] && entries[i].mp === mp) return 1;
    return 0;
}
insideList.local = 1;
// show the folder in use as the chosen line
function markList() {
    for (var i = 0; i < entries.length; i++) if (entries[i] && entries[i].mp === folder.mp) { outlet(6, "set", i); return; }
    outlet(6, "set", -1);
}
markList.local = 1;
function setFolder(a) {
    folder.mp = String(a).replace(/[\/\\]+$/, "");
    folder.name = lastPart(folder.mp);
    folder.np = "";
    outlet(4, folder.mp);               // conformpath answers right away with nativeroot <path>
    var n = scan();
    folderText();
    store();
    var fits = 0, p, i;
    for (p = 0; p < NPADS; p++) for (i = 0; i < pool.length; i++) if (pool[i].sc[p] > 0) { fits++; break; }
    if (!n) status("No samples found in \"" + folder.name + "\" (wav, aif, flac, mp3, ogg). Pick another folder in the list.");
    else status("Step 2: press MAKE KIT. " + n + " samples in \"" + folder.name + "\"" + (scanFull ? " (the first " + MAXFILES + ")" : "") +
                ", " + fits + " of 8 pads have a sample that fits." + (fits < NPADS ? " A bigger folder (a whole pack) fits more pads." : ""));
    show();
}
setFolder.local = 1;
function nativeroot() {
    var a = arrayfromargs(arguments).join(" ");
    folder.np = String(a).replace(/^"|"$/g, "").replace(/[\/\\]+$/, "");
}

// fill pads (list of pad numbers); returns the number filled
function fill(list, what) {
    if (!folder.mp) { status("Pick your samples in the list first (left)."); return 0; }
    if (!needPool()) { status("No samples in \"" + folder.name + "\". Choose another folder."); return 0; }
    var h = home();
    if (!h) { status("Put KISTJE straight on a MIDI track (not inside a rack)."); return 0; }
    var rack = findRack(h), step = { pads: [], rack: "" };
    if (!rack) {
        if (hasInstrument(h)) { status("This track already has an instrument. Put KISTJE on an empty MIDI track or on a track with a Drum Rack."); return 0; }
        var r = at(h.t).call("insert_device", "Drum Rack", h.i + 1);
        rack = findRack(h);
        if (!rack) { status("Could not add a Drum Rack (KISTJE needs Live 12.4 or newer). Live said: " + r); return 0; }
        step.rack = rack;
    }
    var done = 0, nofit = [], others = [], used = [], k, p, ch, sm, pk, old;
    why = "";
    for (k = 0; k < list.length; k++) {
        p = list[k];
        pk = pick(p, used);
        if (!pk) { nofit.push(PADS[p].n); continue; }
        ch = padChain(rack, p, 1);
        if (!ch) continue;
        sm = padSimpler(ch, 1);
        if (!sm) continue;
        if (sm.other) { pads[p].o = 1; others.push(PADS[p].n); continue; }
        pads[p].o = 0;
        old = sm.made ? "" : samplePath(sm.p);
        step.pads.push({ p: p, f: pads[p].f, file: old, made: sm.made ? 1 : 0, chain: ch, name: clean(get1(ch, "name") || "") });
        load(sm.p, ch, nativeOf(pk.rel), stem(pk.rel));
        pads[p].f = pk.rel;
        used.push(pk.rel);
        fresh.push(p);
        done++;
    }
    if (done || step.rack) { undo.push(step); if (undo.length > 20) undo.shift(); }
    store();
    var s = done ? (what + ": " + done + (done === 1 ? " pad" : " pads") + " new.") : "No pad changed." + (why ? " (" + why + ")" : "");
    if (why) post("KISTJE:", why, "\n");
    if (nofit.length) s += " Nothing in \"" + folder.name + "\" fits " + nofit.join(", ") + ": left as it was. Pick a bigger folder, or MIX.";
    if (others.length) s += " " + others.join(", ") + " has its own instrument: left alone.";
    if (done) s += " Click a pad to hear it. BACK undoes this.";
    status(s);
    show();
    return done;
}
fill.local = 1;

function make() {
    var list = [], i, open = 0;
    for (i = 0; i < NPADS; i++) if (!pads[i].l) { list.push(i); open++; }
    if (!open) { status("All pads are locked. Unlock a pad (LOCK) to change it."); show(); return; }
    fill(list, "MAKE KIT");
}
function rnd(p) {
    p = Number(p);
    if (p < 0 || p >= NPADS) return;
    if (pads[p].l) { status(PADS[p].n + " is locked. Click LOCK to unlock it first."); return; }
    if (fill([p], "RND " + PADS[p].n)) hit(p);
}
function lock(p) {
    p = Number(p);
    if (p < 0 || p >= NPADS) return;
    pads[p].l = pads[p].l ? 0 : 1;
    store();
    status(PADS[p].n + (pads[p].l ? " locked: MAKE KIT keeps it." : " unlocked."));
    show();
}
function goback() {
    if (!undo.length) { status("Nothing to undo."); return; }
    var step = undo.pop(), h = home(), k, e, sm;
    if (step.rack) {
        // the first MAKE KIT made the Drum Rack: take it away again
        var rp = h ? findRack(h) : "", m = /devices (\d+)$/.exec(rp || "");
        if (h && m) at(h.t).call("delete_device", Number(m[1]));
        for (k = 0; k < step.pads.length; k++) pads[step.pads[k].p].f = step.pads[k].f;
        status("BACK: the Drum Rack KISTJE made is gone again.");
    } else {
        for (k = step.pads.length - 1; k >= 0; k--) {
            e = step.pads[k];
            pads[e.p].f = e.f;
            if (!at(e.chain).id) continue;
            sm = padSimpler(e.chain, 0);
            if (!sm || sm.other) continue;
            if (e.made) at(e.chain).call("delete_device", 0);
            else if (e.file) load(sm.p, e.chain, e.file, e.name);
        }
        status("BACK: " + step.pads.length + (step.pads.length === 1 ? " pad is" : " pads are") + " back as before." + (undo.length ? " (" + undo.length + " more)" : ""));
    }
    store();
    show();
}
// click on a pad: play it
function hit(p) {
    p = Number(p);
    if (p < 0 || p >= NPADS) return;
    outlet(5, PADS[p].note);
}
