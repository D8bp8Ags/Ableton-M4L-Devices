// KISTJE - core (js). Makes a drum kit from your samples, on the Drum Rack of its own track, and keeps it quick:
//
//   the list       your sample folders: your Places from Live's browser, the samples in your User Library, Ableton's packs, and every folder you
//                  added with ADD FOLDER (with the folders inside it). Added folders are remembered in
//                  kistje_folders.txt next to the device, so the list is the same in every Set.
//   MAKE KIT       puts a Drum Rack right after KISTJE when the track has none, then gives every pad that is not
//                  locked a sample that fits it (a kick on KICK ...). The first time, a starter beat clip is made too.
//   per pad        click = hear it, RND = another sample, LOCK = MAKE KIT leaves it alone, heart = favourite
//   RND GIVES      ANY = a random sample that fits; SIMILAR = one that sounds close to the one on the pad;
//                  OTHER = one that sounds clearly different (KISTJE listens to the samples to know)
//   SAMPLES FROM   FOLDER = the folder picked in the list; HEARTS = only your favourites, from all folders
//   SOUND          MIX READY = the kick loudest and the rest balanced below it, the kick tuned to the key of
//                  the Set, low end cut and tails cut to the genre, the open hat stops when the closed hat plays;
//                  AS IS = the samples as they are
//   GENRE          what the kit is for (Techno, House, Hip hop ...): which samples fit (KISTJE listens), how long
//                  each pad rings (in beats, from the tempo), the low end cut per pad, the starter beat and its swing
//   KIT SOUND      a finish on the whole kit, right after the Drum Rack: CLEAN, PUNCHY, DUSTY or WIDE (AMOUNT = how much)
//   KIT A / B / C  three kits, each its own Drum Rack in the Instrument Rack KISTJE KITS; switching turns the kit on
//   NEW            the menu (Beat, or a loop: top, hats, perc, ride, claps) + NEW CLIP = a new MIDI clip of it, in the
//                  next empty clip slot; it plays and is selected
//   CLICKED CLIP   the clip you clicked on this track (the line shows which). SPLIT BEAT = one MIDI clip per part of it
//                  (top, hats, perc, ride, claps); > WAV = audio of it as it is, on an audio track per genre
//   BACK           undoes the last change of samples (the first MAKE KIT: the Drum Rack it made goes again)
// While Live plays, every change of samples waits for the next beat, so the groove keeps going.
//
// Samples are loaded with the Live API: insert_device / insert_chain / in_note / Simpler replace_sample (Live 12.4+).
// The folder, the pads, the locks and the three kits are stored as one hidden Live parameter. Favourites are in
// kistje_hearts.txt next to the device, for every Set. No polling of Live: KISTJE only talks to Live when you press
// something (a light metro tells it where the beat is, and runs only while a change waits for the beat).
// The heavy work (listening to samples, looking through a folder, mixing a WAV) is done by kj_helper.js in its own
// process next to Live (Node for Max), several samples at once. Without it KISTJE does it all itself, as before.
autowatch = 0;
inlets = 1;
outlets = 16;
setinletassist(0, "messages");
setoutletassist(0, "display data (jsui)");
setoutletassist(1, "status text");
setoutletassist(2, "stored state (pattr)");
setoutletassist(3, "folder text");
setoutletassist(4, "folder path to make native (conformpath)");
setoutletassist(5, "note to play (audition)");
setoutletassist(6, "the list of sample folders (umenu)");
setoutletassist(7, "kit sound menu (set)");
setoutletassist(8, "beat tick on / off");
setoutletassist(9, "MAKE KIT active (0 while listening)");
setoutletassist(10, "to the helper (node.script kj_helper.js)");
setoutletassist(11, "kit switch NOW / BEAT (set)");

// the twelve pads: name, MIDI note (Live's names: 36 = C1), words in a file or folder name that say "this is one",
// also = words that fit only when no file says it better (a conga on PERC when there is no "perc" file), not = pads
// whose words rule this one out. The first eight are the pads of KISTJE 1.x (saved kits keep working).
var PADS = [
    { n: "KICK",    note: 36, words: ["kick", "kik", "kck", "bd", "bassdrum", "kickdrum", "bdrum"] },
    { n: "RIM",     note: 37, words: ["rim", "rimshot", "rs", "stick", "sidestick", "xstick"] },
    { n: "SNARE",   note: 38, words: ["snare", "snr", "sd", "sn", "snares"] },
    { n: "CLAP",    note: 39, words: ["clap", "clp", "cp", "handclap", "snap", "claps"] },
    { n: "CL HAT",  note: 42, words: ["hat", "hats", "hihat", "hihats", "hh", "chh", "ch", "closed", "closedhat", "chat"], not: 6 },
    { n: "PERC",    note: 43, words: ["perc", "percs", "percussion", "cowbell", "cow", "block", "bell", "guiro", "metal"],
                              also: ["conga", "bongo", "tom", "toms", "shaker", "shake", "tamb", "tambourine", "woodblock",
                                     "clave", "claves", "tabla", "cabasa", "wood", "timbale"], not: 7 },
    { n: "OP HAT",  note: 46, words: ["open", "ohh", "oh", "openhat", "ohat", "opened"], not: [5, 2, 8, 9, 11] },
    { n: "CYMBAL",  note: 49, words: ["crash", "ride", "cymbal", "cymbals", "cym", "splash", "china"] },
    { n: "SHAKER",  note: 40, words: ["shaker", "shakers", "shake", "shk", "tamb", "tambourine", "tambo", "maraca", "maracas",
                                      "cabasa", "egg"] },
    { n: "PERC 2",  note: 41, words: ["conga", "congas", "bongo", "bongos", "clave", "claves", "timbale", "timbales", "tabla",
                                      "djembe", "cajon", "wood", "woodblock", "agogo"] },
    { n: "TOP HAT", note: 44, words: ["hat", "hats", "hihat", "hihats", "hh", "chh", "ch", "closed", "closedhat", "chat",
                                      "pedal", "tick"], not: 6 },
    { n: "TOM",     note: 45, words: ["tom", "toms", "floortom", "lowtom", "hitom", "midtom", "tomtom"] }
];
var NPADS = PADS.length;
// words that say a file is not a single drum hit
var NOHIT = ["loop", "loops", "bpm", "fill", "fills", "roll", "rolls", "build", "buildup", "reverse", "reversed", "rev",
             "riser", "sweep", "fx", "uplift", "downlift", "impact", "top", "tops"];
var NOHITDIR = ["loop", "loops", "fills", "fx", "beats", "grooves", "tops"];
var NODRUM = ["chord", "chords", "stab", "string", "strings", "synth", "vox", "vocal", "vocals", "lead", "bassline"];
var KICKPART = ["top", "click", "rumble", "layer", "tail", "verb"];
var AUDIO = /\.(wav|wave|aif|aiff|aifc|flac|mp3|ogg|m4a)$/i;
var MAXFILES = 4000, MAXDEPTH = 6, MAXDIRS = 1500;
var scanFull = 0;

var folder = { mp: "", np: "", name: "" };    // max path, native path (for Live), shown name
// per pad: f = sample name, d = its folder, np = file for Live, mp = file for Max, l = locked, o = own instrument
var pads = [];
for (var i0 = 0; i0 < NPADS; i0++) pads.push({ f: "", d: "", np: "", mp: "", l: 0, o: 0, m: 0 });
var byName = 1, rndMode = 0, fromHearts = 0, mixReady = 1, curKit = 0;
// the kit whose Drum Rack plays. Mostly curKit; a new kit that is still a copy of the playing one has no Drum Rack of
// its own yet (switching to it loads nothing): it is built the first time you change it
var playKit = 0;
var kits = [null, null, null];                 // the three kits: per pad {f, d, np, mp}
var pool = [];                                 // samples found: {rel, sc: [score per pad]}
var undo = [];                                 // BACK steps, newest last (of the kit in use)
var undoK = [[], [], []];                      // BACK steps per kit
var ready = 0, lastOut = "", lastView = "";
var RNDTXT = ["ANY", "SIMILAR", "OTHER"];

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
function snap() {
    var out = [], i;
    for (i = 0; i < NPADS; i++) out.push({ f: pads[i].f, d: pads[i].d, np: pads[i].np, mp: pads[i].mp });
    return out;
}
snap.local = 1;
function store() {
    var p = [], i;
    for (i = 0; i < NPADS; i++) p.push({ f: pads[i].f, d: pads[i].d, np: pads[i].np, mp: pads[i].mp, l: pads[i].l });
    kits[curKit] = snap();
    var s = "kj2" + enc(JSON.stringify({ mp: folder.mp, np: folder.np, pads: p, kits: kits, k: curKit, ks: kitSig, kb: kitOnBeat, pk: playKit, bk: built }));
    lastOut = s;
    outlet(2, s);
}
store.local = 1;
function restore(sym) {
    sym = String(sym);
    if (sym === lastOut) return;
    var st, i, v1 = sym.substr(0, 3) === "kj1";
    if (!v1 && sym.substr(0, 3) !== "kj2") return;
    try { st = JSON.parse(dec(sym.substr(3))); } catch (e) { return; }
    lastOut = sym;
    if (!st) return;
    if (st.mp) {
        folder.mp = String(st.mp);
        folder.np = String(st.np || "");
        folder.name = lastPart(folder.mp);
        pool = [];          // read again when it is needed (first MAKE KIT / RND), not while the Set opens
    }
    if (st.pads) for (i = 0; i < NPADS && i < st.pads.length; i++) {
        var q = st.pads[i];
        pads[i].l = q.l ? 1 : 0;
        if (v1) {           // saved by v1.0 / v1.1: only the place inside the folder
            var rel = String(q.f || "");
            pads[i].f = rel ? stem(rel) : "";
            pads[i].d = rel.indexOf("/") > 0 ? lastPart(parentOf(rel)) : "";
            pads[i].mp = rel ? folder.mp + "/" + rel : "";
            pads[i].np = rel ? nativeOf(rel) : "";
        } else {
            pads[i].f = String(q.f || ""); pads[i].d = String(q.d || "");
            pads[i].np = String(q.np || ""); pads[i].mp = String(q.mp || "");
        }
    }
    if (st.kits) kits = [st.kits[0] || null, st.kits[1] || null, st.kits[2] || null];
    if (st.k !== undefined) curKit = wantKit = Number(st.k) || 0;
    playKit = st.pk !== undefined ? Number(st.pk) || 0 : curKit;
    if (st.bk) built = [st.bk[0] ? 1 : 0, st.bk[1] ? 1 : 0, st.bk[2] ? 1 : 0]; else built = null;
    if (st.kb !== undefined) { kitOnBeat = Number(st.kb) ? 1 : 0; outlet(11, "set", kitOnBeat); }
    if (st.ks && st.ks.length === 3) kitSig = [st.ks[0] || null, st.ks[1] || null, st.ks[2] || null];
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
        s = hits(fw, PADS[p]) * 4 + (PADS[p].also ? hits(fw, { words: PADS[p].also }) : 0);
        for (d = 0; d < dirw.length && d < 3; d++) s += hits(dirw[d], PADS[p]) * (d === 0 ? 2 : 1);
        sc.push(s);
    }
    // an open hat is not a closed hat; a ride bell is a cymbal, not percussion; an open bongo or an open snare is
    // not an open hat
    for (p = 0; p < NPADS; p++) {
        var nots = PADS[p].not === undefined ? [] : [].concat(PADS[p].not);
        for (var q = 0; q < nots.length; q++) if (hits(fw, PADS[nots[q]]) > 0) sc[p] = 0;
    }
    var has = function (list) { for (var k = 0; k < fw.length; k++) if (list.indexOf(fw[k]) >= 0) return 1; return 0; };
    // not a drum at all (a chord, a vocal ...): fits no pad
    if (has(NODRUM)) for (p = 0; p < NPADS; p++) sc[p] = 0;
    // a loop, fill, roll or effect (also in a folder called Loops or FX) is not a single hit: only when nothing else fits
    var dw = dirw.length ? dirw[0] : [];
    if (has(NOHIT) || (function () { for (var k = 0; k < dw.length; k++) if (NOHITDIR.indexOf(dw[k]) >= 0) return 1; return 0; })())
        for (p = 0; p < NPADS; p++) if (sc[p] > 0) sc[p] = 1;
    // a layer of a kick (kick top, click, rumble) or a kick with its bass is not a whole kick
    if (sc[0] > 1 && (has(KICKPART) || (has(["bass"]) && !has(["drum"])))) sc[0] = 1;
    // the cymbal pad: a ride plays far more often than a crash in the beats
    if (sc[7] > 0 && has(["ride", "rides"])) sc[7] += 1;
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
    if (!pool.length && folder.mp && !scanning) scan();
    return pool.length;
}
needPool.local = 1;

function folderText() {
    // two lines: Live does not wrap comment text, so the name and the count each get their own line
    outlet(3, "name", "set", folder.mp ? shortName(folder.name) : "");
    outlet(3, "count", "set", folder.mp ? (scanning ? "reading ..." : (pool.length ? pool.length + " samples" : "")) : "pick in the list");
}
folderText.local = 1;
// a long folder name in two short lines at most (Live wraps it), the start and the end of it
function shortName(n) {
    n = String(n);
    return n.length <= 26 ? n : n.substr(0, 12).replace(/\s+$/, "") + " ... " + n.substr(n.length - 11).replace(/^\s+/, "");
}
shortName.local = 1;

// ------------------------------------------------------------------ which samples may go on a pad
function relObj(rel) {
    return { f: stem(rel), d: rel.indexOf("/") > 0 ? lastPart(parentOf(rel)) : folder.name,
             np: nativeOf(rel), mp: folder.mp + "/" + rel };
}
relObj.local = 1;
// the samples that may go on pad p: {list: [{f, d, np, mp}], fit: 1 when they fit by name}
function candidates(p) {
    var out = [], i, best = 0;
    if (fromHearts) {
        for (i = 0; i < hearts.length; i++) if (!byName || hearts[i].p === p) out.push(hearts[i]);
        return { list: out, fit: 1 };
    }
    if (byName) {
        for (i = 0; i < pool.length; i++) best = Math.max(best, pool[i].sc[p]);
        if (best > 0) {
            // only the clear matches: a file called "kick" beats a file that is only in a folder called "Kicks"
            var min = best >= 4 ? 4 : best;
            for (i = 0; i < pool.length; i++) if (pool[i].sc[p] >= min) out.push(relObj(pool[i].rel));
            return { list: out, fit: 1 };
        }
        return { list: [], fit: 0 };      // nothing fits this pad -> leave it as it is
    }
    for (i = 0; i < pool.length; i++) out.push(relObj(pool[i].rel));
    return { list: out, fit: 0 };
}
candidates.local = 1;
// the choices for pad p without the sample it has now and samples other pads have (when there is a choice)
function freeChoices(p, avoid) {
    var list = candidates(p).list, free = [], i, j, used;
    for (i = 0; i < list.length; i++) {
        if (list[i].np === pads[p].np) continue;
        used = 0;
        for (j = 0; j < NPADS; j++) if (j !== p && pads[j].np === list[i].np) used = 1;
        for (j = 0; j < avoid.length; j++) if (avoid[j] === list[i].np) used = 1;
        if (!used) free.push(list[i]);
    }
    // no sample is ever on two pads: when every choice is in use, the pad keeps what it has
    return free;
}
freeChoices.local = 1;
function pickAny(p, avoid) {
    var free = freeChoices(p, avoid);
    return free.length ? free[Math.floor(Math.random() * free.length)] : null;
}
pickAny.local = 1;
function nativeOf(rel) {
    var root = folder.np || folder.mp, sep = root.indexOf("\\") >= 0 && root.indexOf("/") < 0 ? "\\" : "/";
    return root.replace(/[\/\\]+$/, "") + sep + (sep === "\\" ? rel.replace(/\//g, "\\") : rel);
}
nativeOf.local = 1;
function samplesReady() {
    if (fromHearts) {
        if (!hearts.length) { status("No favourites yet. Click the heart on a pad you like, or set SAMPLES FROM to FOLDER."); return 0; }
        return 1;
    }
    if (!folder.mp) { status("Pick your samples in the list first (left)."); return 0; }
    if (scanning) { status("Still looking through \"" + folder.name + "\" ... one moment."); return 0; }
    if (!needPool()) { status("No samples in \"" + folder.name + "\". Pick another folder in the list."); return 0; }
    return 1;
}
samplesReady.local = 1;

// ------------------------------------------------------------------ Live API helpers
var api = null, why = "";
var apiN = 0;
function at(path) {
    apiN++;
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
// KITS: the three kits are three Drum Racks in one Instrument Rack "KISTJE KITS" (a chain per kit, only the chain
// of the kit in use is on), so switching kits loads nothing. A Set from before v1.13 has one Drum Rack on the track.
var KITSRACK = "KISTJE KITS";
// the kit device on KISTJE's track: {p: path, i: index, kits: 1 for KISTJE KITS, 0 for a Drum Rack}, or null
function topRack(h) {
    var n = at(h.t).getcount("devices"), d, best = null, path;
    for (d = 0; d < n; d++) {
        path = h.t + " devices " + d;
        var hit = Number(get1(path, "can_have_drum_pads")) === 1 ? 0 :
                  (clean(get1(path, "class_name") || "") === "InstrumentGroupDevice" && nameOf(path) === KITSRACK) ? 1 : -1;
        if (hit < 0) continue;
        if (d > h.i) return { p: path, i: d, kits: hit };
        if (best === null) best = { p: path, i: d, kits: hit };
    }
    return best;
}
topRack.local = 1;
// the chain of kit k in KISTJE KITS, found by its name ("Kit B"), so a chain you delete or move does not mix up the
// kits; a chain not named "Kit ..." at k's place also counts (renamed by hand). "" when there is none
function kitChain(T, k) {
    var n = at(T.p).getcount("chains"), c, nm, want = "Kit " + "ABC".charAt(k);
    for (c = 0; c < n; c++) if (nameOf(T.p + " chains " + c) === want) return T.p + " chains " + c;
    if (k < n) { nm = nameOf(T.p + " chains " + k); if (!/^Kit [ABC]$/.test(nm)) return T.p + " chains " + k; }
    return "";
}
kitChain.local = 1;
// the Drum Rack that plays (of the kit in use, or of the kit it is still a copy of), or null
function findRack(h) {
    var T = topRack(h);
    if (!T) return null;
    if (!T.kits) return T.p;
    var ch = kitChain(T, playKit), dr = ch + " devices 0";
    return ch && at(ch).getcount("devices") > 0 && Number(get1(dr, "can_have_drum_pads")) === 1 ? dr : null;
}
findRack.local = 1;
// only the chain of kit k plays
function kitChains(T, k) {
    var on = kitChain(T, k);
    for (var c = 0; c < at(T.p).getcount("chains"); c++) setIf(T.p + " chains " + c, "mute", T.p + " chains " + c === on ? 0 : 1);
}
kitChains.local = 1;
// which kits have had a Drum Rack of their own (kept with the Set): one that is gone was removed by hand
var built = [0, 0, 0];
// the Drum Rack of kit k in KISTJE KITS (made when it is not there yet)
function kitDrumRack(T, k) {
    var ch = kitChain(T, k), c;
    if (!ch) {
        at(T.p).call("insert_chain");
        c = at(T.p).getcount("chains") - 1;
        ch = T.p + " chains " + c;
        at(ch).set("name", "Kit " + "ABC".charAt(k));
    }
    var dr = ch + " devices 0";
    if (built) built[k] = 1;
    if (at(ch).getcount("devices") && Number(get1(dr, "can_have_drum_pads")) === 1) return dr;
    at(ch).call("insert_device", "Drum Rack", 0);
    return Number(get1(dr, "can_have_drum_pads")) === 1 ? dr : "";
}
kitDrumRack.local = 1;
// kit k has a Drum Rack of its own
function kitBuilt(T, k) {
    var ch = kitChain(T, k), dr = ch + " devices 0";
    return ch && at(ch).getcount("devices") > 0 && Number(get1(dr, "can_have_drum_pads")) === 1 ? 1 : 0;
}
kitBuilt.local = 1;
// two kits with the same samples on every pad
function sameKit(a, b) {
    for (var p = 0; p < NPADS; p++) {
        var x = a && a[p] ? a[p].np || "" : "", y = b && b[p] ? b[p].np || "" : "";
        if (x !== y) return 0;
    }
    return 1;
}
sameKit.local = 1;
// load into rack what the pads should have and it does not have yet; the pads' chains are read once. Returns the
// number of pads loaded; why2 (a list) gets the reason per pad
function syncRack(rack, why2, skip) {
    var nc = at(rack).getcount("chains"), byNote = {}, c, p, ch, sm, done = 0;
    for (c = 0; c < nc; c++) byNote[Number(get1(rack + " chains " + c, "in_note"))] = rack + " chains " + c;
    for (p = 0; p < NPADS; p++) {
        if (!pads[p].np || (skip && skip.indexOf(p) >= 0)) continue;
        ch = byNote[PADS[p].note] || ""; sm = ch ? padSimpler(ch, 0) : null;
        var has = sm && sm.p ? samplePath(sm.p) : "";
        if (has && samePath(has, pads[p].np)) continue;
        if (why2) why2.push(PADS[p].n + ": rack has \"" + has + "\", kit wants \"" + pads[p].np + "\"");
        if (putOn(rack, p, { f: pads[p].f, d: pads[p].d, np: pads[p].np, mp: pads[p].mp }, null)) done++;
    }
    return done;
}
syncRack.local = 1;
// the same as a list of loads for loadStep ({p, s, keep}); why2 gets the reason per pad
function syncList(rack, why2) {
    var nc = at(rack).getcount("chains"), byNote = {}, c, p, ch, sm, out = [];
    for (c = 0; c < nc; c++) byNote[Number(get1(rack + " chains " + c, "in_note"))] = rack + " chains " + c;
    for (p = 0; p < NPADS; p++) {
        if (!pads[p].np) continue;
        ch = byNote[PADS[p].note] || ""; sm = ch ? padSimpler(ch, 0) : null;
        var has = sm && sm.p ? samplePath(sm.p) : "";
        if (has && samePath(has, pads[p].np)) continue;
        if (why2) why2.push(PADS[p].n + ": rack has \"" + has + "\", kit wants \"" + pads[p].np + "\"");
        out.push({ p: p, s: { f: pads[p].f, d: pads[p].d, np: pads[p].np, mp: pads[p].mp }, keep: 1 });
    }
    return out;
}
syncList.local = 1;
// the mutes shown on the pads, onto a Drum Rack
function putMutes(rack) {
    for (var p = 0; p < NPADS; p++) { var ch = padChain(rack, p, 0); if (ch) setIf(ch, "mute", pads[p].m ? 1 : 0); }
}
putMutes.local = 1;
// the Drum Rack of the kit in use, to change it: a kit that is still a copy gets its own Drum Rack now (the samples
// of the copy loaded once), and it plays from then on
function ownRack(h) {
    var T = topRack(h);
    if (!T) return null;
    if (!T.kits || curKit === playKit) return findRack(h);
    var t0 = Date.now(), rack = kitDrumRack(T, curKit);
    if (!rack) return null;
    var done = syncRack(rack, null, null);
    putMutes(rack);
    kitChains(T, curKit);
    dlog("kit " + "ABC".charAt(curKit) + " gets its own Drum Rack (was a copy of kit " + "ABC".charAt(playKit) + "): " + done + " pads, " + (Date.now() - t0) + " ms");
    playKit = curKit;
    if (mixReady) kitSig[curKit] = sigNow();
    store();
    return rack;
}
ownRack.local = 1;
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
// how long the steps of a change took (for kistje_debug.txt)
var prof = { load: 0, n: 0, max: 0, rest: 0, prep: 0, calls: 0 };
function load(simpler, chain, file, name) {
    var t = Date.now();
    at(simpler).call("replace_sample", file);
    var dt = Date.now() - t;
    prof.load += dt; prof.n++; prof.max = Math.max(prof.max, dt);
    t = Date.now();
    setIf(simpler, "playback_mode", 1);           // one-shot: the whole hit plays, like a drum pad should
    if (chain) at(chain).set("name", name);
    prof.rest += Date.now() - t;
}
load.local = 1;
// the Drum Rack to fill (made when the track has none); step.rack is set when it was made
function rackFor(step) {
    var h = home();
    if (!h) { status("Put KISTJE straight on a MIDI track (not inside a rack)."); return ""; }
    var T = topRack(h), rack;
    if (T && !T.kits) return T.p;                                     // a Drum Rack from before v1.13
    if (T) { rack = kitDrumRack(T, curKit); if (curKit === playKit) kitChains(T, curKit); return rack; }
    if (hasInstrument(h)) { status("This track already has an instrument. Put KISTJE on an empty MIDI track or on a track with a Drum Rack."); return ""; }
    var r = at(h.t).call("insert_device", "Instrument Rack", h.i + 1);
    T = { p: h.t + " devices " + (h.i + 1), i: h.i + 1, kits: 1 };
    if (clean(get1(T.p, "class_name") || "") !== "InstrumentGroupDevice") { status("Could not add the kit rack (KISTJE needs Live 12.4 or newer). Live said: " + r); return ""; }
    at(T.p).set("name", KITSRACK);
    rack = kitDrumRack(T, curKit);
    kitChains(T, curKit);
    if (!rack) { status("Could not add a Drum Rack (KISTJE needs Live 12.4 or newer)."); return ""; }
    if (step) step.rack = T.p;
    return rack;
}
rackFor.local = 1;
// put sample s ({f, d, np, mp}) on pad p; returns 1 when done. Remembers the old sample in step (for BACK).
function putOn(rack, p, s, step) {
    var ch = padChain(rack, p, 1), sm, old;
    if (!ch) return 0;
    sm = padSimpler(ch, 1);
    if (!sm) return 0;
    if (sm.other) { pads[p].o = 1; return 0; }
    pads[p].o = 0;
    old = { p: p, f: pads[p].f, d: pads[p].d, np: pads[p].np, mp: pads[p].mp, made: sm.made ? 1 : 0, chain: ch };
    if (!old.np && !sm.made) old.np = samplePath(sm.p);
    if (step) step.pads.push(old);
    load(sm.p, ch, s.np, s.f);
    pads[p].f = s.f; pads[p].d = s.d; pads[p].np = s.np; pads[p].mp = s.mp;
    fresh.push(p);
    var t = Date.now();
    if (mixReady) prepare(p, sm.p, ch);
    prof.prep += Date.now() - t;
    return 1;
}
putOn.local = 1;

// ------------------------------------------------------------------ changes wait for the next beat while Live plays
var pending = [];
var late = new Task(function () { dlog("no beat came in 1.5 s: going on"); beat(); });
var waitT0 = 0;
// NOW (the default): every change right away; BEAT: while Live plays, a change waits for the next beat
function later(fn, what) {
    if (loading) { afterLoad.push(fn); status(what + ": after the pads are loaded ..."); return; }
    if (kitOnBeat && Number(get1("live_set", "is_playing")) === 1) {
        if (!pending.length) waitT0 = Date.now();
        dlog(what + ": waits for the beat");
        pending.push(fn);
        outlet(8, 1);                  // the beat tick runs only while something waits for it
        status(what + " on the next beat ...");
        late.cancel();
        late.schedule(1500);           // in case no beat arrives (the transport clock stands still)
        return;
    }
    fn();
}
later.local = 1;
function beat() {
    if (!pending.length) { outlet(8, 0); return; }
    var list = pending;
    pending = [];
    dlog("the beat came after " + (Date.now() - waitT0) + " ms");
    late.cancel();
    outlet(8, 0);
    for (var i = 0; i < list.length; i++) list[i]();
}

// fill pads (list of pad numbers) with the sample chosen for each; choose(p, used) returns {f, d, np, mp} or null
function fill(list, what, choose) {
    if (!samplesReady()) return;
    var picks = [], used = [], nofit = [], k, s, j;
    // samples on pads that stay as they are may not come on a second pad
    for (j = 0; j < NPADS; j++) if (pads[j].np && list.indexOf(j) < 0) used.push(pads[j].np);
    for (k = 0; k < list.length; k++) {
        s = choose(list[k], used);
        // nothing new: say so only when nothing fits at all (a pad whose one sample is already on it stays quiet)
        if (!s) { if (!pads[list[k]].np || !candidates(list[k]).list.length) nofit.push(PADS[list[k]].n); continue; }
        picks.push({ p: list[k], s: s });
        used.push(s.np);
    }
    if (!picks.length) {
        status("No pad changed." + (nofit.length ? " Nothing in " + sourceName() + " fits " + nofit.join(", ") + "." : ""));
        show();
        return;
    }
    later(function () {
        var t0 = Date.now(), n0 = apiN;
        prof = { load: 0, n: 0, max: 0, rest: 0, prep: 0 };
        var h0 = home(), T0 = h0 ? topRack(h0) : null, copyOf = T0 && T0.kits && curKit !== playKit ? playKit : -1;
        var step = { pads: [], rack: "" }, rack = rackFor(step);
        if (!rack) return;
        why = "";
        // a kit that was still a copy: its own Drum Rack gets the new samples and the copy's other samples; the copy
        // plays on until all are in (only the new samples can be undone)
        var job = picks.slice(0);
        if (copyOf >= 0) {
            var mine = [], k2;
            for (k2 = 0; k2 < picks.length; k2++) mine.push(picks[k2].p);
            var nc = at(rack).getcount("chains"), byNote = {}, c2, p2;
            for (c2 = 0; c2 < nc; c2++) byNote[Number(get1(rack + " chains " + c2, "in_note"))] = rack + " chains " + c2;
            for (p2 = 0; p2 < NPADS; p2++) {
                if (!pads[p2].np || mine.indexOf(p2) >= 0) continue;
                var ch2 = byNote[PADS[p2].note] || "", sm2 = ch2 ? padSimpler(ch2, 0) : null, has2 = sm2 && sm2.p ? samplePath(sm2.p) : "";
                if (has2 && samePath(has2, pads[p2].np)) continue;
                job.push({ p: p2, s: { f: pads[p2].f, d: pads[p2].d, np: pads[p2].np, mp: pads[p2].mp }, keep: 1 });
            }
            step.copyOf = copyOf;
        }
        // one pad at a time (Live takes about a second for each sample): Live stays free in between and each pad
        // plays its new sample as soon as it is in; MAKE KIT, BACK and other changes wait until all are in
        loading = { picks: job, j: 0, step: step, rack: rack, done: 0, others: [], what: what, nofit: nofit, t0: t0, n0: n0, t1: Date.now(), copyOf: copyOf };
        listenStart();
        loadStep();
    }, what);
}
fill.local = 1;
var loading = null, afterLoad = [];
var loadTask = new Task(function () { loadStep(); });
function loadStep() {
    var J = loading;
    if (!J) return;
    if (J.j < J.picks.length) {
        var pk = J.picks[J.j++];
        if (putOn(J.rack, pk.p, pk.s, pk.keep ? null : J.step)) { if (!pk.keep || J.count) J.done++; }
        else if (pads[pk.p].o) J.others.push(PADS[pk.p].n);
        if (J.picks.length > 1) status(J.what + ": " + J.j + " of " + J.picks.length + " pads ...");
        show();
        loadTask.schedule(J.picks.length > 1 ? 30 : 0);
        return;
    }
    loading = null;
    listenEnd();
    if (J.fin) J.fin(J); else loaded(J);
    // what waited for the loading (a kit switch, another RND ...)
    while (afterLoad.length && !loading) afterLoad.shift()();
}
loadStep.local = 1;
function loaded(J) {
    var step = J.step, done = J.done, others = J.others, what = J.what, nofit = J.nofit, t0 = J.t0, n0 = J.n0, t1 = J.t1;
    if (done || step.rack) { undo.push(step); if (undo.length > 20) undo.shift(); }
    var firstKit = !!step.rack;
    if (J.copyOf >= 0) {                // the kit was a copy: now its own Drum Rack is complete and plays
        var hh = home(), TT = hh ? topRack(hh) : null;
        if (TT) { putMutes(J.rack); kitChains(TT, curKit); }
        playKit = curKit;
        if (mixReady) kitSig[curKit] = sigNow();
        dlog("kit " + "ABC".charAt(curKit) + " now has its own Drum Rack (was a copy of kit " + "ABC".charAt(J.copyOf) + ")");
    }
    store();
    var m = done ? (what + ": " + done + (done === 1 ? " pad" : " pads") + " new.") : "No pad changed." + (why ? " (" + why + ")" : "");
    if (nofit.length) m += " Nothing in " + sourceName() + " fits " + nofit.join(", ") + ": left as it was.";
    if (others.length) m += " " + others.join(", ") + " has its own instrument: left alone.";
    if (why) post("KISTJE:", why, "\n");
    if (firstKit && done) {
        if (applyBus()) m += " KIT SOUND " + KITSOUNDS[kitSound] + " is on the kit.";
        var b = makeBeat(1);
        if (b) m += " A starter beat is in the clip \"" + b + "\".";
    }
    if (done && !firstKit) m += " BACK undoes this.";
    dlog(what + ", kit " + "ABC".charAt(curKit) + ": " + done + " pads in " + (Date.now() - t0) + " ms, " + (apiN - n0) + " Live calls" +
         " (finding the rack " + (t1 - t0) + " ms; replace_sample " + prof.load + " ms for " + prof.n + ", the slowest " + prof.max +
         " ms; one-shot + name " + prof.rest + " ms; MIX READY " + prof.prep + " ms)");
    status(m);
    show();
}
loaded.local = 1;
function sourceName() { return fromHearts ? "your favourites" : "\"" + folder.name + "\""; }
sourceName.local = 1;

// ------------------------------------------------------------------ listening to samples
// A sample is loaded into the buffer~ "kistje_ana" and measured: loudness of the hit, brightness (how often the
// wave crosses zero), how fast it dies away, its length, and (for low sounds) its pitch.
var feats = {};                     // mp -> {loud, zcr, dec, len, f0} (or null when it could not be read)
var anaQ = [], anaJob = null, anaT0 = 0, anaBuf = null;
var anaTask = new Task(function () { anaPoll(); });
// what was measured is kept in kistje_measured.txt next to the device, so a sample is listened to only once, also
// after Live restarts (the newest MEASURED_MAX samples; "m1" = the way of measuring, a new way starts afresh)
var MEASURED_MAX = 8000, measuredRead = 0, measuredNew = 0, measuredOrder = [];
var saveTask = new Task(function () { writeMeasured(); });
function measuredFile() { var d = deviceDir(); return d ? d + "/kistje_measured.txt" : ""; }
measuredFile.local = 1;
function readMeasured() {
    measuredRead = 1;
    var fn = measuredFile(), f, w;
    if (!fn) return;
    try {
        f = new File(fn, "read");
        if (!f.isopen) return;
        while (f.position < f.eof) {
            w = String(f.readline(4096) || "").replace(/[\r\n]+$/, "").split("\t");
            if (w.length === 7 && w[0] === "m1" && feats[w[1]] === undefined) {
                feats[w[1]] = { loud: Number(w[2]), zcr: Number(w[3]), dec: Number(w[4]), len: Number(w[5]), f0: Number(w[6]) };
                measuredOrder.push(w[1]);
            }
        }
        f.close();
    } catch (e) { }
}
readMeasured.local = 1;
function writeMeasured() {
    var fn = measuredFile(), f, i, k, r = function (x) { return Math.round(x * 1000) / 1000; };
    if (!fn || !measuredNew) return;
    measuredNew = 0;
    if (measuredOrder.length > MEASURED_MAX) measuredOrder = measuredOrder.slice(measuredOrder.length - MEASURED_MAX);
    try {
        f = new File(fn, "write", "TEXT");
        if (!f.isopen) return;
        f.eof = 0;
        for (i = 0; i < measuredOrder.length; i++) {
            k = feats[measuredOrder[i]];
            if (k) f.writeline(["m1", measuredOrder[i], r(k.loud), Math.round(k.zcr), r(k.dec), r(k.len), r(k.f0)].join("\t"));
        }
        f.close();
    } catch (e) { }
}
writeMeasured.local = 1;
function analyze(mp, cb, np) {
    if (!measuredRead) readMeasured();
    if (feats[mp] !== undefined) { cb(feats[mp]); return; }
    if (hByMp[mp]) { hByMp[mp].cbs.push(cb); return; }
    if (helper && !np) np = nativeOfMp(mp);
    if (helper && np) {
        var id = ++hId, j = { mp: mp, cbs: [cb] };
        hMark();                        // before the job counts as open (the clock starts when the helper was free)
        hJobs[id] = j;
        hByMp[mp] = j;
        outlet(10, "measure", id, hEnc(np));
        return;
    }
    anaQ.push({ mp: mp, cb: cb });
    if (!anaJob) anaNext();
}
analyze.local = 1;
function anaNext() {
    anaJob = anaQ.shift() || null;
    if (!anaJob) return;
    if (feats[anaJob.mp] !== undefined) { var j = anaJob; anaJob = null; j.cb(feats[j.mp]); anaNext(); return; }
    // the poll is a spare: buffer~ says when the file is read (anadone)
    anaT0 = Date.now();
    anaTask.cancel();
    anaTask.schedule(10);
    try {
        if (!anaBuf) anaBuf = new Buffer("kistje_ana");
        anaBuf.send("sizeinsamps", 0);
        anaBuf.send("replace", anaJob.mp);
    } catch (e) { }
}
anaNext.local = 1;
function anaPoll() {
    if (!anaJob) return;
    var n = 0;
    try { n = anaBuf ? Number(anaBuf.framecount()) : 0; } catch (e) { n = 0; }
    if (n <= 0 && Date.now() - anaT0 < 2000) { anaTask.schedule(20); return; }
    var f = null;
    try { if (n > 0) f = measure(anaBuf, n, sampleRateOf(anaJob.mp)); } catch (e) { f = null; }
    feats[anaJob.mp] = f;
    if (f) { measuredOrder.push(anaJob.mp); measuredNew++; saveTask.cancel(); saveTask.schedule(3000); }
    var j = anaJob;
    anaJob = null;
    j.cb(f);
    anaNext();
}
anaPoll.local = 1;
// buffer~ kistje_ana has read its file: measure it now instead of at the next poll
function anadone() { if (anaJob) { anaTask.cancel(); anaTask.schedule(1); } }

// ------------------------------------------------------------------ the helper (kj_helper.js in node.script)
// It says h_ready when it runs. KISTJE then sends it the samples to listen to (all at once; it measures several at
// the same time), the folder to look through and the WAV to mix. When it cannot read a file (mp3, flac, ...) KISTJE
// listens to that one itself; when it stops answering, KISTJE does everything itself again.
var helper = 0, hId = 0, hJobs = {}, hByMp = {}, hLast = 0;
var hWatch = new Task(function () { helperWatch(); });
function hEnc(s) { return encodeURIComponent(String(s)); }
hEnc.local = 1;
function hDec(s) { try { return decodeURIComponent(String(s)); } catch (e) { return String(s); } }
hDec.local = 1;
function helperBusy() {
    for (var k in hJobs) if (hJobs.hasOwnProperty(k)) return 1;
    return scanning || (wavJob && wavJob.hid) ? 1 : 0;
}
helperBusy.local = 1;
// before each message to the helper: start the clock when it had nothing to do
var hT0 = 0;
function hMark() {
    if (!helperBusy()) { hLast = Date.now(); hT0 = hLast; }
    hWatch.cancel();
    hWatch.schedule(1000);
}
hMark.local = 1;
function helperWatch() {
    if (!helperBusy()) return;
    if (Date.now() - hLast < 8000) { hWatch.schedule(1000); return; }
    helperDown();
}
helperWatch.local = 1;
// no answer for 8 s: KISTJE takes over what was still open
function helperDown() {
    dlog("helper: no answer for 8 s, KISTJE listens itself");
    helper = 0;
    var k, i, j;
    for (k in hJobs) if (hJobs.hasOwnProperty(k)) { j = hJobs[k]; for (i = 0; i < j.cbs.length; i++) anaQ.push({ mp: j.mp, cb: j.cbs[i] }); }
    hJobs = {};
    hByMp = {};
    if (scanning) { scanning = 0; scan(); afterScan(scanTell); }
    if (wavJob && wavJob.hid) { wavJob.hid = 0; wavNext(); }
    if (anaQ.length && !anaJob) anaNext();
}
helperDown.local = 1;
function h_ready() {
    var was = helper;
    helper = 1;
    hLast = Date.now();
    if (!was && ready && folder.mp && !pool.length && !scanning) scanStart(0);
}
function h_feat(id, loud, zcr, dec, len, f0) {
    hLast = Date.now();
    var j = hJobs[id], i;
    if (!j) return;
    delete hJobs[id];
    delete hByMp[j.mp];
    var f = { loud: Number(loud), zcr: Number(zcr), dec: Number(dec), len: Number(len), f0: Number(f0) };
    feats[j.mp] = f;
    measuredOrder.push(j.mp);
    measuredNew++;
    saveTask.cancel();
    saveTask.schedule(3000);
    if (!helperBusy()) dlog("helper: all answers in after " + (Date.now() - hT0) + " ms");
    for (i = 0; i < j.cbs.length; i++) j.cbs[i](f);
}
// the helper cannot read this file: listen to it the old way
function h_nofeat(id) {
    hLast = Date.now();
    var j = hJobs[id], i;
    if (!j) return;
    delete hJobs[id];
    delete hByMp[j.mp];
    for (i = 0; i < j.cbs.length; i++) anaQ.push({ mp: j.mp, cb: j.cbs[i] });
    if (!anaJob) anaNext();
}
// a sample in the folder the helper looks through (rel, ...) and the end of the list
var scanning = 0, scanId = 0, scanAcc = [], scanTell = 0, scanMp = "";
function scanStart(tell) {
    if (!helper || !folder.np) return 0;
    hMark();
    scanning = 1;
    scanTell = tell;
    scanAcc = [];
    scanMp = folder.mp;
    pool = [];
    scanId++;
    outlet(10, "scan", scanId, hEnc(folder.np), MAXFILES, MAXDEPTH, MAXDIRS);
    return 1;
}
scanStart.local = 1;
function h_files(id) {
    hLast = Date.now();
    if (Number(id) !== scanId || !scanning) return;
    var a = arrayfromargs(arguments), i;
    for (i = 1; i < a.length; i++) scanAcc.push(hDec(a[i]));
}
function h_scandone(id, full) {
    hLast = Date.now();
    if (Number(id) !== scanId || !scanning) return;
    scanning = 0;
    if (scanMp !== folder.mp) { scanAcc = []; return; }
    pool = [];
    for (var i = 0; i < scanAcc.length; i++) pool.push({ rel: scanAcc[i], sc: scores(scanAcc[i]) });
    scanAcc = [];
    scanFull = Number(full) ? 1 : 0;
    pool.sort(function (a, b) { return a.rel < b.rel ? -1 : (a.rel > b.rel ? 1 : 0); });
    afterScan(scanTell);
}
// the WAV is written by the helper / could not be made there (then KISTJE mixes it itself)
function h_wavdone(id) {
    hLast = Date.now();
    var J = wavJob;
    if (!J || J.hid !== Number(id)) return;
    wavJob = null;
    var where = putWav(J.file.np, J.name);
    status("WAV: \"" + J.file.name + "\" is saved in " + J.file.where + (where ? " and is on the track \"" + where + "\"." : ". Drag it onto an audio track."));
}
function h_wavfail(id) {
    hLast = Date.now();
    var J = wavJob;
    if (!J || J.hid !== Number(id)) return;
    J.hid = 0;
    wavNext();
}
// the native path of a sample in the folder in use ("" when it is elsewhere)
function nativeOfMp(mp) {
    var r = folder.mp + "/", p;
    for (p = 0; p < NPADS; p++) if (pads[p].mp === mp && pads[p].np) return pads[p].np;
    return folder.np && String(mp).indexOf(r) === 0 ? nativeOf(String(mp).substr(r.length)) : "";
}
nativeOfMp.local = 1;
// the sample rate from the file header (wav and aiff); 44100 when it cannot be read
function sampleRateOf(mp) {
    var sr = 44100, f, b;
    try {
        f = new File(mp, "read");
        if (!f.isopen) return sr;
        b = f.readbytes(Math.min(Number(f.eof) || 0, 8192));
        f.close();
    } catch (e) { return sr; }
    if (!b || b.length < 12) return sr;
    var tag = function (o) { return String.fromCharCode(b[o], b[o + 1], b[o + 2], b[o + 3]); };
    var le = function (o) { return (b[o] | (b[o + 1] << 8) | (b[o + 2] << 16)) + b[o + 3] * 16777216; };
    var be = function (o) { return b[o] * 16777216 + ((b[o + 1] << 16) | (b[o + 2] << 8) | b[o + 3]); };
    var o = 12;
    if (tag(0) === "RIFF") {
        while (o + 8 <= b.length) {
            if (tag(o) === "fmt ") return le(o + 12) || sr;
            o += 8 + le(o + 4) + (le(o + 4) & 1);
        }
    } else if (tag(0) === "FORM") {
        while (o + 8 <= b.length) {
            if (tag(o) === "COMM") {
                // 80-bit float: exponent, then the top 32 bits of the mantissa are enough
                var e = ((b[o + 16] & 0x7f) << 8 | b[o + 17]) - 16383, m = be(o + 18);
                var v = m * Math.pow(2, e - 31);
                return v > 1000 ? Math.round(v) : sr;
            }
            o += 8 + be(o + 4) + (be(o + 4) & 1);
        }
    }
    return sr;
}
sampleRateOf.local = 1;
function measure(buf, frames, sr) {
    var n = Math.min(frames, Math.round(sr * 1.5)), x = buf.peek(1, 0, n), i, a, pk = 0, ch = 1;
    try { ch = Number(buf.channelcount()); } catch (e) { ch = 1; }
    if (ch > 1) { var y = buf.peek(2, 0, n); for (i = 0; i < n; i++) x[i] = (x[i] + y[i]) / 2; }
    for (i = 0; i < n; i++) pk = Math.max(pk, Math.abs(x[i]));
    if (pk <= 0) return { loud: -90, zcr: 0, dec: 0, len: frames / sr, f0: 0 };
    for (a = 0; a < n && Math.abs(x[a]) < pk * 0.1; a++) { }
    var w1 = Math.round(sr * 0.15), e1 = Math.min(n, a + w1), e2 = Math.min(n, a + Math.round(sr * 0.6));
    var s1 = 0, s2 = 0, z = 0;
    for (i = a; i < e1; i++) { s1 += x[i] * x[i]; if (i > a && (x[i] >= 0) !== (x[i - 1] >= 0)) z++; }
    for (i = e1; i < e2; i++) s2 += x[i] * x[i];
    var r1 = Math.sqrt(s1 / Math.max(1, e1 - a)), r2 = e2 > e1 ? Math.sqrt(s2 / (e2 - e1)) : 0;
    return { loud: 20 * Math.log(r1 + 1e-9) / Math.LN10, zcr: z / Math.max(1e-3, (e1 - a) / sr),
             dec: r1 > 0 ? r2 / r1 : 0, len: frames / sr, f0: pitchOf(x, a, n, sr) };
}
measure.local = 1;
// the pitch of a low sound (35-400 Hz), by autocorrelation a little after the hit; 0 when unclear
function pitchOf(x, a, n, sr) {
    var st = a + Math.round(sr * 0.03), len = Math.round(sr * 0.12), D = 4, y = [], i, k;
    if (st + len > n) { st = a; len = Math.min(len, n - a); }
    for (i = 0; i + D <= len; i += D) y.push(x[st + i]);
    var m = y.length, lo = Math.floor(sr / D / 400), hi = Math.min(Math.floor(sr / D / 35), m - 2), best = 0, bk = 0, e0 = 0;
    for (i = 0; i < m; i++) e0 += y[i] * y[i];
    if (e0 <= 0 || hi <= lo) return 0;
    for (k = lo; k <= hi; k++) {
        var s = 0;
        for (i = 0; i + k < m; i++) s += y[i] * y[i + k];
        s /= e0 * (m - k) / m;
        if (s > best) { best = s; bk = k; }
    }
    return best > 0.5 && bk > 0 ? sr / D / bk : 0;
}
pitchOf.local = 1;
// how different two samples sound (0 = the same)
function distance(a, b) {
    if (!a || !b) return 99;
    var dz = (Math.log(a.zcr + 50) - Math.log(b.zcr + 50)) / 0.7;
    var dd = (a.dec - b.dec) / 0.25;
    var dl = (Math.log(a.len + 0.05) - Math.log(b.len + 0.05)) / 0.8;
    var df = (a.f0 && b.f0) ? (Math.log(a.f0) - Math.log(b.f0)) / 0.5 : 0;
    return Math.sqrt(dz * dz + dd * dd + dl * dl + df * df);
}
distance.local = 1;

// ------------------------------------------------------------------ MIX READY
// every pad about equally loud (the sample's own gain), the kick tuned to the key of the Set, hats choke each other
var TARGET = -14;                   // dB, loudness of the hit
var GAIN_DB = [-24, -18, -12, -6, -3, 0, 3, 6, 12, 18, 24];
var GAIN_V = [0.1426, 0.1875, 0.2383, 0.3008, 0.3428, 0.4, 0.4746, 0.5498, 0.6992, 0.8496, 1];
function gainValue(db) {
    db = Math.max(-24, Math.min(24, db));
    for (var i = 1; i < GAIN_DB.length; i++)
        if (db <= GAIN_DB[i]) return GAIN_V[i - 1] + (GAIN_V[i] - GAIN_V[i - 1]) * (db - GAIN_DB[i - 1]) / (GAIN_DB[i] - GAIN_DB[i - 1]);
    return 1;
}
gainValue.local = 1;
function param(dev, name) { return findParam(dev, new RegExp("^" + name + "$")); }
param.local = 1;
function keyRoot() {
    var r = get1("live_set", "root_note");
    return r === null ? 0 : ((Number(r) % 12) + 12) % 12;
}
keyRoot.local = 1;
// ------------------------------------------------------------------ GENRE
// Per genre: which pads have their low end cut and from where, how long each sound rings, the tempo, the swing and
// the compressor on the drums. Kick and snare carry the beat and are the loudest, hats and percussion sit below them;
// tails are counted in beats, so at any tempo a sound is gone before the next hit.
var GENRES = ["ANY", "TECHNO", "HOUSE", "HIP HOP", "TRAP", "DUB TECHNO", "DRUM & BASS", "LO-FI",
              "TECH HOUSE", "MELODIC TECHNO", "MELODIC HOUSE", "DEEP HOUSE", "AFRO HOUSE", "TRANCE", "INDIE DANCE", "BREAKS"];
//            pads:      KICK  RIM  SNARE CLAP CLHAT PERC OPHAT CYM   SHAKER PERC2 TOPHAT TOM
// dB below the kick (sample loudness + Simpler volume + track volume)
var LEVEL =             [0,    -15, -12,  -12.5, -17, -16,  -14,  -15,  -20,   -14.5, -18,   -8];
// low cut in Hz for the genres without a LOWCUT row (x GEN.hp)
var HIPASS =            [30,   420, 200,  330, 2500, 500, 900,  1500, 1500,  500,  2500,  100];
var ZCR =               [0,    3500, 7400, 5500, 16800, 1900, 17000, 16000, 14000, 3000, 16800, 1500];  // how bright each pad usually is
// low cut in Hz per genre and pad (TOP HAT = CL HAT). The kick keeps 30 Hz: a kit's kick needs its own low end.
// null = no row (HIPASS x GEN.hp).
var LOWCUT = [
    [30, 379, 206, 317, 1377, 367, 843, 1161, 1704, 530, 1377, 106],    // any
    [30, 379, 147, 250, 958, 310, 861, 1246, 1704, 530, 958, 155],    // techno
    [30, 379, 206, 599, 3560, 464, 516, 1161, 1704, 530, 3560, 106],    // house
    null, null,                                    // hip hop, trap
    [30, 379, 206, 317, 2782, 367, 843, 1161, 1704, 530, 2782, 106],    // dub techno
    null, null,                                    // drum & bass, lo-fi
    [30, 379, 206, 391, 597, 237, 899, 574, 1704, 1025, 597, 106],     // tech house
    [30, 284, 200, 284, 1136, 295, 530, 667, 1798, 367, 1136, 76],     // melodic techno
    [30, 464, 195, 352, 1406, 474, 1000, 1000, 1408, 495, 1406, 52],   // melodic house
    [30, 379, 206, 317, 599, 359, 843, 1161, 1704, 530, 599, 106],    // deep house
    [30, 323, 215, 272, 1832, 464, 843, 1237, 2396, 909, 1832, 111],    // afro house
    [30, 379, 206, 391, 1598, 548, 1112, 1161, 1704, 530, 1598, 106],   // trance
    [30, 379, 206, 317, 2848, 488, 817, 1161, 4000, 530, 2848, 106],    // indie dance
    [30, 379, 153, 317, 1573, 318, 843, 1161, 1704, 530, 1573, 106]     // breaks
];
var GEN = [
    // ks = KIT SOUND it suggests, tail = beats each pad may ring (at the genre's tempo; percussion at most 1 beat, the
    // afro clap at most 1.2), hp = low cut x (genres without LOWCUT), kf0 / klen = the kick it likes (pitch in Hz,
    // length in s), br = brighter (>1) or darker (<1) than usual
    { ks: 1, tail: [0.8, 0.56, 0.8, 0.77, 0.52, 0.77, 0.79, 2.07, 0.63, 1, 0.52, 0.98],     hp: 1.0, kf0: 0,  klen: 0,    br: 1.0 },  // any
    { ks: 2, tail: [1.05, 0.62, 1.09, 0.71, 0.83, 1.0, 0.71, 1.85, 0.7, 0.22, 0.83, 1],    hp: 1.0, kf0: 47, klen: 0.46, br: 1.0 },  // techno
    { ks: 1, tail: [0.77, 0.57, 0.74, 0.99, 0.47, 0.87, 0.78, 1.81, 0.64, 1, 0.47, 0.99],   hp: 1.0, kf0: 50, klen: 0.37, br: 0.95 },  // house
    { ks: 3, tail: [1, 0.5, 1, 1, 0.25, 0.75, 1, 4, 0.5, 0.75, 0.25, 1],                  hp: 0.5, kf0: 58, klen: 0.5,  br: 0.75 }, // hip hop
    { ks: 2, tail: [2, 0.5, 0.75, 0.75, 0.25, 0.5, 0.75, 3, 0.5, 0.5, 0.25, 1],          hp: 0.6, kf0: 45, klen: 1.2,  br: 1.2 },  // trap
    { ks: 2, tail: [0.61, 0.55, 0.77, 0.75, 0.42, 0.63, 0.77, 2.01, 0.62, 0.98, 0.42, 0.96],   hp: 1.0, kf0: 46, klen: 0.31, br: 0.95 },  // dub techno
    { ks: 2, tail: [0.5, 0.25, 0.75, 0.5, 0.25, 0.5, 0.5, 3, 0.25, 0.5, 0.25, 0.5],         hp: 0.8, kf0: 60, klen: 0.3,  br: 1.2 },  // drum & bass
    { ks: 3, tail: [1, 0.5, 1, 1, 0.25, 0.75, 1, 3, 0.5, 0.75, 0.25, 1],                  hp: 0.4, kf0: 55, klen: 0.4,  br: 0.6 },  // lo-fi
    { ks: 2, tail: [0.78, 0.57, 0.92, 0.96, 0.59, 0.72, 0.8, 2.52, 0.26, 1, 0.59, 1],    hp: 1.0, kf0: 51, klen: 0.44, br: 0.9 },  // tech house
    { ks: 2, tail: [0.77, 0.52, 0.74, 0.65, 0.47, 0.52, 0.68, 1.32, 0.37, 1, 0.47, 0.99],   hp: 1.0, kf0: 46, klen: 0.37, br: 1.0 }, // melodic techno
    { ks: 1, tail: [0.72, 0.51, 0.86, 0.71, 0.5, 0.76, 0.61, 2.93, 0.65, 0.99, 0.5, 0.74],    hp: 1.0, kf0: 44, klen: 0.33, br: 1.0 }, // melodic house
    { ks: 2, tail: [0.8, 0.56, 0.8, 0.55, 0.5, 0.7, 0.79, 2.07, 0.58, 1, 0.5, 0.98],       hp: 1.0, kf0: 49, klen: 0.36, br: 1.1 }, // deep house
    { ks: 2, tail: [0.98, 0.88, 0.52, 1.2, 0.97, 1.0, 1.56, 2.94, 1, 0.74, 0.97, 0.99],     hp: 1.0, kf0: 46, klen: 0.43, br: 1.0 }, // afro house
    { ks: 2, tail: [0.95, 0.62, 0.94, 1.0, 0.51, 0.77, 0.98, 2.21, 0.7, 1, 0.51, 0.82],    hp: 1.0, kf0: 51, klen: 0.25, br: 1.0 },  // trance
    { ks: 1, tail: [0.76, 0.57, 0.97, 0.66, 0.52, 0.44, 0.92, 1.57, 1, 1, 0.52, 1],   hp: 1.0, kf0: 47, klen: 0.36, br: 1.1 },  // indie dance
    { ks: 2, tail: [0.87, 0.57, 1.05, 0.79, 0.59, 0.8, 0.8, 2.1, 0.64, 1, 0.59, 1],      hp: 0.9, kf0: 46.5, klen: 0.42, br: 0.9 }   // breaks
];
// the glue compressor on the drums per genre: threshold (dB), attack (ms), release (s), makeup (dB), ratio r (4:1 when
// not given). null = the KIT SOUND's own settings. KISTJE uses the attack and release as they are; the threshold only
// says how hard a genre presses, see genreGlue().
var GLUE = [
    { th: -15, att: 3, rel: 0.1, mk: 1 },          // any
    { th: -15, att: 3, rel: 0.4, mk: 1 },          // techno
    { th: -20, att: 3, rel: 0.1, mk: 3, r: 2 },    // house (2:1)
    null, null,                                    // hip hop, trap
    { th: -15, att: 3, rel: 0.4, mk: 1 },          // dub techno (like techno)
    null, null,                                    // drum & bass, lo-fi
    { th: -16, att: 1, rel: 0.1, mk: 0 },          // tech house
    { th: -16, att: 1, rel: 0.6, mk: 1.5 },        // melodic techno
    { th: -15, att: 3, rel: 0.2, mk: 1 },          // melodic house
    { th: -15, att: 3, rel: 0.1, mk: 1 },          // deep house (like all together)
    { th: -13, att: 30, rel: 0.4, mk: 0.5 },       // afro house
    { th: -17, att: 30, rel: 0.1, mk: 1.5 },       // trance
    { th: -12, att: 30, rel: 0.1, mk: 0.5 },       // indie dance
    { th: -15, att: 30, rel: 0.1, mk: 0 }          // breaks
];
var genre = 0, genreSeen = 0;
// how well a sample fits pad p in this genre (0 = perfect, higher = worse)
function genreScore(p, f) {
    var G = GEN[genre];
    if (!f) return 50;
    if (p === 0) {
        var a = f.f0 > 0 ? Math.abs(Math.log(f.f0 / G.kf0)) / 0.25 : 1.5;
        return a + Math.abs(Math.log((f.len + 0.02) / G.klen)) / 0.7;
    }
    return Math.abs(Math.log((f.zcr + 50) / (ZCR[p] * G.br))) / 0.6;
}
genreScore.local = 1;
function tempo() { var t = Number(get1("live_set", "tempo")); return t > 20 ? t : 120; }
tempo.local = 1;

// ------------------------------------------------------------------ setting Live's knobs by what they show
// Live's knobs have their own inner scale; KISTJE looks for the value that SHOWS what it wants ("120 Hz", "35 %")
function shownNumber(str) {
    var m = /(-?inf|-?[\d.]+)\s*(kHz|Hz|ms|s|%|dB)?/i.exec(String(str));
    if (!m) return NaN;
    if (/inf/i.test(m[1])) return m[1].charAt(0) === "-" ? -1e9 : 1e9;
    var v = Number(m[1]), u = (m[2] || "").toLowerCase();
    if (u === "khz" || u === "s") v *= 1000;
    return v;
}
shownNumber.local = 1;
function shown(par, v) {
    var r = at(par).call("str_for_value", v);
    return r instanceof Array ? r.join(" ") : String(r);
}
shown.local = 1;
function nameOf(path) { var r = at(path).get("name"); return r ? clean(r.join(" ")) : ""; }
nameOf.local = 1;
// the parameter of device dev whose name matches re ("" when it has none)
// where a knob sits is the same in every device of a kind, so it is looked up by name once (per kind) and remembered
var knobAt = {}, knobRange = {};
function findParam(dev, re, cls) {
    if (cls === undefined) cls = clean(get1(dev, "class_name") || "");
    var key = cls + "|" + re.source, i, n;
    if (cls && knobAt[key] !== undefined) return knobAt[key] < 0 ? "" : dev + " parameters " + knobAt[key];
    n = at(dev).getcount("parameters");
    for (i = 0; i < n && !re.test(nameOf(dev + " parameters " + i)); i++) { }
    if (cls) knobAt[key] = i < n ? i : -1;
    return i < n ? dev + " parameters " + i : "";
}
findParam.local = 1;
var solved = {}, itemAt = {};
// set: {show: number} = the value that shows it; {x: 0..1} = that far along; {item: re} = the choice whose text
// matches; {raw: v} = that value. A knob that already has the value is left alone (every change Live makes is a step
// in its undo list and a redraw), and what a value shows is worked out once per kind of device.
function setParam(dev, re, how) {
    var cls = clean(get1(dev, "class_name") || ""), par = findParam(dev, re, cls);
    if (!par) return 0;
    var rk = cls + "|" + re.source, rg = knobRange[rk];
    if (!rg) knobRange[rk] = rg = [Number(at(par).get("min")), Number(at(par).get("max"))];
    var lo = rg[0], hi = rg[1], v;
    if (how.raw !== undefined) v = how.raw;
    else if (how.x !== undefined) v = lo + (hi - lo) * Math.max(0, Math.min(1, how.x));
    else if (how.item) {
        var ik = rk + "|" + how.item.source;
        if (itemAt[ik] === undefined) {
            itemAt[ik] = -1;
            for (var k = Math.round(lo); k <= Math.round(hi) && k - lo < 40; k++) if (how.item.test(shown(par, k))) { itemAt[ik] = k; break; }
        }
        if (itemAt[ik] < 0) return 0;
        v = itemAt[ik];
    } else {
        var key = rk + "|" + Math.round(how.show * 100);
        if (solved[key] === undefined) {
            var a = lo, b = hi, up = shownNumber(shown(par, hi)) >= shownNumber(shown(par, lo)), it, mid;
            for (it = 0; it < 26; it++) {
                mid = (a + b) / 2;
                if ((shownNumber(shown(par, mid)) < how.show) === up) a = mid; else b = mid;
            }
            solved[key] = (a + b) / 2;
        }
        v = solved[key];
    }
    v = Math.max(lo, Math.min(hi, v));
    if (Math.abs(Number(get1(par, "value")) - v) > Math.abs(hi - lo) * 1e-6) at(par).set("value", v);
    return 1;
}
setParam.local = 1;

// ------------------------------------------------------------------ MIX READY (per pad)
// gain to a set level per pad (kick loudest), the kick tuned to the key of the Set, low end cut, tail cut to the
// genre's length in beats, hats choke each other. AS IS puts it all back.
// set a property only when it is not already that (each change is an undo step and a redraw in Live)
function setIf(path, prop, v) { if (Math.abs(Number(get1(path, prop)) - v) > 1e-9) at(path).set(prop, v); }
setIf.local = 1;
function prepare(p, simpler, chain) {
    var mp = pads[p].mp;
    if (p === 4 || p === 6) setIf(chain, "choke_group", mixReady ? 1 : 0);
    if (!mp) return;
    analyze(mp, function (f) {
        if (!f || pads[p].mp !== mp) return;
        if (!at(simpler).id) return;
        var G = GEN[genre];
        var g = mixReady ? Math.max(-24, Math.min(24, TARGET + LEVEL[p] - f.loud)) : 0;
        // Simpler's own Gain knob (shows dB); the sample's gain when this Simpler has none
        if (!setParam(simpler, /^gain$/i, { show: g }) && at(simpler + " sample").id) setIf(simpler + " sample", "gain", gainValue(g));
        if (p === 0) {
            var tp = param(simpler, "Transpose"), st = 0;
            if (mixReady && f.f0 > 0) {
                var midi = 69 + 12 * Math.log(f.f0 / 440) / Math.LN2;
                st = ((keyRoot() - Math.round(midi)) % 12 + 12) % 12;
                if (st > 6) st -= 12;
            }
            if (tp) setIf(tp, "value", st);
        }
        // low end cut (Simpler's own filter, high pass)
        var hz = LOWCUT[genre] ? LOWCUT[genre][p] : HIPASS[p] * G.hp;
        if (mixReady && hz > 0) {
            setParam(simpler, /^f on$/i, { raw: 1 });
            if (!setParam(simpler, /^filter type$/i, { item: /^high/i })) setParam(simpler, /^filter type \(legacy\)$/i, { item: /^h/i });
            setParam(simpler, /^filter freq$/i, { show: hz });
        } else setParam(simpler, /^f on$/i, { raw: 0 });
        // tail: a number of beats at the tempo of the Set; the end of the sample fades out (no click)
        var ms = G.tail[p] * 60000 / tempo(), lenMs = f.len * 1000;
        // the sample's own start and end markers (in sample frames; Simpler has no Start / End knob) and a Fade Out
        var smp = at(simpler + " sample").id ? simpler + " sample" : "", frames = smp ? Number(get1(smp, "length")) || 0 : 0;
        if (mixReady && lenMs > ms * 1.15) {
            if (frames > 0) {
                setIf(smp, "start_marker", 0);
                setIf(smp, "end_marker", Math.max(64, Math.round(frames * Math.min(1, ms / lenMs))));
            }
            setParam(simpler, /^fade out$/i, { show: Math.max(5, ms * 0.35) });
        } else {
            if (frames > 0) setIf(smp, "end_marker", frames);
            setParam(simpler, /^fade out$/i, { x: 0 });
        }
        // the KIT SOUND glue follows how loud the kit is
        if (kitSound) { busTask.cancel(); busTask.schedule(300); }
    });
}
prepare.local = 1;

// ------------------------------------------------------------------ KIT SOUND (a finish on the whole kit)
// Live's own devices, right after the Drum Rack, named "KISTJE ..." so KISTJE finds them again.
var KITSOUNDS = ["OFF", "CLEAN", "PUNCHY", "DUSTY", "WIDE"];
var kitSound = 1, ksSeen = 0, amount = 0.5, amSeen = 0;
// Glue's choices as they show: attack 0.01 ... 30 ms, release 0.1 ... 1.2 s or Auto
function attRe(ms) { return ms >= 30 ? /^30/ : ms >= 10 ? /^10/ : ms >= 3 ? /^3(\.0*)?(\s*ms)?$/ : /^1(\.0*)?(\s*ms)?$/; }
attRe.local = 1;
function relRe(sec) {
    if (!sec) return /auto|^a$/i;
    var t = String(sec).replace(/^0/, "");             // ".1", ".2", ".4", ".6"
    return new RegExp("^0?\\" + t + "(?![0-9])|^" + Math.round(sec * 1000) + "(\\.0*)?\\s*ms");      // "0.1 s" or "100 ms"
}
relRe.local = 1;
function glue(th, ratio, att, mk, rel) {
    return { ins: "Glue Compressor", cls: "GlueCompressor", label: "Glue", sets: [
        [/^threshold$/i, { show: th }], [/^ratio$/i, { item: ratio }], [/^attack$/i, { item: att }],
        [/^release$/i, { item: rel || /auto|^a$/i }], [/^(makeup|output)$/i, { show: mk }], [/^dry\/wet$/i, { x: 1 }]] };
}
glue.local = 1;
// ---- the glue keeps the volume: its threshold follows how loud the kit comes in, Makeup gives back what it takes
// How far above (+) or below (-) the loudest hit (KISTJE's loudness of the hit, first 150 ms) the threshold sits for
// the glue to take 0.5, 1, 2, 3, 4 dB off the whole beat. Worked out by running a kick / clap / hats / open hat beat
// (levels as MIX READY sets them) through a compressor like the Glue; per ratio (2, 4), attack (1, 3, 10, 30 ms) and
// release (0.1 s, 0.6 s; in between is mixed).
var GLUEOFF = {
    2: { 1: [[5.75, 4, 0.75, -2, -4.5], [6.75, 5.25, 2.75, 0.5, -1.75]], 3: [[4.75, 3, -0.25, -3.25, -6], [5.75, 4.25, 1.75, -0.75, -3]],
         10: [[3.5, 1.25, -2.5, -5.75, -8.75], [4.75, 3, 0, -2.5, -5]], 30: [[1.5, -1.5, -6, -9.75, -13.5], [3.25, 1.25, -2.25, -5.25, -8]] },
    4: { 1: [[6.25, 5, 2.75, 0.75, -1.25], [7.25, 6, 4.25, 2.75, 1.25]], 3: [[5.5, 4, 1.75, -0.5, -2.5], [6.5, 5.25, 3.5, 1.75, 0]],
         10: [[4.25, 2.5, -0.25, -2.75, -5], [5.5, 4, 2, 0, -1.75]], 30: [[2.5, 0.25, -3.25, -6.25, -9], [4.25, 2.5, 0, -2.25, -4.25]] }
};
var GLUED = [0.5, 1, 2, 3, 4];
// Live's Compressor on drums (4:1, attack 0.01 ms, release 30 ms): same idea
var COMPOFF = [7.25, 5.25, 2.25, 0.25, -1.5];
function glueOffset(ratio, att, rel, d) {
    var A = att >= 30 ? 30 : att >= 10 ? 10 : att >= 3 ? 3 : 1, rows = ratio === "comp" ? [COMPOFF, COMPOFF] : GLUEOFF[ratio >= 4 ? 4 : 2][A];
    var t = Math.max(0, Math.min(1, ((rel || 0.4) - 0.1) / 0.5)), i = 0;
    while (i < GLUED.length - 2 && d > GLUED[i + 1]) i++;
    var f = (d - GLUED[i]) / (GLUED[i + 1] - GLUED[i]);           // past 4 dB it goes on in the same steps
    var at1 = function (r) { return r[i] + (r[i + 1] - r[i]) * f; };
    return at1(rows[0]) * (1 - t) + at1(rows[1]) * t;
}
glueOffset.local = 1;
// how loud the kit comes into the KIT SOUND: the loudest hit of the pads (the kick, when there is one) as it plays:
// the sample's own loudness + the gain MIX READY gives it + the Simpler's Volume
function kitLevel() {
    var h = home(), rack = h ? findRack(h) : "", best = -1e9, bp = -1, p, f, lv;
    for (p = 0; p < NPADS; p++) {
        f = pads[p].mp ? feats[pads[p].mp] : null;
        if (!f || !(f.loud > -80)) continue;
        lv = mixReady ? f.loud + Math.max(-24, Math.min(24, TARGET + LEVEL[p] - f.loud)) : f.loud;
        if (lv > best) { best = lv; bp = p; }
    }
    if (bp < 0) return TARGET;                          // nothing measured yet: where MIX READY puts the kick
    var ch = rack ? padChain(rack, bp, 0) : "", sm = ch ? padSimpler(ch, 0) : null, v = sm && sm.p ? param(sm.p, "Volume") : "";
    if (v) { var dB = shownNumber(shown(v, Number(get1(v, "value")))); if (dB > -70 && dB < 40) best += dB; }
    return best;
}
kitLevel.local = 1;
// a glue that takes d dB off and gives it back with Makeup (so the beat stays as loud), at the genre's timing
function evenGlue(lv, d, ratio, attMs, rel) {
    var th = Math.max(-40, Math.min(0, lv + glueOffset(ratio, attMs, rel, d)));
    return glue(Math.round(th * 10) / 10, ratio >= 4 ? /^4/ : /^2/, attRe(attMs), Math.min(20, Math.round(d * 10) / 10), relRe(rel));
}
evenGlue.local = 1;
// the genre's glue (its attack and release; genres that press harder press a bit harder here too); AMOUNT sets how much it presses: CLEAN / PUNCHY 1 ... 4 dB, DUSTY / WIDE 0.5 ... 2.5
function genreGlue(a, hard, lv) {
    var G = GLUE[genre], d = hard ? 1 + 3 * a : 0.5 + 2 * a;
    if (G) d = Math.max(0.5, d + (-15 - G.th) * 0.2);
    return evenGlue(lv, d, hard ? (G ? G.r || 4 : 2) : 2, G ? G.att : 10, G ? G.rel : 0);
}
genreGlue.local = 1;
// What the KIT SOUNDs put on the kit:
//   CLEAN   the Glue, set for the genre
//   PUNCHY  Compressor (peak, 4:1, 0.01 ms, 30 ms) > Saturator as a clipper (Digital Clip, drive up, output down by
//           as much)
//   DUSTY   Drum Buss (soft drive, no boom, no compressor, half wet) > Glue > Saturator Analog Clip with Color
//   WIDE    the Glue and Utility (bass mono from 120 Hz, a little wider)
// Every one keeps the volume: compressors give back with makeup what they take, the clippers are set from how loud the
// kit is, so only the loudest peaks are cut and the output takes off what the drive adds.
var CREST = 10;                     // dB: a kit's peak over the loudness of its loudest hit (worked out on a test kit)
function bus(ks, a) {
    var lv = kitLevel(), pk = lv + CREST;
    var buss = function (drive, crunch, wet) {
        return { ins: "Drum Buss", cls: "DrumBuss", label: "Buss", sets: [
            [/^drive$/i, { x: drive }], [/^drive type$/i, { item: /soft/i }], [/^crunch$/i, { x: crunch }],
            [/^compressor( on)?$/i, { raw: 0 }], [/^damping freq$/i, { show: 9200 }], [/^transients$/i, { x: 0.5 }],
            [/^boom amt$/i, { x: 0 }], [/^trim$/i, { show: 0 }], [/^output$/i, { show: -0.5 }], [/^dry\/wet$/i, { x: wet }]] };
    };
    // a clipper: cut = how many dB of the loudest peaks go; drive brings those peaks over full scale
    var sat = function (label, type, cut, color, back) {
        var drive = Math.max(0, Math.min(36, Math.round((cut - pk) * 10) / 10));
        return { ins: "Saturator", cls: "Saturator", label: label, sets: [
            [/^type$/i, { item: type }], [/^drive$/i, { show: drive }], [/^output$/i, { show: Math.max(-36, Math.min(0, -drive + back)) }],
            [/^color$/i, { raw: color }], [/^soft clip$/i, { raw: 0 }], [/^dry\/wet$/i, { x: 1 }]] };
    };
    var comp = function (d) {
        var th = Math.max(-60, Math.min(0, lv + glueOffset("comp", 0, 0, d)));
        return { ins: "Compressor", cls: "Compressor2", label: "Comp", sets: [
            [/^model$/i, { item: /peak/i }], [/^ratio$/i, { show: 4 }], [/^threshold$/i, { show: Math.round(th * 10) / 10 }],
            [/^attack$/i, { show: 0.01 }], [/^release$/i, { show: 30 }], [/^auto release/i, { raw: 0 }], [/^knee$/i, { show: 0 }],
            [/^makeup$/i, { raw: 0 }], [/^output gain$/i, { show: Math.round(d * 10) / 10 }], [/^dry\/wet$/i, { x: 1 }]] };
    };
    switch (ks) {
        case 1: return [genreGlue(a, 1, lv)];
        case 2: return [comp(0.5 + 1.5 * a), sat("Clip", /^digital/i, 1 + 4 * a, 0, 0)];
        case 3: return [buss(0.1 + 0.2 * a, 0.13 * a, 0.25 + 0.5 * a), genreGlue(a, 0, lv), sat("Dust", /^analog/i, 1 + 4 * a, 1, 1)];
        case 4: return [genreGlue(a, 0, lv),
                        { ins: "Utility", cls: "StereoGain", label: "Wide", sets: [
                            [/^stereo width$/i, { show: 100 + 60 * a }], [/^bass mono$/i, { raw: 1 }], [/^bass freq$/i, { show: 120 }]] }];
    }
    return [];
}
bus.local = 1;
var BUSCLASSES = ["GlueCompressor", "Compressor2", "DrumBuss", "Saturator", "StereoGain"];
var busIds = [];        // the ones KISTJE put in this session (in case Live does not take the name)
// put the KIT SOUND devices right after the Drum Rack (or update them); returns how many there are
// All five KIT SOUND devices sit in one Audio Effect Rack "KISTJE KIT SOUND" right after the Drum Rack (one device in
// the chain, easy to fold). They are put there once, in this order, and a KIT SOUND only switches them on or off and
// sets their knobs (taking devices away and putting them back makes Live slow). Devices that are off cost no CPU.
var BUSSET = [{ cls: "DrumBuss", ins: "Drum Buss", label: "Buss" }, { cls: "Compressor2", ins: "Compressor", label: "Comp" },
              { cls: "GlueCompressor", ins: "Glue Compressor", label: "Glue" }, { cls: "Saturator", ins: "Saturator", label: "Saturator" },
              { cls: "StereoGain", ins: "Utility", label: "Wide" }];
var BUSRACK = "KISTJE KIT SOUND";
function applyBus(remove) {
    var h = home(), T = h ? topRack(h) : null, i, d, k;
    if (!T) return 0;
    busLv = kitLevel();
    var ri = T.i, n = at(h.t).getcount("devices"), box = "", old = [];
    for (d = ri + 1; d < n; d++) {
        var path = h.t + " devices " + d, nm = nameOf(path), cls = clean(get1(path, "class_name") || "");
        var mine = /^KISTJE /.test(nm) || busIds.indexOf(Number(at(path).id)) >= 0;
        if (mine && cls === "AudioEffectGroupDevice" && !box) box = path;
        else if (mine && BUSCLASSES.indexOf(cls) >= 0) old.push(d);              // loose ones from before v1.12
        else break;
    }
    var want = kitSound && !remove ? bus(kitSound, amount) : [];
    if (old.length && (want.length || remove)) {
        for (i = old.length - 1; i >= 0; i--) at(h.t).call("delete_device", old[i]);
        if (box) box = h.t + " devices " + (ri + 1);
    }
    if (remove) { if (box) at(h.t).call("delete_device", ri + 1); return 0; }
    if (!box && !want.length) return 0;                   // OFF and nothing there yet
    if (!box) {
        at(h.t).call("insert_device", "Audio Effect Rack", ri + 1);
        box = h.t + " devices " + (ri + 1);
        at(box).set("name", BUSRACK);
        busIds.push(Number(at(box).id));
    }
    // its chain with the five devices, in order (made again when something else is in it)
    if (!at(box).getcount("chains")) at(box).call("insert_chain");
    var ch = box + " chains 0", same = at(ch).getcount("devices") === BUSSET.length;
    for (i = 0; same && i < BUSSET.length; i++) if (clean(get1(ch + " devices " + i, "class_name") || "") !== BUSSET[i].cls) same = false;
    if (!same) {
        for (i = at(ch).getcount("devices") - 1; i >= 0; i--) at(ch).call("delete_device", i);
        at(ch).set("name", "KIT SOUND");
        for (i = 0; i < BUSSET.length; i++) {
            at(ch).call("insert_device", BUSSET[i].ins, i);
            at(ch + " devices " + i).set("name", "KISTJE " + BUSSET[i].label);
        }
    }
    for (i = 0; i < BUSSET.length; i++) {
        d = ch + " devices " + i;
        var w = null;
        for (k = 0; k < want.length; k++) if (want[k].cls === BUSSET[i].cls) w = want[k];
        var on = findParam(d, /^device on$/i);
        if (on && Number(get1(on, "value")) !== (w ? 1 : 0)) at(on).set("value", w ? 1 : 0);
        if (w) for (k = 0; k < w.sets.length; k++) setParam(d, w.sets[k][0], w.sets[k][1]);
    }
    return want.length;
}
applyBus.local = 1;
// the KIT SOUND rack goes when the Drum Rack KISTJE made goes (BACK)
function removeBus() { applyBus(1); }
removeBus.local = 1;
var busTask = new Task(function () {
    // after a pad changed: only when the kit's loudness (what the KIT SOUND is set from) changed
    var t0 = Date.now(), n0 = apiN, lv = kitLevel();
    if (Math.abs(lv - busLv) < 0.05) { dlog("kit sound: level the same (" + (Date.now() - t0) + " ms, " + (apiN - n0) + " Live calls)"); return; }
    applyBus();
    dlog("kit sound: set for level " + Math.round(lv * 10) / 10 + " dB (" + (Date.now() - t0) + " ms, " + (apiN - n0) + " Live calls)");
});
var busLv = -999;
var amountTask = new Task(function () { applyBus(); });

// MIX READY switched on or off: apply to every pad (or undo it)
function prepareAll() {
    var h = home(), rack = h ? ownRack(h) : "", p, ch, sm;
    if (!rack) return;
    kitSig[curKit] = sigNow();
    for (p = 0; p < NPADS; p++) {
        ch = padChain(rack, p, 0);
        if (!ch) continue;
        sm = padSimpler(ch, 0);
        if (sm && !sm.other) prepare(p, sm.p, ch);
    }
}
prepareAll.local = 1;

// ------------------------------------------------------------------ SIMILAR / OTHER
// listen to the sample on the pad and up to 16 choices, then take the closest (or the most different) one
var LISTEN = 16;
// while KISTJE listens, MAKE KIT waits (greyed) so a second press does not start it all again
var listening = 0;
function listenStart() { if (!listening++) outlet(9, 0); }
listenStart.local = 1;
function listenEnd() { if (listening > 0 && !--listening) outlet(9, 1); }
listenEnd.local = 1;
function bySound(p, other) {
    if (!samplesReady()) return;
    var free = freeChoices(p, []), i, j, t;
    if (!free.length) { status("Nothing else in " + sourceName() + " fits " + PADS[p].n + "."); return; }
    if (!pads[p].mp) { fill([p], "RND " + PADS[p].n, pickAny); return; }
    for (i = free.length - 1; i > 0; i--) { j = Math.floor(Math.random() * (i + 1)); t = free[i]; free[i] = free[j]; free[j] = t; }
    free = free.slice(0, LISTEN);
    status("Listening to " + free.length + " samples for " + PADS[p].n + " ...");
    var left = free.length + 1, mine = null, what = (other ? "OTHER " : "SIMILAR ") + PADS[p].n, want = pads[p].mp;
    listenStart();
    function done() {
        if (--left > 0) return;
        listenEnd();
        if (pads[p].mp !== want) return;           // the pad changed in the meantime
        var best = null, bd = other ? -1 : 1e9;
        for (var k = 0; k < free.length; k++) {
            var d = distance(mine, feats[free[k].mp]);
            if (d >= 99) continue;
            if (other ? d > bd : d < bd) { bd = d; best = free[k]; }
        }
        if (!best) best = free[0];
        fill([p], what, function () { return best; });
    }
    analyze(pads[p].mp, function (f) { mine = f; done(); }, pads[p].np);
    for (i = 0; i < free.length; i++) analyze(free[i].mp, function () { done(); }, free[i].np);
}
bySound.local = 1;

// ------------------------------------------------------------------ GENRE: pick the samples that fit
// listen to up to 10 choices per pad and take one of the two that fit the genre best (so MAKE KIT again still varies)
var LISTEN_GENRE = 10;
// the kinds of percussion each genre uses most (PERC prefers them; null = no preference)
var PKIND = [null, ["tom", "clave", "shaker", "metal"], ["tamb", "bongo", "conga", "shaker"], null, null, ["shaker", "clave"],
             null, ["shaker"], ["shaker", "clave", "tom"], ["shaker", "tom", "clave"], ["shaker", "tom", "conga", "bongo", "tamb"],
             ["shaker", "clave", "conga"], ["shaker", "tom", "tamb", "clave", "bongo", "conga"], ["tom", "tamb"],
             ["tamb", "bongo", "conga"], ["shaker", "tom", "wood"]];
function preferred(p, x) {
    var k = PKIND[genre], ws, i, j;
    if (p !== 5 || !k) return 1;
    ws = words(String(x.np || x.mp || "").split(/[\/\\]/).pop());
    for (i = 0; i < ws.length; i++) for (j = 0; j < k.length; j++) if (ws[i].indexOf(k[j]) === 0) return 1;
    return 0;
}
preferred.local = 1;
function byGenre(list, what) {
    if (!samplesReady()) return;
    var cand = {}, left = 1, i, j, t, k, p, free;
    for (k = 0; k < list.length; k++) {
        p = list[k];
        free = freeChoices(p, []);
        for (i = free.length - 1; i > 0; i--) { j = Math.floor(Math.random() * (i + 1)); t = free[i]; free[i] = free[j]; free[j] = t; }
        // the genre's own kinds of percussion first
        free = free.filter(function (x) { return preferred(p, x); }).concat(free.filter(function (x) { return !preferred(p, x); }));
        cand[p] = free.slice(0, LISTEN_GENRE);
        left += cand[p].length;
    }
    status("Listening for " + GENRES[genre].toLowerCase() + " sounds ...");
    listenStart();
    var lt0 = Date.now(), ln = left - 1, lnew = 0, k2, i2;
    for (k2 = 0; k2 < list.length; k2++) for (i2 = 0; i2 < cand[list[k2]].length; i2++) if (feats[cand[list[k2]][i2].mp] === undefined) lnew++;
    function done() {
        if (--left > 0) return;
        listenEnd();
        dlog(what + ": listened to " + ln + " samples (" + lnew + " new, " + (helper ? "helper" : "no helper") + ") in " + (Date.now() - lt0) + " ms");
        fill(list, what, function (p, used) {
            var c = (cand[p] || []).filter(function (x) { return used.indexOf(x.np) < 0; });
            if (!c.length) return pickAny(p, used);
            var gs = function (x) { return genreScore(p, feats[x.mp]) + (preferred(p, x) ? 0 : 1); };
            c.sort(function (a, b) { return gs(a) - gs(b); });
            return c[Math.random() < 0.6 || c.length < 2 ? 0 : 1];
        });
    }
    for (k = 0; k < list.length; k++) for (i = 0; i < cand[list[k]].length; i++) analyze(cand[list[k]][i].mp, done, cand[list[k]][i].np);
    done();
}
byGenre.local = 1;
function useGenre() { return genre > 0 && byName && !fromHearts; }
useGenre.local = 1;

// ------------------------------------------------------------------ a starter beat
var beatN = 0;
// Two bars in 16th steps (32 per lane): x = accent, o = hit, g = soft (ghost) hit, ? = sometimes, r = a quick double
// hit (32nds), - = nothing. Lanes: k kick, b back beat (clap or snare), ch closed hat, oh open hat, rim, pc percussion,
// cy cymbal / ride. Each genre has a few common grooves; + NEW CLIP picks one. bpm = the usual tempo (a hint only).
// Swing: sw = how much (0.5 = straight, 0.58 = like an MPC swing of 58 %), swp = how often a beat swings with SWING
// on AUTO (most beats are straight; house and tech house swing more often).
var BEATS = [
    // ANY: a plain four to the floor; swings about 1 in 5 beats
    { sw: 0.55, swp: 0.2, clap: 0.6, bpm: [0, 0], v: [
        { k: "x---o---x---o---x---o---x---o---", b: "----x-------x-------x-------x---", ch: "--o---o---o---o---o---o---o---o-",
          oh: "--------------?---------------o-", rim: "", pc: "-----------?-----------------?--", cy: "" }] },
    // TECHNO (mostly 130-140): kick on every beat, clap on 2 and 4, offbeat hats, open hat and ride, a
    // 16th hat layer, percussion off the beat; almost never swing
    { sw: 0.53, swp: 0.05, clap: 0.85, bpm: [130, 140], v: [
        { k: "x---x---x---x---x---x---x---x-?-", b: "----x-------x-------x-------x---", ch: "gg-ggg-ggg-ggg-ggg-ggg-ggg-ggg-g",
          oh: "--o---o---o---o---o---o---o---o-", rim: "", pc: "--------o-o-o-o---------o-o-o-o-", cy: "" },
        { k: "x---x---x---x---x---x---x---x---", b: "----o-------o-------o-------o---", ch: "",
          oh: "--o---o---o---o---o---o---o---o-", rim: "------g---g--g--------g---g--g--", pc: "", cy: "--o---o---o---o---o---o---o---o-" },
        { k: "x---x---x---x---x---x---x---x---", b: "----x-------x-------x-------x---", ch: "--o---o---o---o---o---o---o---o-",
          oh: "", rim: "", pc: "o-oo--oo-o-o--oo--------o-o-o-o-", cy: "" }] },
    // HOUSE (mostly 122-128, swings often): kick on
    // every beat, clap on 2 and 4, open hat on every offbeat, a few soft hats, shaker or congas
    { sw: 0.57, swp: 0.6, clap: 1.0, bpm: [122, 128], v: [
        { k: "x---x---x---x---x---x---x---x-o-", b: "----x-------x-------x-------x---", ch: "--o---o--gog--o---o---o--gog--o-",
          oh: "--o---o---o---o---o---o---o---o-", rim: "", pc: "o-o-----o-o-----o-o-----o-o-----", cy: "" },
        { k: "x---x---x---x---x---x---x---x---", b: "----x-------x-------x-------x---", ch: "g-g-g-g-g-g-g-g-g-g-g-g-g-g-g-g-",
          oh: "--o---o---o---o---o---o---o---o-", rim: "-------g-------------g---g------", pc: "gogggogggogggogggogggogggogggogg", cy: "" },
        { k: "x---x---x---x---x---x---x---x---", b: "----x-------x-------x-------x--g", ch: "",
          oh: "--o---o---o---o---o---o---o---o-", rim: "", pc: "---o--o---o--o-----o--o---o--o-g", cy: "--o---o---o---o---o---o---o---o-" }] },
    // HIP HOP (boom bap): kick on 1 and the "and" of 3, snare on 2 and 4, swung 8th hats, a ghost snare
    { sw: 0.60, swp: 1, clap: 0.2, bpm: [85, 95], v: [
        { k: "x------o--x-----x-o-----x-o-----", b: "----x-------x-------x-------x--g", ch: "o-o-o-o-o-o-o-o-o-o-o-o-o-o-o-o-",
          oh: "------------------------------?-", rim: "", pc: "", cy: "" },
        { k: "x--o------x-----x--o----o-x-----", b: "----x--g----x-------x--g----x---", ch: "o-ogo-o-o-ogo-o-o-ogo-o-o-ogo-o-",
          oh: "", rim: "", pc: "---------------g---------------g", cy: "" },
        { k: "x-x-------o---o-x-------x-o-----", b: "----x-------x-------x-------x---", ch: "o-o-o-o-o-o-o-o-o-o-o-o-o-o-o-o-",
          oh: "--------------o---------------o-", rim: "", pc: "", cy: "" }] },
    // TRAP (half time, about 140): clap on 3, a bouncing 808 kick, 8th hats with fast rolls before the clap and the bar end
    { sw: 0.56, swp: 0, clap: 1.0, bpm: [130, 160], v: [
        { k: "x-----o---o-----x------o--o--o--", b: "--------x---------------x-------", ch: "o-o-o-orrro-o-o-o-o-o-o-o-orrrr-",
          oh: "--------------o---------------?-", rim: "", pc: "", cy: "" },
        { k: "x--o------x---o-x--o-----o--o---", b: "--------x---------------x-----g-", ch: "o-o-ooo-o-o-rrrro-o-ooo-o-o-rrrr",
          oh: "", rim: "", pc: "", cy: "" },
        { k: "x-------o-o-----x-----o---o--o-o", b: "--------x---------------x---x---", ch: "ooo-o-o-o-o-o-o-ooo-o-o-o-orrrrr",
          oh: "------o---------------o---------", rim: "", pc: "", cy: "" }] },
    // DUB TECHNO: soft four to the floor, a soft offbeat hat, rimshots off the beat, little or no snare
    { sw: 0.545, swp: 0.25, clap: 0.3, bpm: [118, 124], v: [
        { k: "o---o---o---o---o---o---o---o---", b: "--------------------------------", ch: "--g---g---g---g---g---g---g---g-",
          oh: "------?-------o-------?-------o-", rim: "---g--o----g------o--g-----g--o-", pc: "g-g-g-g-g-g-g-g-g-g-g-g-g-g-g-g-", cy: "" },
        { k: "o---o---o---o---o---o---o---o---", b: "------------g---------------g---", ch: "gg-ggg-ggg-ggg-ggg-ggg-ggg-ggg-g",
          oh: "--g---g---g---g---g---g---g---g-", rim: "------o-----o--g------o-----o---", pc: "", cy: "" },
        { k: "o---o---o---o---o---o---o---o---", b: "", ch: "--o---o---o---o---o---o---o---o-",
          oh: "", rim: "---o------o----g---o------o-----", pc: "----------g-------------g-----g-", cy: "--g---g---g---g---g---g---g---g-" }] },
    // DRUM & BASS (about 174): two-step: kick on 1 and the "and" of 3, snare on 2 and 4, 8th hats, ghost snares
    { sw: 0.56, swp: 0, clap: 0.1, bpm: [165, 178], v: [
        { k: "x---------o-----x---------oo----", b: "----x--g-g--x--g----x--g----x---", ch: "o-o-o-o-o-o-o-o-o-o-o-o-o-o-o-o-",
          oh: "--------------?---------------o-", rim: "", pc: "", cy: "" },
        { k: "x---------o-----x-o-------o-----", b: "----x-------x--g----x--g----x---", ch: "",
          oh: "", rim: "", pc: "", cy: "o-o-o-o-o-o-o-o-o-o-o-o-o-o-o-o-" },
        { k: "x------o--------x---------o-----", b: "----x-------x-------x--g----x-g-", ch: "o-ogo-ogo-ogo-ogo-ogo-ogo-ogo-og",
          oh: "", rim: "", pc: "", cy: "" }] },
    // LO-FI: lazy boom bap, heavy swing, soft hats, shaker, a little ghost snare
    { sw: 0.64, swp: 1, clap: 0.2, bpm: [70, 90], v: [
        { k: "x------o--x-----x-o-----x---o---", b: "----x-------x--g----x-------x---", ch: "o-googgoo-googgoo-googgoo-googgo",
          oh: "------------------------------o-", rim: "", pc: "g-g-g-g-g-g-g-g-g-g-g-g-g-g-g-g-", cy: "" },
        { k: "x-------x-o-----x--o------o-----", b: "----x-------x-------x--g----x---", ch: "o-o-o-o-o-o-o-o-o-o-o-o-o-o-o-o-",
          oh: "--------------o-----------------", rim: "-------g---------------g--------", pc: "", cy: "" }] },
    // TECH HOUSE (mostly 125-128, swings half of the time): kick on every beat
    // (now and then an extra one), clap on 2 and 4, open hat on the offbeat, busy 16th hats, short percussion hits
    { sw: 0.56, swp: 0.5, clap: 1.0, bpm: [125, 128], v: [
        { k: "x---x---x---x---x---x---x---x-o-", b: "----x-------x-------x-------x---", ch: "gg-ggg-ggg-ggg-ggg-ggg-ggg-ggg-g",
          oh: "--o---o---o---o---o---o---o---o-", rim: "", pc: "----------o-o-------------o---o-", cy: "" },
        { k: "x---x---x---x---x---x---x-o-x---", b: "----x-------x-------x-------x---", ch: "o-ogo-ogo-ogo-ogo-ogo-ogo-ogo-og",
          oh: "--o---o---o---o---o---o---o---o-", rim: "-oo-------o--o---oo-------o--o--", pc: "", cy: "" },
        { k: "x---x---x---x---x---x---x---x---", b: "----x-------x-------x-------x---", ch: "",
          oh: "--o---o---o---o---o---o---o---o-", rim: "", pc: "--o---o---o---o---o---o---o---o-", cy: "--o---o---o---o---o---o---o---o-" }] },
    // MELODIC TECHNO (mostly 123-126): kick on every beat, clap on 2 and 4 (sometimes only 4), open hat
    // on every offbeat, 16th hats with the offbeat loudest, a ride, rimshots off the beat; a few swing (about 53)
    { sw: 0.53, swp: 0.2, clap: 0.9, bpm: [123, 126], v: [
        { k: "x---x---x---x---x---x---x---x---", b: "------------x---------------x---", ch: "ogxoogxoogxoogxoogxoogxoogxoogxo",
          oh: "--o---o---o---o---o---o---o---o-", rim: "------g---g--g--------g---g--g--", pc: "", cy: "" },
        { k: "x---x---x---x---x---x---x---x---", b: "----o-------x-------o-------x---", ch: "--o---o---o---o---o---o---o---o-",
          oh: "--o---o---o---o---o---o---o---o-", rim: "", pc: "--------------o---------------o-", cy: "--o---o---o---o---o---o---o---o-" },
        { k: "x---x---x---x---x---x---x---x---", b: "----x-------x-------x-------xooo", ch: "oooooooooooooooooooooooooooooooo",
          oh: "--o---o---o---o---o---o---o---o-", rim: "", pc: "--o---o---o---o---o---o---o---o-", cy: "" }] },
    // MELODIC HOUSE (mostly 121-124): kick on every beat, clap on 2 and 4, offbeat hats and ride,
    // rimshot on 2 and 4, sparse percussion; a few swing (about 54)
    { sw: 0.54, swp: 0.2, clap: 1.0, bpm: [121, 124], v: [
        { k: "x---x---x---x---x---x---x---x-o-", b: "----x-------x-------x-------x---", ch: "--o---o---o---o---o---o---o---o-",
          oh: "--o---o---o---o---o---o---o---o-", rim: "", pc: "-------o--o---o--------o--o---o-", cy: "" },
        { k: "x---x---x---x---x---x---x---x---", b: "----x-------x-------x-------x---", ch: "oooooooooooooooooooooooooooooooo",
          oh: "--o---o---o---o---o---o---o---o-", rim: "----o-------o-------o-------o--o", pc: "", cy: "--o---o---o---o---o---o---o---o-" },
        { k: "x---x---x---x---x-x-x---x---x---", b: "----x-------x-------x-------x---", ch: "--oo--oo--oo--oo--oo--oo--oo--oo",
          oh: "", rim: "", pc: "--------------o-----------o---o-", cy: "" }] },
    // DEEP HOUSE (mostly 122-125): kick on every beat, clap on 2 and 4, soft-loud 16th hats, offbeat
    // open hat, rimshot on 2 and 4; almost never swing
    { sw: 0.55, swp: 0.05, clap: 1.0, bpm: [122, 125], v: [
        { k: "x---x---x---x---x---x---x---x---", b: "----x-------x-------x-------x---", ch: "g-o-g-o-g-o-g-o-g-o-g-o-g-o-g-o-",
          oh: "--o---o---o---o---o---o---o---o-", rim: "", pc: "o---o---o---o---o---o---o---o---", cy: "" },
        { k: "x---x---x---x---x---x---x---x---", b: "------------x---------------x---", ch: "og-oog-oog-oog-oog-oog-oog-oog-o",
          oh: "--o---o---oo--o---o---o---oo--o-", rim: "----o-------o-------o-------o---", pc: "", cy: "" }] },
    // AFRO HOUSE (mostly 120-122): kick on every beat, claps between the beats, rims and snares in
    // threes (3-3-4), the three-against-two percussion, 16th hats; a few swing (about 53)
    { sw: 0.53, swp: 0.2, clap: 0.85, bpm: [120, 122], v: [
        { k: "x---x---x---x---x---x---x---x---", b: "---g--g-----g-g----g--g-----g-g-", ch: "gggggggggggggggggggggggggggggggg",
          oh: "", rim: "o--o--o---o--o--o--o--o---o--o--", pc: "---o--o---o--------o--o---o-----", cy: "" },
        { k: "x---x---x---x---x---x---x---x---", b: "----o-------o-------o-------o---", ch: "--o---o---o---o---o---o---o---o-",
          oh: "o-o--o-o-o--o---o-o--o-o-o--o---", rim: "", pc: "---o--o---o-----o--o--o---o--o--", cy: "--o---o---o---o---o---o---o---o-" }] },
    // TRANCE (mostly 130-140): kick on every beat, clap on 2 and 4, 16th hats, offbeat open hat and
    // ride; straight
    { sw: 0.53, swp: 0, clap: 1.0, bpm: [130, 140], v: [
        { k: "x---x---x---x---x---x---x---x---", b: "----x-------x-------x-------x---", ch: "gogggogggogggogggogggogggogggogg",
          oh: "--o---o---o---o---o---o---o---o-", rim: "", pc: "---o-------o-------o-------o----", cy: "" },
        { k: "x---x---x---x---x---x---x---x---", b: "----x-------x-------x-------x---", ch: "",
          oh: "--o---o---o---o---o---o---o---o-", rim: "", pc: "", cy: "--o---o---o---o---o---o---o---o-" }] },
    // INDIE DANCE (mostly 125-126): kick on every beat, clap on 2 and 4, offbeat hats with a soft
    // 16th before the beat, an offbeat open hat now and then, percussion in pairs; straight
    { sw: 0.525, swp: 0, clap: 1.0, bpm: [125, 126], v: [
        { k: "x---x---x---x---x---x---x---x---", b: "----x-------x-------x-------x-oo", ch: "?-og?-og?-og?-og?-og?-og?-og?-og",
          oh: "----------o---------------o-----", rim: "", pc: "--oo--oo--oo--oo--oo--oo--oo--oo", cy: "" },
        { k: "x---x---x---x---x---x---x---x---", b: "----x-------x-------x-------x---", ch: "--o---o---o---o---o---o---o---o-",
          oh: "--o---o---o---o---o---o---o---o-", rim: "", pc: "--o----o-o-o--o---o----o-o-o--o-", cy: "" }] },
    // BREAKS (mostly 122-129): broken kick (on 1 and the "and" of 3), snare on 2 and 4 with ghost notes,
    // busy hats, rimshot ghosts
    { sw: 0.56, swp: 0.3, clap: 0.1, bpm: [122, 129], v: [
        { k: "x------o--o-----x------o--o---o-", b: "----x--g-g--x--g----x--g-g--x---", ch: "oooooooooooooooooooooooooooooooo",
          oh: "--------------o---------------o-", rim: "-g-----g--g------g-----g--g-----", pc: "", cy: "" },
        { k: "x---------o-----x---------o-----", b: "----x-------x-------x------gx-g-", ch: "--o---o---o---o---o---o---o---o-",
          oh: "", rim: "", pc: "-------------o-o-------------oo-", cy: "" }] }
];
// ------------------------------------------------------------------ the extra layers and the touch
// Per genre, for the four extra pads: a few one-bar patterns (16 steps) with how often each is picked, and how often
// a beat gets that layer at all (use). th = TOP HAT (a second hat), sh = SHAKER, p2 = PERC 2 (conga, bongo, clave), tm = TOM.
var XALL = {
    th: [["--o---o---o---o-", 41], ["oooooooooooooooo", 27], ["------o-------o-", 4]],
    sh: [["oooooooooooooooo", 27], ["--oo--oo--oo--oo", 20], ["o-------o-----oo", 13], ["------------o---", 11]],
    p2: [["oooooooooooooooo", 19], ["o-o---o---o--o--", 19], ["--------------o-", 13]],
    tm: [["----------o-----", 13], ["--o---o---o---o-", 12], ["-------o--o-----", 10]],
    use: { th: 0.9, sh: 0.7, p2: 0.45, tm: 0.55 } };
var XL = [
    XALL,                                                                                                   // any
    { th: [["oooooooooooooooo", 40], ["--o---o---o---o-", 34], ["--oo--oo--oo--oo", 6]],                    // techno
      sh: [["oooo------------", 48], ["--o---o---o---o-", 26], ["oooooooooooooooo", 16]],
      p2: [["-o-----o--------", 82], ["oooooooo--------", 11]],
      tm: [["--o---o---o---o-", 80], ["-------o--------", 13]],
      use: { th: 0.9, sh: 0.58, p2: 0.42, tm: 0.47 } },
    { th: [["oooooooooooooooo", 14], ["--o---o---o---o-", 5], ["--o---o--ooo--o-", 3]],                    // house
      sh: [["o-o-----o-o-----", 36], ["o-o---o-o-o-o-o-", 36], ["---o------------", 18]],
      p2: [["oooooo-oo---oooo", 19], ["--ooooooo-------", 14], ["------------oooo", 9]],
      tm: [["-o--------------", 35], ["--------------o-", 30]],
      use: { th: 0.9, sh: 0.52, p2: 0.52, tm: 0.39 } },
    null, null,                                                                                             // hip hop, trap
    XALL,                                                                                                   // dub techno
    null,                                                                                                   // drum & bass
    { sh: [["oooooooooooooooo", 1]], use: { sh: 0.5 } },                                                    // lo-fi
    { th: [["oooooooooooooooo", 69], ["--o---o---o---o-", 23]],                                             // tech house
      sh: [["oooooooooooooooo", 64], ["oooooooo--------", 21], ["oooo------------", 5]],
      p2: [["oo--------------", 4], ["-o--------------", 3]],
      tm: [["--------------o-", 55], ["----------oo----", 16], ["-------------o--", 11]],
      use: { th: 0.9, sh: 0.73, p2: 0.53, tm: 0.39 } },
    { th: [["--o---o---o---o-", 51], ["oooooooooooooooo", 33], ["-o-o-o-o-o-o-o-o", 5]],                    // melodic techno
      sh: [["o-------o-----oo", 42], ["oooooooooooooooo", 28], ["--o---o---o---o-", 7]],
      p2: [["o-o---o---o--o--", 62], ["oooooooooooooooo", 5]],
      tm: [["---o-------o----", 16], ["--o---o---------", 14], ["------o---------", 12], ["------o---o-----", 6]],
      use: { th: 0.9, sh: 0.79, p2: 0.38, tm: 0.51 } },
    { th: [["oooooooooooooooo", 33], ["--o---o---o---o-", 28], ["------o-------o-", 12]],                    // melodic house
      sh: [["oooooooooooooooo", 35], ["------------o---", 32], ["o---------------", 10]],
      p2: [["oooooooooooooooo", 18], ["----oooooooooooo", 12], ["o-ooo-----------", 11], ["----o-----o---o-", 7]],
      tm: [["----------o-----", 23], ["-------o--o-----", 22], ["----------oo--o-", 12]],
      use: { th: 0.9, sh: 0.81, p2: 0.52, tm: 0.67 } },
    { th: [["--o---o---o---o-", 75], ["--o-------------", 8]],                                             // deep house
      sh: [["--o-------------", 23], ["oooooooooooooooo", 23], ["-oo-------------", 20]],
      p2: [["-------o-------o", 33], ["--o-------------", 27]],
      tm: XALL.tm,
      use: { th: 0.9, sh: 0.9, p2: 0.44, tm: 0.36 } },
    { th: [["--o-------------", 33], ["--o---o---o---o-", 24], ["oooooooooooooooo", 17]],                    // afro house
      sh: [["--o-------------", 37], ["oooooooooooooooo", 20], ["o-ooo-ooo-ooo-oo", 7], ["o-o--o-o--o-o---", 5]],
      p2: [["--------------o-", 40], ["oooooooooooooooo", 25], ["o-oo-o-o-o-o-o--", 5]],
      tm: [["---o--o---------", 12], ["--oo----------oo", 10], ["----------o-----", 7], ["---o--o-------o-", 6], ["o---o-----------", 6]],
      use: { th: 0.9, sh: 0.9, p2: 0.89, tm: 0.9 } },
    { th: [["oooo------------", 32], ["--o---o---o---o-", 22], ["--o-------------", 14]],                    // trance
      tm: [["o-----o---o-----", 44], ["---o------------", 33]],
      use: { th: 0.9, tm: 0.4 } },
    { th: [["--o---o---o---o-", 51], ["o---o---o---o---", 23], ["--oo--oo--oo--oo", 14]],                    // indie dance
      sh: [["--oo--oo--oo--oo", 100]],
      p2: [["o------oo------o", 31], ["---o--o----o--o-", 23]],
      tm: [["o--o--o--o-o--o-", 40]],
      use: { th: 0.9, sh: 0.84, p2: 0.37, tm: 0.35 } },
    { th: [["--o-------------", 20], ["oooo------------", 18], ["-----oo---------", 9]],                    // breaks
      sh: [["-o--------------", 60], ["-oooooooooo-o-o-", 40]],
      p2: [["-------o-o------", 60], ["----o-----o-----", 20]],
      tm: [["-------------o-o", 42], ["-------------oo-", 21], ["o-----o---------", 12]],
      use: { th: 0.9, sh: 0.59, p2: 0.42, tm: 0.42 } }
];
// the touch: the middle velocity per 16th of a bar on the hats (ch, also TOP HAT), percussion (pc), shaker (sh) and
// PERC 2 (p2); null = every hit the same. Kick, clap and snare stay flat.
var VPERC = [100, 93, 98, 99, 76, 86, 100, 82, 80, 72, 100, 98, 84, 88, 100, 75];
var VSHAKE = [100, 50, 100, 50, 64, 50, 100, 50, 100, 50, 100, 50, 100, 50, 100, 50];
var VC = [
    { pc: VPERC, sh: VSHAKE },                                                                              // any
    { pc: [100, 92, 100, 99, 73, 92, 100, 100, 74, 92, 100, 89, 100, 78, 100, 73], sh: VSHAKE },            // techno
    { ch: [100, 79, 102, 78, 100, 79, 102, 100, 100, 70, 100, 71, 100, 94, 100, 100], sh: VSHAKE },         // house
    null, null,                                                                                             // hip hop, trap
    { pc: VPERC, sh: VSHAKE },                                                                              // dub techno
    null, null,                                                                                             // drum & bass, lo-fi
    { pc: [100, 64, 100, 64, 100, 40, 100, 41, 99, 40, 100, 40, 99, 42, 100, 40],                           // tech house
      sh: [100, 40, 100, 40, 100, 40, 100, 40, 100, 40, 100, 40, 100, 40, 100, 40] },
    { ch: [60, 51, 100, 52, 42, 75, 100, 85, 47, 37, 100, 52, 43, 65, 100, 52],                             // melodic techno
      sh: [100, 100, 100, 87, 89, 100, 100, 82, 100, 99, 100, 89, 100, 65, 100, 100] },
    { pc: [70, 76, 80, 68, 66, 71, 72, 71, 67, 69, 87, 73, 76, 65, 69, 68],                                 // melodic house
      sh: [36, 50, 100, 70, 30, 50, 100, 70, 30, 50, 100, 70, 46, 50, 100, 70],
      p2: [75, 32, 68, 75, 96, 59, 84, 100, 36, 79, 58, 40, 36, 74, 86, 68] },
    { pc: VPERC, sh: VSHAKE },                                                                              // deep house
    { sh: [100, 42, 100, 100, 85, 87, 100, 93, 85, 65, 100, 93, 100, 87, 100, 100] },                       // afro house
    { pc: VPERC, sh: VSHAKE },                                                                              // trance
    { ch: [100, 100, 100, 50, 100, 100, 100, 50, 100, 100, 100, 50, 100, 100, 100, 50],                     // indie dance
      sh: [100, 100, 100, 50, 100, 100, 100, 50, 100, 100, 100, 50, 100, 100, 100, 50] },
    { pc: [97, 93, 90, 90, 76, 77, 87, 99, 83, 78, 64, 100, 97, 85, 97, 62], sh: VSHAKE }                   // breaks
];
// classic house plays its percussion a little late on the in-between 16ths (about an eighth of a 16th)
var LATE = [0, 0, 0.03, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
// a weighted pick from [[pattern, weight], ...]
function wpick(list) {
    var sum = 0, i, x;
    for (i = 0; i < list.length; i++) sum += list[i][1];
    x = Math.random() * sum;
    for (i = 0; i < list.length; i++) { x -= list[i][1]; if (x < 0) return list[i][0]; }
    return list[list.length - 1][0];
}
wpick.local = 1;

// a four-bar clip in the next empty slot of KISTJE's track, played in the genre: the groove of two bars twice, the
// extra layers, the touch (soft and loud hits) and swing; a cymbal on the first beat, and the fourth bar changes a
// little and ends with a fill. Returns its name.
function makeBeat(quiet) {
    var h = home(), s, n, slot = "", i;
    if (!h) return "";
    var B = BEATS[genre], V = B.v[Math.floor(Math.random() * B.v.length)], r = Math.random, notes = [], lofi = genre === 7;
    var X = XL[genre], C = VC[genre] || {}, lag = LATE[genre] || 0;
    var has = function (p) { return pads[p].np ? 1 : 0; };
    // SWING: AUTO = as often as the genre usually swings, OFF = straight, ON = always
    var swung = swingMode === 2 ? 1 : swingMode === 1 ? 0 : (r() < B.swp ? 1 : 0), sw = swung ? B.sw : 0.5;
    // swing: every second 16th comes later; (sw - 0.5) * 0.5 beat, so 0.56 = a little, 0.66 = lazy
    var when = function (step) { return step / 4 + (step % 2 ? (sw - 0.5) * 0.5 : 0); };
    // the 4/4 dance genres play kick, clap and snare at the same velocity (100); the others have a played feel
    var flat = [3, 4, 6, 7].indexOf(genre) < 0, VX = flat ? 110 : 112, VO = flat ? 100 : 92, VG = flat ? 80 : 58;
    var taken = {};
    var add = function (p, t, v) {
        if (!has(p)) return;
        var key = p + ":" + Math.round(t * 1000);
        if (taken[key]) return;
        taken[key] = 1;
        if (!flat) v += (r() - 0.5) * (lofi ? 24 : 14);                        // a played feel
        if (lofi) t = Math.max(0, t + (r() - 0.5) * 0.03);
        notes.push({ pitch: PADS[p].note, start_time: t, duration: 0.25, velocity: Math.max(1, Math.min(127, Math.round(v))) });
    };
    // one lane over four bars (64 steps); the pattern repeats (32 or 16 steps); curve = the touch per 16th; vary =
    // the fourth bar may lose a hit or get one in its last beat
    var play = function (p, pat, curve, vary, nudge) {
        if (!pat || !has(p)) return;
        for (var k = 0; k < 64; k++) {
            var c = pat.charAt(k % pat.length), st = k % 16, t = when(k) + (nudge && st % 2 ? nudge : 0);
            var vo = curve ? curve[st] : VO, vx = curve ? Math.min(127, vo + 10) : VX, vg = curve ? Math.round(vo * 0.75) : VG;
            if (vary && k >= 48) {
                if (c !== "-" && r() < 0.3) continue;
                if (c === "-" && k >= 60 && r() < 0.25) c = "g";
            }
            if (c === "x") add(p, t, vx);
            else if (c === "o") add(p, t, vo);
            else if (c === "g") add(p, t, vg);
            else if (c === "?" && r() < 0.5) add(p, t, curve ? vo : 80);
            else if (c === "r") { add(p, t, 70); add(p, t + 0.125, 82); }
        }
    };
    var back = has(3) && (!has(2) || r() < B.clap) ? 3 : 2;
    play(0, V.k);
    play(back, V.b);
    play(4, V.ch, C.ch); play(6, V.oh); play(1, V.rim, null, 1); play(5, V.pc, C.pc, 1, lag); play(7, V.cy);
    // the extra layers: TOP HAT, SHAKER, PERC 2, TOM (each only now and then)
    var tomOn = 0;
    if (X) {
        if (X.th && r() < X.use.th) play(10, wpick(X.th), C.ch);
        if (X.sh && r() < X.use.sh) play(8, wpick(X.sh), C.sh, 0, lag);
        if (X.p2 && r() < X.use.p2) play(9, wpick(X.p2), C.p2, 1, lag);
        if (X.tm && r() < X.use.tm) { play(11, wpick(X.tm), null, 1); tomOn = has(11); }
    }
    // a cymbal on the first beat (when the groove has no ride of its own)
    if (!V.cy && r() < 0.75) add(7, 0, VO);
    // a fill at the end of the fourth bar: toms, or soft-to-loud hits on the clap or snare
    if (r() < 0.6) {
        if (tomOn && r() < 0.5) { add(11, when(58), VG); add(11, when(60), VO); add(11, when(62), VX); }
        else { add(back, when(61), VG); add(back, when(62), Math.round((VG + VO) / 2)); add(back, when(63), VO); }
    }
    if (!notes.length) { if (!quiet) status("Make a kit first (MAKE KIT), then + NEW CLIP."); return ""; }
    var name = "KISTJE " + (genre ? GENRES[genre].toLowerCase() + " " : "") + "beat " + (++beatN) + (swung && sw > 0.5 ? " swing" : "");
    n = at(h.t).getcount("clip_slots");
    for (s = 0; s < n; s++) if (Number(get1(h.t + " clip_slots " + s, "has_clip")) !== 1) { slot = h.t + " clip_slots " + s; break; }
    if (!slot) {
        at("live_set").call("create_scene", -1);
        slot = h.t + " clip_slots " + n;
    }
    at(slot).call("create_clip", 16);
    at(slot + " clip").set("name", name);
    at(slot + " clip").call("add_new_notes", { notes: notes });
    at(slot).call("fire");
    try { new LiveAPI("live_set view").set("highlighted_clip_slot", "id", Number(at(slot).id)); } catch (e) { }
    return name;
}
makeBeat.local = 1;

// ------------------------------------------------------------------ LOOPS: a top, hat, percussion, ride or clap loop
// Per genre and kind of loop: how often each 16th of the bar has a hit, how loud it is (dB under the loudest hit) and
// how late it comes (ms). Genres without a table of their own (hip hop, trap, drum & bass, lo-fi) use ANY.
// + NEW CLIP makes a MIDI clip with only the loop's pads. > WAV mixes the clicked clip of this track into a WAV file
// itself and puts it on an audio track per genre ("KISTJE house loops").
var LOOPKINDS = ["TOP", "HATS", "PERC", "RIDE", "CLAPS"];
var LOOPNAMES = ["top loop", "hat loop", "perc loop", "ride loop", "clap loop"];
var loopKind = 0, loopN = 0;
//            per genre (as GENRES), per kind [top, hat, perc, ride, clap]: [hit % per 16th, dB per 16th, ms late per 16th]
var LOOPDATA = [
    [[[65,66,93,61,96,56,93,63,80,70,92,61,95,57,93,59],[-12,-14,-3,-9,-2,-13,-2,-10,-12,-13,-3,-10,-2,-13,-3,-10],[0,2,0,2,0,2,0,3,0,2,0,2,0,3,0,3]],
     [[72,70,93,66,88,70,92,65,90,71,92,66,88,71,92,65],[-9,-12,-2,-8,-8,-11,-1,-9,-9,-11,-2,-8,-8,-11,-1,-8],[0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,2]],
     [[56,49,64,63,65,50,70,57,63,54,66,60,64,50,71,51],[-6,-9,-4,-4,-6,-9,-4,-6,-7,-8,-4,-4,-6,-10,-4,-7],[0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1]],
     [[71,37,75,44,80,37,79,40,81,39,75,42,79,38,76,40],[-5,-9,-1,-6,-5,-9,-1,-6,-5,-9,-1,-5,-5,-9,-1,-6],[0,1,0,1,0,1,0,1,0,0,0,1,0,1,0,1]],
     [[13,9,12,16,87,10,15,16,15,15,14,16,86,9,16,13],[-2,-7,-6,-3,0,-7,-3,-6,-3,-6,-4,-4,0,-6,-3,-5],[0,0,0,0,0,0,0,1,0,1,0,1,0,1,0,1]]],   // any (all genres)
    [[[68,69,93,57,91,63,92,54,77,70,91,60,92,62,91,54],[-10,-12,-2,-8,-2,-12,-2,-9,-11,-11,-2,-9,-2,-12,-2,-10],[0,0,0,1,0,1,0,0,0,1,0,1,0,1,0,0]],
     [[67,79,95,71,94,85,93,68,90,83,94,71,93,83,91,68],[-8,-9,-1,-8,-7,-10,-1,-7,-8,-10,-1,-8,-8,-10,-1,-7],[0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,1]],
     [[69,63,69,69,69,59,73,65,70,66,74,60,68,63,73,58],[-4,-5,-3,-4,-4,-6,-2,-4,-5,-8,-4,-5,-4,-6,-3,-6],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]],
     [[68,25,82,32,77,25,83,27,76,27,83,28,78,25,82,31],[-5,-8,-1,-4,-5,-7,-1,-4,-5,-8,-1,-4,-5,-6,-1,-4],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]],
     [[24,18,22,23,91,21,23,24,23,22,23,21,86,20,22,22],[-1,-4,-3,-4,0,-4,-3,-4,-2,-3,-2,-4,0,-4,-2,-4],[0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0]]],   // techno
    [[[64,52,99,51,100,38,100,59,76,57,99,50,99,45,99,50],[-12,-14,-3,-14,-1,-15,-3,-9,-11,-11,-3,-11,-1,-15,-3,-9],[0,15,1,15,0,15,1,16,1,7,1,14,0,15,1,16]],
     [[70,54,97,41,86,54,96,60,85,58,95,41,83,53,96,58],[-11,-15,-1,-13,-10,-15,-1,-10,-10,-14,-1,-12,-10,-14,-1,-11],[0,13,0,11,0,10,0,14,0,12,0,10,0,10,0,16]],
     [[56,44,68,76,75,42,86,68,64,56,65,68,64,42,86,60],[-7,-13,-4,-4,-6,-12,-3,-6,-7,-6,-4,-4,-7,-14,-2,-7],[0,10,0,10,0,10,0,11,0,10,0,12,0,9,0,12]],
     [[71,37,75,44,80,37,79,40,81,39,75,42,79,38,76,40],[-5,-9,-1,-6,-5,-9,-1,-6,-5,-9,-1,-5,-5,-9,-1,-6],[0,1,0,1,0,1,0,1,0,0,0,1,0,1,0,1]],
     [[4,3,12,19,100,9,2,15,11,21,13,16,100,2,15,7],[-5,-7,-7,-8,0,-2,-20,-8,-10,-5,-7,-6,0,-20,-7,-7],[-2,22,2,23,0,23,0,23,1,20,1,23,0,0,1,19]]],   // house
    [[[65,66,93,61,96,56,93,63,80,70,92,61,95,57,93,59],[-12,-14,-3,-9,-2,-13,-2,-10,-12,-13,-3,-10,-2,-13,-3,-10],[0,2,0,2,0,2,0,3,0,2,0,2,0,3,0,3]],
     [[72,70,93,66,88,70,92,65,90,71,92,66,88,71,92,65],[-9,-12,-2,-8,-8,-11,-1,-9,-9,-11,-2,-8,-8,-11,-1,-8],[0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,2]],
     [[56,49,64,63,65,50,70,57,63,54,66,60,64,50,71,51],[-6,-9,-4,-4,-6,-9,-4,-6,-7,-8,-4,-4,-6,-10,-4,-7],[0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1]],
     [[71,37,75,44,80,37,79,40,81,39,75,42,79,38,76,40],[-5,-9,-1,-6,-5,-9,-1,-6,-5,-9,-1,-5,-5,-9,-1,-6],[0,1,0,1,0,1,0,1,0,0,0,1,0,1,0,1]],
     [[13,9,12,16,87,10,15,16,15,15,14,16,86,9,16,13],[-2,-7,-6,-3,0,-7,-3,-6,-3,-6,-4,-4,0,-6,-3,-5],[0,0,0,0,0,0,0,1,0,1,0,1,0,1,0,1]]],   // hip hop (all genres)
    [[[65,66,93,61,96,56,93,63,80,70,92,61,95,57,93,59],[-12,-14,-3,-9,-2,-13,-2,-10,-12,-13,-3,-10,-2,-13,-3,-10],[0,2,0,2,0,2,0,3,0,2,0,2,0,3,0,3]],
     [[72,70,93,66,88,70,92,65,90,71,92,66,88,71,92,65],[-9,-12,-2,-8,-8,-11,-1,-9,-9,-11,-2,-8,-8,-11,-1,-8],[0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,2]],
     [[56,49,64,63,65,50,70,57,63,54,66,60,64,50,71,51],[-6,-9,-4,-4,-6,-9,-4,-6,-7,-8,-4,-4,-6,-10,-4,-7],[0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1]],
     [[71,37,75,44,80,37,79,40,81,39,75,42,79,38,76,40],[-5,-9,-1,-6,-5,-9,-1,-6,-5,-9,-1,-5,-5,-9,-1,-6],[0,1,0,1,0,1,0,1,0,0,0,1,0,1,0,1]],
     [[13,9,12,16,87,10,15,16,15,15,14,16,86,9,16,13],[-2,-7,-6,-3,0,-7,-3,-6,-3,-6,-4,-4,0,-6,-3,-5],[0,0,0,0,0,0,0,1,0,1,0,1,0,1,0,1]]],   // trap (all genres)
    [[[62,62,100,75,100,50,100,83,92,67,100,83,100,50,100,83],[-14,-14,-1,-7,-3,-13,-2,-8,-14,-13,-2,-9,-4,-18,-2,-10],[-1,-1,-1,5,0,1,-1,-1,0,1,-1,-1,0,6,-1,0]],
     [[79,83,96,85,82,88,92,79,92,79,96,83,81,91,92,72],[-18,-14,-1,-5,-17,-14,-1,-10,-17,-13,0,-5,-19,-14,-1,-10],[0,0,-2,3,0,0,-2,2,0,0,-3,2,0,0,-2,3]],
     [[39,57,59,80,76,65,75,64,55,57,60,65,78,56,66,55],[-18,-9,-8,-5,-10,-10,-6,-9,-16,-9,-2,-7,-12,-11,-3,-11],[0,0,1,0,0,1,2,2,0,2,0,0,0,-1,0,1]],
     [[71,37,75,44,80,37,79,40,81,39,75,42,79,38,76,40],[-5,-9,-1,-6,-5,-9,-1,-6,-5,-9,-1,-5,-5,-9,-1,-6],[0,1,0,1,0,1,0,1,0,0,0,1,0,1,0,1]],
     [[10,17,10,17,96,9,17,15,9,13,16,7,92,14,9,17],[-20,-4,-14,-1,0,-8,-4,-8,-13,-21,0,-20,0,-15,0,-9],[0,1,0,2,0,11,1,1,0,2,0,0,0,1,1,6]]],   // dub techno
    [[[65,66,93,61,96,56,93,63,80,70,92,61,95,57,93,59],[-12,-14,-3,-9,-2,-13,-2,-10,-12,-13,-3,-10,-2,-13,-3,-10],[0,2,0,2,0,2,0,3,0,2,0,2,0,3,0,3]],
     [[72,70,93,66,88,70,92,65,90,71,92,66,88,71,92,65],[-9,-12,-2,-8,-8,-11,-1,-9,-9,-11,-2,-8,-8,-11,-1,-8],[0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,2]],
     [[56,49,64,63,65,50,70,57,63,54,66,60,64,50,71,51],[-6,-9,-4,-4,-6,-9,-4,-6,-7,-8,-4,-4,-6,-10,-4,-7],[0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1]],
     [[71,37,75,44,80,37,79,40,81,39,75,42,79,38,76,40],[-5,-9,-1,-6,-5,-9,-1,-6,-5,-9,-1,-5,-5,-9,-1,-6],[0,1,0,1,0,1,0,1,0,0,0,1,0,1,0,1]],
     [[13,9,12,16,87,10,15,16,15,15,14,16,86,9,16,13],[-2,-7,-6,-3,0,-7,-3,-6,-3,-6,-4,-4,0,-6,-3,-5],[0,0,0,0,0,0,0,1,0,1,0,1,0,1,0,1]]],   // drum & bass (all genres)
    [[[65,66,93,61,96,56,93,63,80,70,92,61,95,57,93,59],[-12,-14,-3,-9,-2,-13,-2,-10,-12,-13,-3,-10,-2,-13,-3,-10],[0,2,0,2,0,2,0,3,0,2,0,2,0,3,0,3]],
     [[72,70,93,66,88,70,92,65,90,71,92,66,88,71,92,65],[-9,-12,-2,-8,-8,-11,-1,-9,-9,-11,-2,-8,-8,-11,-1,-8],[0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,2]],
     [[56,49,64,63,65,50,70,57,63,54,66,60,64,50,71,51],[-6,-9,-4,-4,-6,-9,-4,-6,-7,-8,-4,-4,-6,-10,-4,-7],[0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1]],
     [[71,37,75,44,80,37,79,40,81,39,75,42,79,38,76,40],[-5,-9,-1,-6,-5,-9,-1,-6,-5,-9,-1,-5,-5,-9,-1,-6],[0,1,0,1,0,1,0,1,0,0,0,1,0,1,0,1]],
     [[13,9,12,16,87,10,15,16,15,15,14,16,86,9,16,13],[-2,-7,-6,-3,0,-7,-3,-6,-3,-6,-4,-4,0,-6,-3,-5],[0,0,0,0,0,0,0,1,0,1,0,1,0,1,0,1]]],   // lo-fi (all genres)
    [[[59,58,96,39,99,39,98,48,72,68,98,38,97,44,98,40],[-16,-16,-2,-11,-2,-16,-2,-9,-16,-14,-2,-11,-2,-15,-2,-11],[0,6,0,9,0,5,1,11,0,9,0,6,0,6,1,8]],
     [[73,60,97,56,83,53,97,52,92,64,97,48,84,55,97,55],[-9,-15,-1,-9,-10,-14,-2,-9,-10,-14,-2,-8,-9,-14,-1,-9],[0,13,0,10,0,12,0,10,0,8,0,10,0,10,0,10]],
     [[50,42,65,62,72,38,70,62,61,54,67,62,61,43,69,57],[-9,-9,-3,-6,-7,-12,-7,-5,-12,-7,-3,-3,-6,-10,-7,-8],[0,10,1,9,0,7,0,6,0,8,1,8,0,6,1,9]],
     [[73,27,82,41,82,26,80,42,86,31,78,44,84,27,81,40],[-6,-13,-1,-8,-4,-10,-1,-8,-6,-13,-1,-8,-5,-11,-1,-9],[0,10,0,4,0,8,0,5,0,3,0,3,0,11,0,7]],
     [[7,6,8,9,96,7,10,18,7,14,7,13,93,9,12,12],[-8,-7,-8,-7,0,-9,-9,-5,-7,-6,-5,-7,0,-6,-6,-3],[0,7,0,14,0,7,0,12,0,17,0,13,0,6,0,5]]],   // tech house
    [[[67,77,96,70,99,60,96,68,85,75,97,66,98,61,95,63],[-15,-14,-3,-13,-1,-13,-4,-13,-15,-15,-3,-13,-1,-13,-4,-13],[0,2,1,2,0,2,1,2,0,2,1,3,0,3,1,2]],
     [[72,80,91,72,93,81,90,70,90,78,92,70,92,83,89,68],[-8,-9,-2,-7,-8,-8,-2,-8,-8,-9,-2,-7,-8,-8,-2,-8],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]],
     [[52,46,56,59,62,49,57,52,59,50,59,48,52,47,53,41],[-5,-8,-3,-6,-7,-2,-6,-4,-6,-12,-6,-5,-8,-9,-6,-7],[0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,1]],
     [[78,39,68,45,81,36,74,35,84,43,66,45,73,40,75,36],[-4,-9,0,-6,-5,-9,0,-6,-2,-9,-1,-4,-6,-9,-1,-6],[0,0,0,2,0,2,0,2,0,0,0,0,0,1,0,1]],
     [[15,12,14,16,83,12,17,14,16,15,16,17,82,13,16,15],[-2,-7,-4,-2,0,-8,-4,-6,-2,-7,-5,-3,0,-6,-4,-8],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]]],   // melodic techno
    [[[69,76,94,72,96,67,94,72,83,78,93,71,96,71,96,71],[-14,-16,-2,-12,-2,-16,-2,-11,-14,-16,-2,-12,-2,-15,-3,-12],[1,3,0,2,0,2,0,2,1,2,0,1,0,3,0,2]],
     [[73,78,93,75,89,80,90,77,91,80,90,74,87,77,91,76],[-9,-11,-2,-8,-7,-9,-2,-8,-9,-10,-2,-7,-9,-10,-2,-8],[0,0,0,1,0,0,0,1,0,0,-1,1,0,0,-1,1]],
     [[55,45,65,59,64,50,64,50,61,46,66,64,64,53,75,51],[-8,-8,-6,-4,-5,-8,-4,-6,-6,-8,-6,-6,-5,-12,-4,-9],[0,1,0,0,0,0,0,1,0,1,0,0,0,1,0,0]],
     [[71,42,65,52,80,49,73,45,82,45,67,47,83,44,68,43],[-3,-8,-2,-5,-6,-8,-1,-5,-3,-8,-2,-4,-4,-7,-2,-5],[0,-1,0,0,0,-1,0,0,0,-1,0,0,0,0,0,0]],
     [[13,9,10,19,91,7,14,13,11,15,14,20,90,7,15,11],[-6,-8,-12,-8,0,-19,-8,-8,-2,-7,-12,-6,0,-16,-5,-4],[1,0,0,6,0,0,0,2,0,0,0,4,0,0,0,0]]],   // melodic house
    [[[70,79,100,76,98,64,100,89,98,81,100,79,98,63,100,82],[-10,-9,-4,-5,-1,-15,-5,-8,-14,-10,-4,-11,-1,-10,-4,-8],[0,3,-1,5,0,1,-2,8,1,2,-2,4,0,19,-2,5]],
     [[63,87,93,80,80,82,89,90,96,79,89,86,82,87,90,86],[-12,-11,-2,-9,-8,-12,-2,-8,-11,-8,-2,-8,-12,-10,-2,-11],[0,0,0,1,0,0,0,0,0,0,0,2,0,1,1,0]],
     [[47,60,65,65,65,49,74,72,60,60,70,60,86,58,74,60],[-2,-8,-2,-2,-3,-11,-2,-6,-4,-6,-2,-4,-7,-6,-3,-6],[1,2,0,0,0,-2,-1,2,0,0,1,2,0,0,0,3]],
     [[71,37,75,44,80,37,79,40,81,39,75,42,79,38,76,40],[-5,-9,-1,-6,-5,-9,-1,-6,-5,-9,-1,-5,-5,-9,-1,-6],[0,1,0,1,0,1,0,1,0,0,0,1,0,1,0,1]],
     [[13,9,12,16,87,10,15,16,15,15,14,16,86,9,16,13],[-2,-7,-6,-3,0,-7,-3,-6,-3,-6,-4,-4,0,-6,-3,-5],[0,0,0,0,0,0,0,1,0,1,0,1,0,1,0,1]]],   // deep house
    [[[75,72,98,90,97,74,96,84,88,77,95,89,99,74,96,80],[-8,-14,-4,-6,-7,-11,-2,-10,-9,-12,-4,-7,-6,-11,-2,-10],[0,1,0,1,0,2,0,2,0,2,0,1,0,2,0,2]],
     [[76,78,91,81,86,77,92,74,91,76,90,83,84,78,92,75],[-6,-12,-2,-8,-6,-12,-2,-10,-7,-13,-2,-9,-6,-13,-2,-9],[0,1,0,1,0,2,0,2,0,2,0,1,0,2,0,2]],
     [[62,44,54,65,54,50,71,43,62,51,54,55,65,38,68,43],[-4,-10,-6,-4,-6,-10,-2,-6,-5,-14,-3,-4,-4,-8,-3,-7],[0,0,-1,0,0,0,0,0,0,0,-1,0,0,0,0,0]],
     [[67,34,73,39,73,33,78,43,76,34,72,41,82,39,71,39],[-7,-11,-2,-10,-6,-10,-2,-8,-7,-11,-1,-10,-6,-11,-2,-7],[0,2,0,5,0,6,0,3,0,1,0,4,0,4,0,4]],
     [[29,8,13,38,55,8,41,17,17,14,17,30,65,7,38,8],[-2,-14,-6,0,0,-18,-1,-6,-2,-8,-3,-2,0,-17,-1,-2],[0,-1,0,0,0,-1,0,0,0,0,0,0,0,0,0,1]]],   // afro house
    [[[61,91,98,43,95,66,92,54,74,89,96,51,93,65,91,51],[-13,-13,-2,-10,-1,-12,-2,-8,-14,-13,-3,-10,-1,-12,-2,-10],[1,1,1,0,0,1,1,3,2,0,0,1,0,0,1,2]],
     [[66,85,96,57,92,87,99,52,94,81,96,61,94,87,99,52],[-8,-8,-1,-6,-7,-8,-1,-5,-8,-8,-1,-6,-7,-8,-1,-6],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]],
     [[67,40,67,54,68,40,79,72,53,70,84,60,68,44,82,39],[-1,-2,-7,-2,-4,-17,-3,-6,-4,-3,-2,-2,-2,-6,-3,-2],[1,4,-1,2,0,0,0,2,0,0,-2,1,0,3,0,0]],
     [[71,37,75,44,80,37,79,40,81,39,75,42,79,38,76,40],[-5,-9,-1,-6,-5,-9,-1,-6,-5,-9,-1,-5,-5,-9,-1,-6],[0,1,0,1,0,1,0,1,0,0,0,1,0,1,0,1]],
     [[14,0,16,0,100,0,0,2,16,0,2,12,94,0,12,12],[-20,-20,-27,-20,-2,-20,-20,-20,-10,-20,-20,-20,-2,-20,-20,-20],[0,0,-1,0,0,0,0,0,-1,0,0,0,0,0,0,0]]],   // trance
    [[[72,55,87,67,97,46,89,62,83,58,90,61,95,49,90,63],[-9,-12,-2,-7,-3,-11,-2,-7,-11,-12,-2,-7,-4,-12,-2,-7],[0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0]],
     [[74,43,94,49,91,44,96,49,99,45,96,46,94,51,96,51],[-7,-10,-1,-9,-5,-10,-1,-10,-6,-9,-2,-9,-6,-11,-1,-10],[0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,1]],
     [[33,21,47,17,36,26,29,36,32,20,51,26,47,32,51,26],[-2,-15,-1,-3,-6,-10,-1,-2,-6,-9,-1,-3,-4,-4,-2,-1],[0,0,0,0,0,1,2,0,0,1,0,0,0,1,0,2]],
     [[70,60,85,63,85,62,90,56,83,60,81,56,81,58,88,57],[-4,-10,-1,-6,-7,-15,-1,-8,-5,-10,-1,-4,-8,-14,-1,-5],[0,2,0,4,0,5,0,7,0,2,1,2,0,3,0,4]],
     [[0,0,0,4,85,0,4,8,0,5,4,0,99,1,9,6],[-20,-20,-20,-20,0,-20,-20,-4,-20,-20,-20,-20,0,-20,-2,-20],[0,0,0,0,0,0,0,7,0,0,0,0,0,0,2,0]]],   // indie dance
    [[[58,65,81,68,97,55,79,76,76,78,74,66,90,59,74,69],[-10,-17,-6,-14,-1,-16,-6,-11,-12,-13,-4,-10,-2,-16,-4,-13],[0,9,0,12,0,12,1,12,0,8,0,6,0,12,0,13]],
     [[64,63,97,63,86,61,90,68,91,62,92,61,83,64,94,62],[-11,-16,-1,-10,-14,-14,-1,-12,-10,-16,-1,-11,-14,-16,-1,-11],[0,4,0,4,0,2,0,3,0,2,0,4,0,1,0,4]],
     [[51,53,66,60,54,49,78,61,58,59,72,63,53,61,63,52],[-11,-8,-3,-2,-9,-11,-3,-3,-12,-8,-2,-5,-8,-6,-7,-7],[0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0]],
     [[75,55,83,72,99,57,90,71,87,53,90,64,98,63,78,70],[-1,-9,-5,-10,-3,-10,-2,-8,-4,-6,-4,-9,-2,-11,-1,-7],[0,2,0,0,0,0,0,0,0,1,0,1,0,0,0,0]],
     [[2,0,1,2,94,2,7,16,4,24,8,5,89,0,8,14],[-20,-20,-20,-20,0,-20,-1,-4,-20,-4,-1,-10,0,-20,-3,-5],[0,0,0,0,0,0,0,4,0,1,0,1,0,0,0,0]]]   // breaks
];
// the pads of each loop: pad, kind (0 top, 1 hat, 2 perc, 3 ride, 4 clap), how busy (x the hit chance),
// how often the lane plays at all, off = only between the beats
var LOOPLANES = [
    [{ p: 4, k: 1, d: 1, use: 1 }, { p: 8, k: 0, d: 0.8, use: 0.8 }, { p: 5, k: 2, d: 0.5, use: 0.6 }, { p: 10, k: 0, d: 0.6, use: 0.5 }],
    [{ p: 4, k: 1, d: 1, use: 1 }, { p: 10, k: 1, d: 0.7, use: 0.6 }, { p: 8, k: 0, d: 0.9, use: 0.7 }, { p: 6, k: 1, d: 0.6, use: 0.5, off: 1 }],
    [{ p: 5, k: 2, d: 1, use: 1 }, { p: 9, k: 2, d: 0.8, use: 0.8 }, { p: 11, k: 2, d: 0.35, use: 0.4 }, { p: 1, k: 2, d: 0.3, use: 0.4 }],
    [{ p: 7, k: 3, d: 1, use: 1 }, { p: 8, k: 1, d: 0.6, use: 0.6 }],
    [{ p: 3, k: 4, d: 1, use: 1 }, { p: 2, k: 4, d: 0.5, use: 0.6 }, { p: 1, k: 4, d: 0.3, use: 0.4 }]];
function loop_in(v) { loopKind = Math.max(0, Math.min(LOOPKINDS.length - 1, Number(v) || 0)); }
// the CLIP menu: 0 = a starter beat, 1 ... 5 = a loop (top, hats, perc, ride, claps)
var clipKind = 0;
var CLIPWORDS = ["beat", "top", "hats", "perc", "ride", "claps"];
function clipkind_in(v) { clipKind = Math.max(0, Math.min(LOOPKINDS.length, Number(v) || 0)); if (clipKind) loopKind = clipKind - 1; srcShow(); }
// SPLIT BEAT (outlet 14) and > WAV (outlet 15) are grey with no usable clip clicked; SPLIT also with a clip that has
// no part to take out. + NEW CLIP is always on.
var btnLast = "";
function buttons(sel) {
    var sp = sel && splitParts(sel).length ? 1 : 0, w = sel ? 1 : 0;
    var k = sp + "" + w;
    if (k === btnLast) return;
    btnLast = k;
    outlet(14, sp);
    outlet(15, w);
    dlog("SPLIT " + (sp ? "on" : "grey") + ", > WAV " + (w ? "on" : "grey"));
}
buttons.local = 1;
var srcLast = "";
var srcTask = new Task(function () { srcShow(); });
// the line under CLICKED CLIP: the clip SPLIT BEAT and > WAV work on. It follows the clip you click: Live cannot report
// the selected clip slot itself, so KISTJE listens to what changes with it (the clip shown below, the selected scene
// and track); nothing is polled
var srcApis = [], srcSeen = 0;
function srcWatch() {
    var props = ["detail_clip", "selected_scene", "selected_track"], i;
    for (i = 0; i < props.length; i++) {
        try {
            var a = new LiveAPI(function (x) { srcSeen++; srcTask.cancel(); srcTask.schedule(30); }, "live_set view");
            a.property = props[i];
            srcApis.push(a);
        } catch (e) { }
    }
    srcShow();
}
srcWatch.local = 1;
function srcShow() {
    if (!ready) return;
    var sel = selectedClip(home());
    var t = sel ? sel.name : selWhy === "other" ? "clip on another track" : selWhy === "audio" ? "audio clip: click a MIDI one" : "click a clip";
    t = String(t);
    if (t.length > 24) t = t.substr(0, 11).replace(/\s+$/, "") + "..." + t.substr(t.length - 10).replace(/^\s+/, "");
    buttons(sel);
    if (t !== srcLast) { srcLast = t; outlet(12, "set", t); dlog("CLICKED CLIP line: " + t + " (Live told KISTJE " + srcSeen + "x)"); }
}
srcShow.local = 1;
// the notes of a new four-bar loop: [{p, t (beats), db}]; one bar is drawn from the chances, bars 2 and 3
// repeat it, bar 4 changes a little
function loopNotes() {
    var D = LOOPDATA[genre] || LOOPDATA[0], r = Math.random, out = [], L = LOOPLANES[loopKind], i, s, b;
    var B = BEATS[genre], bpm = tempo();
    var swung = swingMode === 2 ? 1 : swingMode === 1 ? 0 : (r() < Math.max(B.swp, 0.5) ? 1 : 0);
    for (i = 0; i < L.length; i++) {
        var ln = L[i], M = D[ln.k], u = 0.3 + 0.5 * r(), bar = [], n = 0;
        if (!pads[ln.p].np || (i > 0 && r() > ln.use)) continue;
        for (s = 0; s < 16; s++) {
            var P = M[0][s] / 100 * ln.d;
            bar[s] = (!ln.off || s % 4 === 2) && P + (r() - 0.5) * 0.3 > u ? 1 : 0;
            n += bar[s];
        }
        if (n < 2) for (s = 2; s < 16; s += 4) bar[s] = M[0][s] >= 50 ? 1 : bar[s];      // at least the offbeats it has
        for (b = 0; b < 4; b++) for (s = 0; s < 16; s++) {
            var on = bar[s];
            if (b === 3 && on && r() < 0.15) on = 0;
            if (b === 3 && !on && r() < 0.2 * M[0][s] / 100) on = 1;
            if (!on) continue;
            // late: the table's lateness (SWING Auto), the genre's swing (On) or none (Off)
            var ms = swingMode === 1 ? 0 : M[2][s];
            if (swingMode === 2 || (swingMode === 0 && swung)) ms = Math.max(ms, s % 2 ? (B.sw - 0.5) * 0.5 * 60000 / bpm : 0);
            if (swingMode === 0 && !swung) ms = Math.min(ms, 3);
            var t = b * 4 + s / 4 + Math.max(-0.06, Math.min(0.12, ms * bpm / 60000));
            out.push({ p: ln.p, t: t, db: Math.max(-30, Math.min(0, M[1][s] + (r() - 0.5) * 2)) });
        }
    }
    return { notes: out, swung: swung };
}
loopNotes.local = 1;
function velOf(db) { return Math.max(20, Math.min(127, Math.round(118 + 3.2 * db))); }
velOf.local = 1;
function dbOf(v) { return Math.max(-30, Math.min(3, (v - 118) / 3.2)); }
dbOf.local = 1;
// put notes [{p, t, db}] into the next empty clip slot of KISTJE's track; returns {slot, name} or null
function loopClip(L, quiet) {
    var h = home(), s, n, slot = "", i, notes = [];
    if (!h || !L.notes.length) { if (!quiet) status("Make a kit first (MAKE KIT): the loop needs samples on " + loopPads() + "."); return null; }
    n = at(h.t).getcount("clip_slots");
    for (s = 0; s < n; s++) if (Number(get1(h.t + " clip_slots " + s, "has_clip")) !== 1) { slot = h.t + " clip_slots " + s; break; }
    if (!slot) { at("live_set").call("create_scene", -1); slot = h.t + " clip_slots " + n; }
    for (i = 0; i < L.notes.length; i++) notes.push({ pitch: PADS[L.notes[i].p].note, start_time: L.notes[i].t, duration: 0.2, velocity: velOf(L.notes[i].db) });
    at(slot).call("create_clip", 16);
    var name = loopName(L);
    at(slot + " clip").set("name", name);
    at(slot + " clip").call("add_new_notes", { notes: notes });
    at(slot).call("fire");
    try { new LiveAPI("live_set view").set("highlighted_clip_slot", "id", Number(at(slot).id)); } catch (e) { }
    return { slot: slot, name: name };
}
loopClip.local = 1;
function loopName(L) { return "KISTJE " + (genre ? GENRES[genre].toLowerCase() + " " : "") + LOOPNAMES[loopKind] + " " + (++loopN) + (L.swung ? " swing" : ""); }
loopName.local = 1;
function loopPads() {
    var L = LOOPLANES[loopKind], out = [];
    for (var i = 0; i < L.length; i++) out.push(PADS[L[i].p].n);
    return out.join(", ");
}
loopPads.local = 1;
function loopclip(pre) {
    var c = loopClip(loopNotes(), 0);
    if (c) status((pre || "") + "New " + LOOPNAMES[loopKind] + ": \"" + c.name + "\". Only " + loopPads() + " play. > WAV turns it into audio.");
}
// the notes of a selected clip that belong to the loop kind chosen in CLIP: {beat: it has the kick, keep: [notes]}
function kindNotes(sel, kind) {
    var L = LOOPLANES[kind === undefined ? loopKind : kind], want = [], keep = [], beat = 0, i, p;
    for (i = 0; i < L.length; i++) want.push(L[i].p);
    if (sel) for (i = 0; i < sel.notes.length; i++) {
        p = padOfNote(sel.notes[i].pitch);
        if (want.indexOf(p) >= 0) keep.push(sel.notes[i]);
        if (p === 0) beat = 1;
    }
    return { beat: beat, keep: keep };
}
kindNotes.local = 1;
// + NEW CLIP: a new starter beat (Beat) or a new loop with the genre's groove; it plays and is selected
function newclipDo() { if (clipKind) loopclip(""); else beatclip(); }
// SPLIT BEAT: the parts of the clicked clip, one per loop kind: [{k, keep}]. A part is there when the clip plays its
// main pad (the first of LOOPLANES: closed hat, closed hat, percussion, cymbal, clap); a part with the same notes as
// one before it, or with all of the clip's notes, is left out
function splitParts(sel) {
    var out = [], seen = {}, k, K, i, sig, ps;
    if (!sel || !sel.notes.length || !kindNotes(sel, 0).beat) return out;      // a beat: it has the kick
    for (k = 0; k < LOOPKINDS.length; k++) {
        K = kindNotes(sel, k);
        if (!K.keep.length || K.keep.length === sel.notes.length) continue;
        ps = [];
        for (i = 0; i < K.keep.length; i++) { var p = padOfNote(K.keep[i].pitch); if (ps.indexOf(p) < 0) ps.push(p); }
        if (ps.indexOf(LOOPLANES[k][0].p) < 0) continue;
        sig = ps.sort().join(",");
        if (seen[sig]) continue;
        seen[sig] = 1;
        out.push({ k: k, keep: K.keep });
    }
    return out;
}
splitParts.local = 1;
function splitDo() {
    var h = home(), sel = selectedClip(h);
    if (!sel) { status(selWhy === "other" ? "SPLIT BEAT: that clip is on another track. Click a beat clip on KISTJE's own track." : "SPLIT BEAT: click a beat clip of this track first."); return; }
    var parts = splitParts(sel), names = [], i;
    if (!parts.length) { status("\"" + sel.name + "\" is no beat (no kick in it): click a beat clip to split."); return; }
    for (i = 0; i < parts.length; i++) {
        var c = takeOut(h, sel, parts[i].keep, CLIPWORDS[parts[i].k + 1]);
        if (c) names.push(CLIPWORDS[parts[i].k + 1]);
    }
    status("\"" + sel.name + "\" split into " + names.join(", ") + " (new clips below it). Click one and > WAV for audio.");
}
splitDo.local = 1;
// a copy of the selected clip with only some of its notes, in the next empty clip slot; returns its name. It does not
// play and the beat stays selected.
function takeOut(h, sel, keep, word) {
    var n = at(h.t).getcount("clip_slots"), s, slot = "", notes = [], i;
    for (s = 0; s < n; s++) if (Number(get1(h.t + " clip_slots " + s, "has_clip")) !== 1) { slot = h.t + " clip_slots " + s; break; }
    if (!slot) { at("live_set").call("create_scene", -1); slot = h.t + " clip_slots " + n; }
    for (i = 0; i < keep.length; i++) {
        var k = keep[i];
        notes.push({ pitch: k.pitch, start_time: k.start_time, duration: k.duration || 0.2, velocity: k.velocity, mute: k.mute ? 1 : 0 });
    }
    var name = sel.name + " - " + word;
    at(slot).call("create_clip", sel.len);
    at(slot + " clip").set("name", name);
    at(slot + " clip").call("add_new_notes", { notes: notes });
    return name;
}
takeOut.local = 1;

// + NEW CLIP, SPLIT BEAT and > WAV: what was asked and what came of it go into the debug log
var clipLog = 0;
newclipDo.local = 1;
wavDo.local = 1;
function clipAsk(what) { dlog(what + " pressed (CLIP " + CLIPWORDS[clipKind] + ", line: " + srcLast + ")"); }
clipAsk.local = 1;
function newclip() { clipAsk("+ NEW CLIP"); clipLog = 1; try { newclipDo(); } finally { clipLog = 0; } srcShow(); }
function split() { clipAsk("SPLIT BEAT"); clipLog = 1; try { splitDo(); } finally { clipLog = 0; } srcShow(); }
function wav() { clipAsk("> WAV"); clipLog = 1; try { wavDo(); } finally { clipLog = 0; } }
// ------------------------------------------------------------------ WAV: KISTJE mixes a clip into an audio file
// Each sample is read the way the pad plays it (MIX READY: its gain, low cut, tail and fade; the kick tuned to the key),
// placed at its notes with the note's loudness, the open hat stopped by the closed hat, the tails of the last notes
// wrapped to the start (so the loop runs on without a gap), the whole made 1 dB under full scale. The KIT SOUND devices
// after the Drum Rack are not in it. Saved in User Library > Samples (or next to KISTJE), then put on an audio track.
var wavJob = null, srcBuf = null, mixBuf = null;
var wavTask = new Task(function () { wavPoll(); });
function wavDo() {
    if (wavJob) { status("WAV: still busy with the last one ..."); return; }
    // the sample rate the file gets: the one of KISTJE's mix buffer (Live's audio rate)
    try {
        if (!mixBuf) mixBuf = new Buffer("kistje_mix");
        mixBuf.send("sizeinsamps", 44100);
        var bms = Number(mixBuf.length());
        WAVSR = bms > 0 ? Math.round(44100 / (bms / 1000)) : 44100;
    } catch (e) { WAVSR = 44100; }
    var h = home(), sel = selectedClip(h), notes = [], len = 16, name, i;
    if (!sel) { status(selWhy === "other" ? "> WAV: that clip is on another track. Click a clip on KISTJE's own track." : "> WAV: click a clip of this track first (or + NEW CLIP)."); return; }
    len = Math.max(1, Math.min(64, sel.len));
    for (i = 0; i < sel.notes.length; i++) {
        var p = padOfNote(sel.notes[i].pitch), q = sel.notes[i];
        if (p >= 0 && pads[p].mp && q.start_time < len && !q.mute) notes.push({ p: p, t: q.start_time, db: dbOf(q.velocity) });
    }
    name = sel.name;
    if (!notes.length) { status("WAV: the selected clip plays none of KISTJE's pads."); return; }
    var need = [];
    for (i = 0; i < notes.length; i++) if (need.indexOf(notes[i].p) < 0) need.push(notes[i].p);
    wavJob = { notes: notes, len: len, name: name, need: need, i: -1, snd: {}, bpm: tempo(), hid: 0 };
    status("WAV: mixing \"" + name + "\" ...");
    if (helper && wavHelper(wavJob)) return;
    wavNext();
}
// the helper mixes and writes it: what each pad plays (as readPad() works it out) and where the file goes
function wavHelper(J) {
    var pp = {}, i, p, q;
    for (i = 0; i < J.need.length; i++) {
        p = J.need[i];
        if (!pads[p].np) return 0;
        q = padPlay(p, J.bpm);
        q.np = pads[p].np;
        pp[p] = q;
    }
    J.file = wavPath(J.name);
    if (!J.file.np || J.file.np === J.file.mp) return 0;          // no native path: KISTJE writes it itself
    J.hid = ++hId;
    hMark();
    outlet(10, "wav", J.hid, hEnc(JSON.stringify({ sr: WAVSR, bpm: J.bpm, len: J.len, notes: J.notes, pads: pp, out: J.file.np })));
    return 1;
}
wavHelper.local = 1;
function padPlay(p, bpm) {
    var G = GEN[genre];
    return { mix: mixReady ? 1 : 0, lvl: TARGET + LEVEL[p], kick: p === 0 ? 1 : 0, key: keyRoot(),
             tail: mixReady ? G.tail[p] * 60 / bpm : 4, hz: mixReady ? (LOWCUT[genre] ? LOWCUT[genre][p] : HIPASS[p] * G.hp) : 0 };
}
padPlay.local = 1;
// the clip selected in Session View when it is on KISTJE's track and holds notes: {name, len, notes}
// why selectedClip() found nothing: "" (no slot selected), "empty", "other" (a clip on another track), "audio"
var selWhy = "";
function selectedClip(h) {
    selWhy = "";
    if (!h) return null;
    try {
        var r = new LiveAPI("live_set view").get("highlighted_clip_slot"), id = r && r.length > 1 ? Number(r[1]) : 0;
        if (!id) return null;
        var sl = new LiveAPI("id " + id), path = String(sl.unquotedpath || sl.path || "").replace(/"/g, "");
        selWhy = Number(get1(path, "has_clip")) !== 1 ? "empty" : "";
        if (path.indexOf(h.t + " clip_slots ") !== 0) { if (!selWhy) selWhy = "other"; return null; }
        if (selWhy) return null;
        if (Number(get1(path + " clip", "is_midi_clip")) !== 1) { selWhy = "audio"; return null; }
        var c = new LiveAPI(path + " clip"), len = Number(c.get("length")) || 16, raw = c.call("get_notes_extended", 0, 128, 0, len);
        var d = JSON.parse(String(raw));
        return { name: nameOf(path + " clip") || "clip", len: len, notes: d.notes || [] };
    } catch (e) { return null; }
}
selectedClip.local = 1;
function padOfNote(n) { for (var p = 0; p < NPADS; p++) if (PADS[p].note === Number(n)) return p; return -1; }
padOfNote.local = 1;
// load the next sample of the job into kistje_src; when all are read: mix
function wavNext() {
    var J = wavJob;
    J.i++;
    if (J.i >= J.need.length) { wavMix(); return; }
    J.t0 = Date.now();
    wavTask.cancel();
    wavTask.schedule(10);
    try {
        if (!srcBuf) srcBuf = new Buffer("kistje_src");
        srcBuf.send("sizeinsamps", 0);
        srcBuf.send("replace", pads[J.need[J.i]].mp);
    } catch (e) { }
}
wavNext.local = 1;
function wavPoll() {
    var J = wavJob, n = 0;
    if (!J) return;
    try { n = Number(srcBuf.framecount()); } catch (e) { n = 0; }
    if (n <= 0 && Date.now() - J.t0 < 3000) { wavTask.schedule(20); return; }
    if (n > 0) J.snd[J.need[J.i]] = readPad(J.need[J.i], n, J.bpm);
    wavNext();
}
wavPoll.local = 1;
// buffer~ kistje_src has read its file
function srcdone() { if (wavJob && !wavJob.hid && wavJob.i >= 0) { wavTask.cancel(); wavTask.schedule(1); } }
var WAVSR = 44100;
// the sound of pad p as it plays (from the samples in kistje_src): {L, R} at WAVSR
function readPad(p, n, bpm) {
    var ms = 0, sr = WAVSR, ch = 1, i;
    try { ms = Number(srcBuf.length()); ch = Number(srcBuf.channelcount()); } catch (e) { }
    if (ms > 0) sr = n / (ms / 1000);
    var f = measure(srcBuf, n, sr), G = GEN[genre];
    var gain = mixReady ? Math.max(-24, Math.min(24, TARGET + LEVEL[p] - f.loud)) : 0, st = 0;
    if (p === 0 && mixReady && f.f0 > 0) {
        st = ((keyRoot() - Math.round(69 + 12 * Math.log(f.f0 / 440) / Math.LN2)) % 12 + 12) % 12;
        if (st > 6) st -= 12;
    }
    var rate = sr / WAVSR * Math.pow(2, st / 12);
    var tailS = mixReady ? G.tail[p] * 60 / bpm : 4, lenS = Math.min(n / sr / Math.pow(2, st / 12), 4);
    var cut = mixReady && lenS * 1000 > tailS * 1000 * 1.15, outLen = Math.floor((cut ? tailS : lenS) * WAVSR);
    var a = buf2(1, n), b = ch > 1 ? buf2(2, n) : a, L = [], R = [], g = Math.pow(10, gain / 20);
    for (i = 0; i < outLen; i++) {
        var x = i * rate, k = Math.floor(x), fr = x - k;
        if (k + 1 >= n) break;
        L.push((a[k] + (a[k + 1] - a[k]) * fr) * g);
        R.push((b[k] + (b[k + 1] - b[k]) * fr) * g);
    }
    // the fade at the end of a cut tail (as Simpler's Fade Out: the last 35 %)
    if (cut) { var fl = Math.floor(L.length * 0.35); for (i = 0; i < fl; i++) { var w = i / fl; L[L.length - 1 - i] *= w; R[R.length - 1 - i] *= w; } }
    // the low cut: two 12 dB high pass filters = 24 dB, as Simpler's filter
    var hz = LOWCUT[genre] ? LOWCUT[genre][p] : HIPASS[p] * G.hp;
    if (mixReady && hz > 0) { highpass(L, hz); highpass(L, hz); highpass(R, hz); highpass(R, hz); }
    return { L: L, R: R };
}
readPad.local = 1;
function buf2(c, n) { var out = [], k, s; for (k = 0; k < n; k += 65536) { s = srcBuf.peek(c, k, Math.min(65536, n - k)); out = out.concat(s.length !== undefined ? Array.prototype.slice.call(s) : [s]); } return out; }
buf2.local = 1;
function highpass(x, hz) {
    var w = 2 * Math.PI * Math.min(hz, WAVSR * 0.45) / WAVSR, cs = Math.cos(w), al = Math.sin(w) / (2 * 0.7071);
    var b0 = (1 + cs) / 2, b1 = -(1 + cs), b2 = (1 + cs) / 2, a0 = 1 + al, a1 = -2 * cs, a2 = 1 - al;
    var x1 = 0, x2 = 0, y1 = 0, y2 = 0, i, y;
    for (i = 0; i < x.length; i++) {
        y = (b0 * x[i] + b1 * x1 + b2 * x2 - a1 * y1 - a2 * y2) / a0;
        x2 = x1; x1 = x[i]; y2 = y1; y1 = y; x[i] = y;
    }
}
highpass.local = 1;
function wavMix() {
    var J = wavJob, N = Math.round(J.len * 60 / J.bpm * WAVSR), L = [], R = [], i, k, e;
    for (i = 0; i < N; i++) { L.push(0); R.push(0); }
    var ns = J.notes.slice().sort(function (a, b) { return a.t - b.t; });
    for (i = 0; i < ns.length; i++) {
        var nt = ns[i], snd = J.snd[nt.p];
        if (!snd) continue;
        var start = Math.round(nt.t * 60 / J.bpm * WAVSR), end = snd.L.length, g = Math.pow(10, nt.db / 20);
        // the open hat stops when the closed hat (or the next open hat) plays
        if (nt.p === 6 || nt.p === 4) for (k = i + 1; k < ns.length; k++) if ((ns[k].p === 4 || ns[k].p === 6) && ns[k].t > nt.t) { end = Math.min(end, Math.round((ns[k].t - nt.t) * 60 / J.bpm * WAVSR)); break; }
        for (e = 0; e < end; e++) {
            var w = end - e < 88 && end < snd.L.length ? (end - e) / 88 : 1, at2 = (start + e) % N;
            L[at2] += snd.L[e] * g * w; R[at2] += snd.R[e] * g * w;
        }
    }
    var pk = 0;
    for (i = 0; i < N; i++) pk = Math.max(pk, Math.abs(L[i]), Math.abs(R[i]));
    var norm = pk > 0 ? Math.pow(10, -1 / 20) / pk : 1;
    for (i = 0; i < N; i++) { L[i] *= norm; R[i] *= norm; }
    try {
        if (!mixBuf) mixBuf = new Buffer("kistje_mix");
        mixBuf.send("sizeinsamps", N);
        for (k = 0; k < N; k += 16384) {
            mixBuf.poke(1, k, L.slice(k, Math.min(N, k + 16384)));
            mixBuf.poke(2, k, R.slice(k, Math.min(N, k + 16384)));
        }
        var file = wavPath(J.name);
        mixBuf.send("writewave", file.mp);
        wavJob = null;
        var where = putWav(file.np, J.name);
        status("WAV: \"" + file.name + "\" is saved in " + file.where + (where ? " and is on the track \"" + where + "\"." : ". Drag it onto an audio track."));
    } catch (e2) {
        wavJob = null;
        status("WAV: could not write the file (" + e2 + ").");
    }
}
wavMix.local = 1;
// where the WAV goes: User Library > Samples when it is there, else next to KISTJE
var nativeWant = null;
function wavPath(name) {
    var dd = deviceDir(), k = dd.indexOf("/User Library"), dir = dd, where = "the KISTJE folder";
    if (k > 0) {
        var ulib = dd.substr(0, k + "/User Library".length);
        if (subfolders(ulib).indexOf("Samples") >= 0) { dir = ulib + "/Samples"; where = "User Library > Samples"; }
    }
    var fn = clean_label(name).replace(/[\/\\:*?"<>|]/g, " ") + " " + Math.round(tempo()) + " BPM.wav", mp = dir + "/" + fn, np = "";
    nativeWant = function (p) { np = p; };
    outlet(4, mp);
    nativeWant = null;
    return { mp: mp, np: np || mp, name: fn, where: where };
}
wavPath.local = 1;
// the WAV on the audio track of the genre ("KISTJE house loops"; "KISTJE loops" with no genre), made after the other
// KISTJE loops tracks or right after KISTJE's track when it is not there; the next empty slot
function putWav(np, name) {
    try {
        var h = home(), n = at("live_set").getcount("tracks"), t = "", i, s, last = -1, nm;
        var want = "KISTJE " + (genre ? GENRES[genre].toLowerCase() + " " : "") + "loops";
        for (i = 0; i < n; i++) {
            nm = nameOf("live_set tracks " + i);
            if (!/^KISTJE .*loops$|^KISTJE loops$/.test(nm) || Number(get1("live_set tracks " + i, "has_audio_input")) !== 1) continue;
            last = i;
            if (nm === want) { t = "live_set tracks " + i; break; }
        }
        if (!t) {
            // a new track for this genre, after the other KISTJE loops tracks (or right after KISTJE's track)
            var ti = last >= 0 ? last + 1 : (h ? Number(/tracks (\d+)/.exec(h.t)[1]) + 1 : -1);
            at("live_set").call("create_audio_track", ti);
            t = "live_set tracks " + (ti < 0 ? at("live_set").getcount("tracks") - 1 : ti);
            at(t).set("name", want);
        }
        var m = at(t).getcount("clip_slots"), slot = "";
        for (s = 0; s < m; s++) if (Number(get1(t + " clip_slots " + s, "has_clip")) !== 1) { slot = t + " clip_slots " + s; break; }
        if (!slot) { at("live_set").call("create_scene", -1); slot = t + " clip_slots " + m; }
        at(slot).call("create_audio_clip", np);
        if (Number(get1(slot, "has_clip")) === 1) {
            at(slot + " clip").set("name", name);
            at(slot + " clip").set("warping", 1);
            at(slot + " clip").set("looping", 1);
        }
        return nameOf(t);
    } catch (e) { return ""; }
}
putWav.local = 1;

// ------------------------------------------------------------------ favourites (hearts), for every Set
var hearts = [];                    // {p, f, d, np, mp}
function heartFile() { var d = deviceDir(); return d ? d + "/kistje_hearts.txt" : ""; }
heartFile.local = 1;
function readHearts() {
    var fn = heartFile(), f, line, w;
    hearts = [];
    if (!fn) return;
    try {
        f = new File(fn, "read");
        if (!f.isopen) return;
        while (f.position < f.eof) {
            line = String(f.readline(4096) || "").replace(/[\r\n]+$/, "");
            w = line.split("\t");
            if (w.length >= 5 && w[2]) hearts.push({ p: Number(w[0]), f: w[1], np: w[2], mp: w[3], d: w[4] });
        }
        f.close();
    } catch (e) { }
}
readHearts.local = 1;
function writeHearts() {
    var fn = heartFile(), f, i;
    if (!fn) return;
    try {
        f = new File(fn, "write", "TEXT");
        if (!f.isopen) return;
        f.eof = 0;
        for (i = 0; i < hearts.length; i++)
            f.writeline([hearts[i].p, hearts[i].f, hearts[i].np, hearts[i].mp, hearts[i].d].join("\t"));
        f.close();
    } catch (e) { }
}
writeHearts.local = 1;
function hearted(p) {
    if (!pads[p].np) return 0;
    for (var i = 0; i < hearts.length; i++) if (hearts[i].np === pads[p].np && hearts[i].p === p) return 1;
    return 0;
}
hearted.local = 1;

// ------------------------------------------------------------------ display
function padView() {
    var out = [], i;
    for (i = 0; i < NPADS; i++)
        out.push({ n: PADS[i].n, note: PADS[i].note, s: pads[i].f, d: pads[i].d, l: pads[i].l, o: pads[i].o, h: hearted(i), m: pads[i].m ? 1 : 0 });
    return out;
}
padView.local = 1;
function show() {
    var D = { pads: padView(), folder: (folder.mp || fromHearts) ? 1 : 0, kit: 0, fresh: fresh, n: ++showN, k: "ABC".charAt(curKit) };
    fresh = [];
    for (var i = 0; i < NPADS; i++) if (pads[i].np) D.kit = 1;
    var s = enc(JSON.stringify(D));
    if (s === lastView) return;
    lastView = s;
    outlet(0, "json", s);
}
show.local = 1;
var lastMsg = "", fresh = [], showN = 0;
function status(s) { lastMsg = s; outlet(1, "set", s); if (clipLog || /^WAV: /.test(s)) dlog("  " + s); }
status.local = 1;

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
// the folder picked last, next to the device too: a KISTJE that has none of its own (a new one, or a Set saved by an
// older version) starts with it
function lastFile() { var d = deviceDir(); return d ? d + "/kistje_last.txt" : ""; }
function writeLast() {
    var fn = lastFile(), f;
    if (!fn || !folder.mp) return;
    try { f = new File(fn, "write", "TEXT"); if (!f.isopen) return; f.eof = 0; f.writeline(folder.mp); f.close(); } catch (e) { }
}
writeLast.local = 1;
function readLast() {
    var fn = lastFile(), f, line = "";
    if (!fn) return "";
    try { f = new File(fn, "read"); if (!f.isopen) return ""; line = String(f.readline(4096) || "").replace(/[\r\n]+$/, ""); f.close(); } catch (e) { }
    return line;
}
readLast.local = 1;
// pads that know nothing while the Drum Rack has samples (a Set saved by an older version): take them from the rack
function adoptRack() {
    var h = home(), rack = h ? findRack(h) : "", p, n = 0;
    if (!rack) return 0;
    for (p = 0; p < NPADS; p++) if (pads[p].np) return 0;
    for (p = 0; p < NPADS; p++) {
        var ch = padChain(rack, p, 0), sm = ch ? padSimpler(ch, 0) : null, np = sm && sm.p ? samplePath(sm.p) : "";
        if (!np) continue;
        pads[p].np = np; pads[p].mp = maxOf(np); pads[p].f = stem(np); pads[p].d = lastPart(parentOf(np)); n++;
    }
    if (n) store();
    return n;
}
adoptRack.local = 1;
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
// Live's own list of Places (UserFolderInfo) and installed packs (LibrarySliceInfo), from Library.cfg in the
// newest "Live x.y.z" folder of Live's preferences. Read only; nothing is changed there.
function livePlaces() {
    var out = { places: [], packs: [] }, dd = deviceDir(), k = dd.indexOf("/Music/"), i, best = "", bv = -1;
    if (k < 0) return out;
    var prefs = dd.substr(0, k) + "/Library/Preferences/Ableton", vs = subfolders(prefs);
    for (i = 0; i < vs.length; i++) {
        var m = /^Live (\d+)\.(\d+)(?:\.(\d+))?/.exec(vs[i]);
        if (!m) continue;
        var v = Number(m[1]) * 1e6 + Number(m[2]) * 1e3 + Number(m[3] || 0);
        if (v > bv) { bv = v; best = vs[i]; }
    }
    if (!best) return out;
    var f, line, re = /<(UserFolderInfo|LibrarySliceInfo)\b[^>]*\bPath="([^"]*)"[^>]*\bDisplayName="([^"]*)"/;
    try {
        f = new File(prefs + "/" + best + "/Library.cfg", "read");
        if (!f.isopen) return out;
        while (f.position < f.eof) {
            line = String(f.readline(8192) || "");
            var r = re.exec(line);
            if (!r) continue;
            var np = unxml(r[2]).replace(/[\/\\]+$/, "");
            var e = { path: maxOf(np), name: unxml(r[3]) || lastPart(np) };
            if (r[1] === "UserFolderInfo") out.places.push(e); else out.packs.push(e);
        }
        f.close();
    } catch (e2) { }
    out.packs.sort(function (a, b) { return a.name.toLowerCase() < b.name.toLowerCase() ? -1 : 1; });
    return out;
}
livePlaces.local = 1;
// Live writes "/Users/.../x" or "/Volumes/Disk/x"; Max wants "Macintosh HD:/Users/.../x" or "Disk:/x"
function maxOf(np) {
    if (/^\/Volumes\//.test(np)) {
        var r = np.substr(9), s = r.indexOf("/");
        return s < 0 ? r + ":/" : r.substr(0, s) + ":" + r.substr(s);
    }
    var dd = deviceDir(), c = dd.indexOf(":/");
    return (c > 0 && np.charAt(0) === "/") ? dd.substr(0, c + 1) + np : np;
}
maxOf.local = 1;
function unxml(s) {
    return String(s).replace(/&quot;/g, "\"").replace(/&apos;/g, "'").replace(/&lt;/g, "<").replace(/&gt;/g, ">").replace(/&amp;/g, "&");
}
unxml.local = 1;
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
    // the folders you added to Places in Live's browser (read from Live's Library.cfg)
    var lv = livePlaces();
    for (i = 0; i < lv.places.length; i++) {
        mp = lv.places[i].path;
        if (/\/MaxforLive$/.test(mp) || mine.indexOf(mp) >= 0) continue;
        gap();
        line(lv.places[i].name, mp);
        sub = subfolders(mp);
        for (j = 0; j < sub.length && j < 40; j++) line("\u00b7 " + sub[j], mp + "/" + sub[j]);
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
        if (!lv.packs.length) {
            mp = abl + "/Factory Packs";
            sub = subfolders(mp);
            for (j = 0; j < sub.length; j++) lv.packs.push({ name: sub[j], path: mp + "/" + sub[j] });
        }
    }
    if (lv.packs.length) {
        gap();
        line("Ableton packs:", null);
        for (j = 0; j < lv.packs.length && j < 120; j++) line("\u00b7 " + lv.packs[j].name, lv.packs[j].path);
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
    writeLast();
    store();
    if (scanStart(1)) { folderText(); status("Looking through \"" + folder.name + "\" ..."); show(); return; }
    scan();
    afterScan(1);
}
setFolder.local = 1;
// the folder is read: the count, and (after picking it) how many pads have a sample that fits
function afterScan(tell) {
    var n = pool.length, fits = 0, p, i;
    folderText();
    if (!tell) { show(); return; }
    for (p = 0; p < NPADS; p++) for (i = 0; i < pool.length; i++) if (pool[i].sc[p] > 0) { fits++; break; }
    if (!n) status("No samples found in \"" + folder.name + "\" (wav, aif, flac, mp3, ogg). Pick another folder in the list.");
    else status("Step 2: press MAKE KIT. " + n + " samples in \"" + folder.name + "\"" + (scanFull ? " (the first " + MAXFILES + ")" : "") +
                ", " + fits + " of " + NPADS + " pads have a sample that fits." + (fits < NPADS ? " A bigger folder (a whole pack) fits more pads." : ""));
    show();
}
afterScan.local = 1;
function nativeroot() {
    var a = arrayfromargs(arguments).join(" ");
    if (nativeWant) { nativeWant(String(a).replace(/^"|"$/g, "")); return; }
    folder.np = String(a).replace(/^"|"$/g, "").replace(/[\/\\]+$/, "");
}

// ------------------------------------------------------------------ messages
function ready_in() {
    ready = 1;
    readMine();
    readHearts();
    if (!folder.mp) {
        var last = readLast();
        if (last) { folder.mp = last; folder.name = lastPart(last); folder.np = ""; pool = []; outlet(4, folder.mp); }
    }
    outlet(10, "hello");                // the helper answers h_ready when it runs
    if (helper && folder.mp && !pool.length && !scanning) scanStart(0);
    adoptRack();
    var hm = home();
    if (!built) {                       // a Set from before v1.20.2: the kits that have a Drum Rack now
        var TB = hm ? topRack(hm) : null;
        built = [0, 0, 0];
        if (TB && TB.kits) for (var kb = 0; kb < 3; kb++) built[kb] = kitBuilt(TB, kb);
    }
    readMutes(hm ? findRack(hm) : "");
    // a Max tab shows no choice until it is told one
    outlet(11, "set", kitOnBeat);
    srcWatch();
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
function rndmode(v) { rndMode = Math.max(0, Math.min(2, Number(v) || 0)); }
function source(v) {
    fromHearts = Number(v) ? 1 : 0;
    if (ready) {
        status(fromHearts ? (hearts.length ? "Samples from your " + hearts.length + " favourites (all folders)." : "No favourites yet: click the heart on a pad you like.")
                          : "Samples from \"" + (folder.name || "the list") + "\".");
        show();
    }
}
function sound(v) {
    var was = mixReady;
    mixReady = Number(v) ? 1 : 0;
    if (ready && was !== mixReady) {
        prepareAll();
        status(mixReady ? "MIX READY: kick loudest, the rest balanced below it; kick tuned to the key; low end cut and tails cut to the genre; open hat stops when the closed hat plays."
                        : "AS IS: the samples as they are.");
    }
}

// GENRE (a menu): picks the KIT SOUND that suits it, and sets the pads up for it (MIX READY)
function genre_in(v) {
    var g = Math.max(0, Math.min(GENRES.length - 1, Number(v) || 0)), changed = genreSeen && g !== genre;
    genre = g;
    genreSeen = 1;
    if (!ready || !changed) return;
    kitSound = GEN[g].ks;
    ksSeen = 1;
    outlet(7, "set", kitSound);
    if (mixReady) prepareAll();
    var b = applyBus();
    var bp = BEATS[g].bpm, tp = tempo(), hint = (bp[0] && (tp < bp[0] - 5 || tp > bp[1] + 5)) ? " Tip: " + GENRES[g].toLowerCase() + " usually runs at " + bp[0] + "-" + bp[1] + " BPM (your Set: " + Math.round(tp) + ")." : "";
    status("GENRE " + GENRES[g] + ": " + (g ? "MAKE KIT now picks samples that suit it, tails and low end are set for it, and the starter beat plays it." : "no genre: any sample that fits by name.")
           + (b ? " KIT SOUND " + KITSOUNDS[kitSound] + "." : "") + hint);
}
// SWING (a menu): AUTO = the starter beat swings as often as in the genre, OFF = never, ON = always
var swingMode = 0;
var SWINGS = ["AUTO", "OFF", "ON"];
function swing_in(v) {
    var m = Math.max(0, Math.min(2, Number(v) || 0)), changed = m !== swingMode;
    swingMode = m;
    if (!ready || !changed) return;
    status("SWING " + SWINGS[m] + (m === 0 ? ": the next beat swings as often as " + (genre ? GENRES[genre].toLowerCase() : "the genre") + " usually does." : m === 1 ? ": the next beats are straight." : ": the next beats swing.") + " + NEW CLIP makes one.");
}
function kitsound(v) {
    var k = Math.max(0, Math.min(KITSOUNDS.length - 1, Number(v) || 0)), changed = ksSeen && k !== kitSound;
    kitSound = k;
    ksSeen = 1;
    if (!ready || !changed) return;
    var b = applyBus();
    status("KIT SOUND " + KITSOUNDS[k] + (k ? (b ? ": on the kit, right after the Drum Rack." : ": comes on the kit with MAKE KIT.") : ": the kit as it is."));
}
function amount_in(v) {
    var a = Math.max(0, Math.min(1, (Number(v) || 0) / 100)), changed = amSeen && a !== amount;
    amount = a;
    amSeen = 1;
    if (!ready || !changed || !kitSound) return;
    amountTask.cancel();
    amountTask.schedule(250);          // wait until the dial stops turning
}
function make() {
    var list = [], i;
    dlog("MAKE KIT pressed (kit " + "ABC".charAt(curKit) + ", " + (Number(get1("live_set", "is_playing")) === 1 ? "playing" : "stopped") + ")");
    if (listening) { status(loading ? "Still loading the pads ... MAKE KIT works again in a moment." : "Still listening ... MAKE KIT works again in a moment."); return; }
    for (i = 0; i < NPADS; i++) if (!pads[i].l) list.push(i);
    if (!list.length) { status("All pads are locked. Unlock a pad (LOCK) to change it."); show(); return; }
    if (rndMode && pads[0].np) {
        // SIMILAR / OTHER for a whole kit: each pad on its own, one after the other
        status("MAKE KIT " + RNDTXT[rndMode] + ": listening ...");
        for (i = 0; i < list.length; i++) if (pads[list[i]].np) bySound(list[i], rndMode === 2); else fill([list[i]], "MAKE KIT", pickAny);
        return;
    }
    if (useGenre()) { byGenre(list, "MAKE KIT " + GENRES[genre]); return; }
    fill(list, "MAKE KIT", pickAny);
}
function rnd(p) {
    p = Number(p);
    if (p < 0 || p >= NPADS) return;
    if (pads[p].l) { status(PADS[p].n + " is locked. Click LOCK to unlock it first."); return; }
    if (rndMode && pads[p].np) bySound(p, rndMode === 2);
    else if (useGenre()) byGenre([p], "RND " + PADS[p].n);
    else fill([p], "RND " + PADS[p].n, pickAny);
}
function lock(p) {
    p = Number(p);
    if (p < 0 || p >= NPADS) return;
    pads[p].l = pads[p].l ? 0 : 1;
    store();
    status(PADS[p].n + (pads[p].l ? " locked: MAKE KIT keeps it." : " unlocked."));
    show();
}
// MUTE: the pad's chain in the Drum Rack of the kit in use is muted (Live's own chain mute, saved with the Set and
// per kit); MAKE KIT and RND keep it muted
function mute(p) {
    p = Number(p);
    if (p < 0 || p >= NPADS) return;
    var h = home();
    if (!pads[p].np) { status(PADS[p].n + " is empty: nothing to mute."); return; }
    var rack = h ? ownRack(h) : "", ch = rack ? padChain(rack, p, 0) : "";
    if (!ch) { status(PADS[p].n + " is empty: nothing to mute."); return; }
    var m = Number(get1(ch, "mute")) ? 0 : 1;
    at(ch).set("mute", m);
    pads[p].m = m;
    status(PADS[p].n + (m ? " muted." : " plays again."));
    show();
}
// the mutes of the kit in use, as they are in its Drum Rack
function readMutes(rack) {
    var p;
    for (p = 0; p < NPADS; p++) pads[p].m = 0;
    if (!rack) return;
    var n = at(rack).getcount("chains"), c, note, byNote = {};
    for (c = 0; c < n; c++) {
        note = Number(get1(rack + " chains " + c, "in_note"));
        byNote[note] = Number(get1(rack + " chains " + c, "mute")) ? 1 : 0;
    }
    for (p = 0; p < NPADS; p++) pads[p].m = byNote[PADS[p].note] || 0;
}
readMutes.local = 1;
function heart(p) {
    p = Number(p);
    if (p < 0 || p >= NPADS || !pads[p].np) return;
    var i;
    for (i = 0; i < hearts.length; i++) if (hearts[i].np === pads[p].np && hearts[i].p === p) break;
    if (i < hearts.length) { hearts.splice(i, 1); status(pads[p].f + " is no longer a favourite."); }
    else {
        hearts.push({ p: p, f: pads[p].f, d: pads[p].d, np: pads[p].np, mp: pads[p].mp });
        status(pads[p].f + " is a favourite for " + PADS[p].n + " (" + hearts.length + " in all). SAMPLES FROM HEARTS makes kits from them.");
    }
    writeHearts();
    lastView = "";
    show();
}
function beatclip() {
    var b = makeBeat(0);
    if (b) status("New starter beat: \"" + b + "\". It plays the kit; change the notes as you like.");
}
// KIT A / B / C
// the settings a kit's pads were last made MIX READY with (this session): switching to a kit sets them again only
// when something changed since (the genre, MIX READY / AS IS, the tempo, the key)
var kitSig = [null, null, null];
// switching kits: right away (0, NOW) or on the next beat while Live plays (1, BEAT); kept with the Set (not a Live
// parameter, so older Sets keep their data)
var kitOnBeat = 0;
function kitwhen(v) { kitOnBeat = Number(v) ? 1 : 0; if (ready) store(); }
function sigNow() { return [mixReady, genre, Math.round(tempo() * 10), keyRoot()].join("|"); }
sigNow.local = 1;
// KIT A / B / C: each kit has its own Drum Rack in KISTJE KITS; switching turns its chain on and the others off.
// A kit used for the first time starts as a copy of the one you were on (its samples are loaded once).
// The switch itself happens NOW or on the next BEAT; until then curKit (the kit whose samples are on the pads) stays
// as it is, and only wantKit is the new one. (Before v1.14.4 curKit changed at once, so a second switch or a save
// before the beat stored the old kit's samples as the new kit.)
var wantKit = 0;
function kit(i) {
    i = Math.max(0, Math.min(2, Number(i) || 0));
    if (!ready) { curKit = wantKit = i; return; }
    if (i === wantKit) return;
    wantKit = i;
    if (i === curKit) { status("Kit " + "ABC".charAt(i) + "."); return; }          // back before the beat: nothing to do
    later(function () { if (wantKit === i && curKit !== i) switchKit(i); }, "Kit " + "ABC".charAt(i));
}
function switchKit(i) {
    kits[curKit] = snap();
    undoK[curKit] = undo;
    var from = curKit, first = !kits[i], h = home(), p, s, gone = 0;
    // a kit whose Drum Rack you removed starts again as a copy of the kit you were on
    if (!first && built && built[i] && h) {
        var TG = topRack(h);
        if (TG && TG.kits && !kitBuilt(TG, i)) { first = 1; gone = 1; built[i] = 0; undoK[i] = []; }
    }
    if (first) kits[i] = snap();
    var target = kits[i], src = kits[from];
    curKit = i;
    undo = undoK[i] || [];
    if (!h || !topRack(h)) {                       // no kit on the track yet: only remember it
        for (p = 0; p < NPADS; p++) {
            s = target[p] || {};
            pads[p].f = s.f || ""; pads[p].d = s.d || ""; pads[p].np = s.np || ""; pads[p].mp = s.mp || "";
        }
        readMutes("");
        store();
        status("Kit " + "ABC".charAt(i) + (first ? " starts as a copy of kit " + "ABC".charAt(from) + "." : "."));
        show();
        return;
    }
    (function () {
        var T = topRack(h), ch, sm, done = 0, t0 = Date.now(), n0 = apiN, why2 = [];
        if (!T) return;
        if (!T.kits) { T = toKits(h, T, from, src); playKit = from; }  // a Drum Rack from before v1.13: made into KISTJE KITS once
        if (!T) return;
        for (p = 0; p < NPADS; p++) {
            s = target[p] || {};
            pads[p].f = s.f || ""; pads[p].d = s.d || ""; pads[p].np = s.np || ""; pads[p].mp = s.mp || "";
        }
        // a kit without a Drum Rack of its own that has the same samples as a kit that has one (the one that plays, or
        // another): nothing to load, that one plays (the kit gets its own Drum Rack when you change it)
        var twin = -1, j;
        if (!kitBuilt(T, i)) {
            if (kits[playKit] && sameKit(target, kits[playKit]) && kitBuilt(T, playKit)) twin = playKit;
            else for (j = 0; j < 3 && twin < 0; j++) if (j !== i && kits[j] && kitBuilt(T, j) && sameKit(target, kits[j])) twin = j;
        }
        if (twin >= 0) {
            if (twin !== playKit) { kitChains(T, twin); playKit = twin; }
            readMutes(findRack(h));
            dlog("kit " + "ABC".charAt(i) + ": a copy of kit " + "ABC".charAt(playKit) + ", nothing loaded (" + (Date.now() - t0) + " ms)");
            store();
            status("Kit " + "ABC".charAt(i) + (gone ? " was removed, so it" : "") + (first ? " starts as a copy of kit " + "ABC".charAt(from) : ": still a copy of kit " + "ABC".charAt(playKit)) +
                   ". It gets its own Drum Rack when you change it (MAKE KIT, RND ...).");
            show();
            return;
        }
        var rack = kitDrumRack(T, i);
        if (!rack) return;
        // what the kit's Drum Rack does not have yet is loaded one pad at a time (Live stays free in between); the kit
        // that played plays on until all are in
        var job = syncList(rack, why2), t1 = Date.now(), n1 = apiN;
        for (p = 0; p < why2.length; p++) dlog("  " + why2[p]);
        var fin = function (J) {
            kitChains(T, i);
            playKit = i;
            readMutes(rack);
            var prep = mixReady && kitSig[i] !== sigNow();
            dlog("kit " + "ABC".charAt(i) + ": loaded " + J.done + " pads (" + (Date.now() - t0) + " ms, " + (apiN - n0) + " Live calls)" +
                 (prep ? ", MIX READY again (was " + kitSig[i] + ", now " + sigNow() + ")" : ""));
            if (prep) prepareAll();
            busTask.cancel();
            busTask.schedule(300);
            store();
            status("Kit " + "ABC".charAt(i) + (J.done ? ": " + J.done + (J.done === 1 ? " pad" : " pads") + " loaded." : "."));
            show();
        };
        if (!job.length) { fin({ done: 0 }); return; }
        prof = { load: 0, n: 0, max: 0, rest: 0, prep: 0 };
        loading = { picks: job, j: 0, step: null, rack: rack, done: 0, others: [], what: "Kit " + "ABC".charAt(i), nofit: [], t0: t0, n0: n0, t1: t1, copyOf: -1, fin: fin, count: 1 };
        listenStart();
        loadStep();
    })();
}
switchKit.local = 1;
// the same sample file (the whole path: packs often use the same file names in different folders)
function samePath(a, b) { return a && a === b ? 1 : 0; }
samePath.local = 1;
// a short log next to the device (kistje_debug.txt, the last 300 lines): what a kit switch did and how long it took
var dlines = [], dTask = new Task(function () { dflush(); });
function dlog(m) {
    var d = new Date(), z = function (x) { return (x < 10 ? "0" : "") + x; };
    dlines.push(z(d.getHours()) + ":" + z(d.getMinutes()) + ":" + z(d.getSeconds()) + " " + m);
    if (dlines.length > 300) dlines = dlines.slice(dlines.length - 300);
    dTask.cancel();
    dTask.schedule(1000);
}
dlog.local = 1;
function dflush() {
    var dd = deviceDir(), f, i;
    if (!dd) return;
    try {
        f = new File(dd + "/kistje_debug.txt", "write", "TEXT");
        if (!f.isopen) return;
        f.eof = 0;
        for (i = 0; i < dlines.length; i++) f.writeline(dlines[i]);
        f.close();
    } catch (e) { }
}
dflush.local = 1;
// a Drum Rack from before v1.13 becomes KISTJE KITS: a new kit rack right after it, the kit that was playing loaded
// into its chain, the old Drum Rack removed
function toKits(h, T, k, src) {
    at(h.t).call("insert_device", "Instrument Rack", T.i + 1);
    var K = { p: h.t + " devices " + (T.i + 1), i: T.i + 1, kits: 1 }, p;
    if (clean(get1(K.p, "class_name") || "") !== "InstrumentGroupDevice") return null;
    at(K.p).set("name", KITSRACK);
    var dr = kitDrumRack(K, k);
    if (!dr) return null;
    for (p = 0; p < NPADS; p++) if (src && src[p] && src[p].np) putOn(dr, p, src[p], null);
    at(h.t).call("delete_device", T.i);
    undo = []; undoK = [[], [], []];
    return { p: h.t + " devices " + T.i, i: T.i, kits: 1 };
}
toKits.local = 1;
function goback() {
    if (loading) { status("Still loading the pads ... BACK works when they are in."); return; }
    if (!undo.length) { status("Nothing to undo."); return; }
    var step = undo.pop(), h = home(), k, e, sm;
    if (step.copyOf !== undefined) {
        // the first change of a kit that was a copy: the pads are as before and the copy's kit plays again
        for (k = 0; k < step.pads.length; k++) {
            e = step.pads[k];
            pads[e.p].f = e.f; pads[e.p].d = e.d; pads[e.p].np = e.np; pads[e.p].mp = e.mp;
        }
        var TC = h ? topRack(h) : null;
        if (TC && TC.kits && kitBuilt(TC, step.copyOf)) { kitChains(TC, step.copyOf); playKit = step.copyOf; readMutes(findRack(h)); }
        status("BACK: " + step.pads.length + (step.pads.length === 1 ? " pad is" : " pads are") + " back as before." + (undo.length ? " (" + undo.length + " more)" : ""));
    } else if (step.rack) {
        // the first MAKE KIT made the Drum Rack: take it away again
        var T = h ? topRack(h) : null;
        if (T) { removeBus(); at(h.t).call("delete_device", T.i); }
        for (k = 0; k < step.pads.length; k++) {
            e = step.pads[k];
            pads[e.p].f = e.f; pads[e.p].d = e.d; pads[e.p].np = e.np; pads[e.p].mp = e.mp;
        }
        readMutes("");
        status("BACK: the kit rack KISTJE made is gone again.");
    } else {
        for (k = step.pads.length - 1; k >= 0; k--) {
            e = step.pads[k];
            pads[e.p].f = e.f; pads[e.p].d = e.d; pads[e.p].np = e.np; pads[e.p].mp = e.mp;
            if (!at(e.chain).id) continue;
            sm = padSimpler(e.chain, 0);
            if (!sm || sm.other) continue;
            if (e.made) at(e.chain).call("delete_device", 0);
            else if (e.np) { load(sm.p, e.chain, e.np, e.f || stem(e.np)); if (mixReady) prepare(e.p, sm.p, e.chain); }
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
