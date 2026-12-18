// ZIJSPOOR - core (js). Makes four variants of a MIDI clip in Session view; each variant changes only one thing.
//
//   GET CLIP   the clip you selected in Session view becomes the source (the original is never changed)
//   MAKE       writes variants A-D into empty clip slots below the source on the same track
//              (a variant that is already there gets new notes in place, so it keeps playing; a LOCKED one is kept)
//   CLEAR      deletes the variants that are not locked
//   click a cell in the display = play that clip (and select it, so you see it in the clip view)
//
// STYLE (Free, Dub techno, House, Techno, Hip hop) steers the changes so they fit that kind of music.
// What changes: one menu per variant (defaults A = other notes, B = timing, C = note length, D = gaps).
// On a drum track (Drum Rack), "other notes" and "octave" add extra hits instead.
// AMOUNT = how many of the notes change.
// Variants are found again by their name: "<source name> [A]" ... "[D]", on the same track as the source.
// The source (track, scene, clip name) is stored as one hidden Live parameter, so it is still there when you
// open the Set again.
autowatch = 0;
inlets = 1;
outlets = 5;
setinletassist(0, "messages");
setoutletassist(0, "display data (jsui)");
setoutletassist(1, "status text");
setoutletassist(2, "stored state (pattr)");
setoutletassist(3, "source name text");
setoutletassist(4, "style settings: <key> <value> (when a STYLE is chosen)");

var LETTERS = ["A", "B", "C", "D"];
// what each variant changes: one menu per variant (A-D); defaults A = other notes, B = timing, C = length, D = gaps
var KINDS = ["notes", "octave", "timing", "length", "velocity", "gaps", "extra"];
var vkind = [0, 2, 3, 5];
var GRID = 0.25;                       // one 16th note, in beats

var amount = 0.25, locks = [0, 0, 0, 0], style = 0;

// STYLE is a starting point: choosing one sets the six STYLE SETTINGS, which you can then change yourself.
// The changes always follow the settings (positions are the four 16ths of a beat: 0 = on the beat, 2 = the offbeat):
//   swing    0-100: how late the 2nd and 4th 16th are played (100 = 0.12 beat)               (timing)
//   offbeat  0-100: how much moved notes like the offbeat; 50 = no preference                 (timing)
//   human    0-100: random softer / louder, for a played feel                                 (velocity)
//   lens     which note lengths are used                                                      (note length)
//   accent   none / on the beat / offbeat: which 16ths get louder, and which notes gaps keep (velocity, gaps)
//   fifth    other notes prefer the root, fifth and octave of the lowest note in the clip     (other notes)
var LENS = [null, [0.125, 0.25], [0.25, 0.5], [0.5, 0.75, 1], [1, 1.5, 2], [0.125, 0.25, 1.5, 2]];
var ACC = [[1, 1, 1, 1], [1.15, 0.85, 1, 0.85], [0.85, 0.9, 1.15, 1]];
var GAPW = [[1, 1, 1, 1], [0.3, 1, 0.5, 1], [1, 0.5, 0.15, 0.4]];
var SETKEYS = ["swing", "offbeat", "human", "lens", "accent", "fifth"];
//               swing offbeat human lens accent fifth
var TEMPLATES = [[0,    50,     0,    0,   0,     0],     // Free: the plain changes
                 [0,    90,     0,    5,   2,     1],     // Dub techno: offbeat, stabs or long notes, root + fifth
                 [25,   80,     25,   2,   2,     0],     // House: offbeat, a little swing, short notes
                 [0,    35,     0,    1,   1,     1],     // Techno: straight, accents on the beat, very short
                 [65,   30,     80,   3,   1,     0]];    // Hip hop: lazy swing, longer notes, played feel
var setting = { swing: 0, offbeat: 50, human: 0, lens: 0, accent: 0, fifth: 0 };
function profile() {
    var o = setting.offbeat / 100, plainTiming = setting.swing === 0 && setting.offbeat === 50;
    return {
        pos: plainTiming ? null : [1 - 0.75 * o, 0.5, 0.25 + 0.75 * o, 0.6],
        swing: setting.swing / 100 * 0.12,
        len: LENS[setting.lens] || null,
        acc: ACC[setting.accent], human: setting.human * 0.12,
        plainVel: setting.accent === 0 && setting.human === 0,
        gap: setting.accent ? GAPW[setting.accent] : null,
        fifth: setting.fifth
    };
}
profile.local = 1;
var src = null;                        // {t: track index, s: scene index, n: clip name}
var ready = 0, lastOut = "", lastView = "", tickN = 0;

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
    var s = "zs1" + enc(JSON.stringify({ src: src }));
    lastOut = s;
    outlet(2, s);
}
store.local = 1;
function restore(sym) {
    sym = String(sym);
    if (sym === lastOut || sym.substr(0, 3) !== "zs1") return;
    var st;
    try { st = JSON.parse(dec(sym.substr(3))); } catch (e) { return; }
    if (st && st.src && st.src.t !== undefined) src = { t: Number(st.src.t), s: Number(st.src.s), n: String(st.src.n || "") };
    lastOut = sym;
    if (ready) { findSource(); show(); }
}
restore.local = 1;

// ------------------------------------------------------------------ Live API helpers
var api = null;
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
function nameOf(path) {
    var a = at(path);
    if (!ok(a)) return "";
    var r = a.get("name");
    return clean(r && r.length ? r.join(" ") : "");
}
nameOf.local = 1;
function trackPath(t) { return "live_set tracks " + t; }
trackPath.local = 1;
function slotPath(t, s) { return "live_set tracks " + t + " clip_slots " + s; }
slotPath.local = 1;
function hasClip(t, s) { return Number(get1(slotPath(t, s), "has_clip")) === 1; }
hasClip.local = 1;
function numSlots(t) { return at(trackPath(t)).getcount("clip_slots"); }
numSlots.local = 1;
function clipName(t, s) { return nameOf(slotPath(t, s) + " clip"); }
clipName.local = 1;
function baseName() { return src && src.n ? src.n : "Clip"; }
baseName.local = 1;
function variantName(k) { return baseName() + " [" + LETTERS[k] + "]"; }
variantName.local = 1;

// notes of one clip: {ls, le, len, notes: [{pitch, start_time, duration, velocity, mute, ...}]}
function readClip(t, s) {
    var cp = slotPath(t, s) + " clip", a = at(cp);
    if (!ok(a)) return null;
    var len = Number(a.get("length")[0]), ls = Number(a.get("loop_start")[0]), le = Number(a.get("loop_end")[0]);
    var raw = a.call("get_notes_extended", 0, 128, 0, Math.max(len, le) + 1), notes = [];
    try { notes = JSON.parse(raw).notes || []; } catch (e) { notes = []; }
    notes.sort(function (x, y) { return x.start_time - y.start_time || x.pitch - y.pitch; });
    return { ls: ls, le: le, len: len, notes: notes };
}
readClip.local = 1;

// ------------------------------------------------------------------ finding the source and the variants
function findSource() {
    if (!src) return 0;
    var n = at(trackPath(src.t)).id ? numSlots(src.t) : 0;
    if (!n) { src = null; return 0; }
    if (src.s < n && hasClip(src.t, src.s) && clipName(src.t, src.s) === src.n) return 1;
    for (var s = 0; s < n; s++) if (hasClip(src.t, s) && clipName(src.t, s) === src.n) { src.s = s; return 1; }
    return 0;    // the clip is gone or was renamed: keep the place, show it as missing
}
findSource.local = 1;
// the source clip was renamed: take the new name, and rename its variants along with it
function adoptRename() {
    if (!src || !at(trackPath(src.t)).id || src.s >= numSlots(src.t) || !hasClip(src.t, src.s)) return 0;
    var nm = clipName(src.t, src.s), n = numSlots(src.t), s, k, old = src.n;
    if (!nm || /\[[A-D]\]$/.test(nm) || Number(get1(slotPath(src.t, src.s) + " clip", "is_midi_clip")) !== 1) return 0;
    for (s = 0; s < n; s++) {
        if (s === src.s || !hasClip(src.t, s)) continue;
        var cn = clipName(src.t, s);
        for (k = 0; k < 4; k++) if (cn === old + " [" + LETTERS[k] + "]") at(slotPath(src.t, s) + " clip").set("name", nm + " [" + LETTERS[k] + "]");
    }
    src.n = nm;
    store();
    status("The clip was renamed to \"" + nm + "\": ZIJSPOOR follows it.");
    return 1;
}
adoptRename.local = 1;
function sourceThere() {
    return src && at(trackPath(src.t)).id && src.s < numSlots(src.t) && hasClip(src.t, src.s) && clipName(src.t, src.s) === src.n;
}
sourceThere.local = 1;
// slot index of each variant, or -1
function findVariants() {
    var out = [-1, -1, -1, -1], n = numSlots(src.t), s, nm, k;
    for (s = 0; s < n; s++) {
        if (s === src.s || !hasClip(src.t, s)) continue;
        nm = clipName(src.t, s);
        for (k = 0; k < 4; k++) if (out[k] < 0 && nm === variantName(k)) out[k] = s;
    }
    return out;
}
findVariants.local = 1;
// the same, but first trusts where the variants were last time (a few reads instead of the whole track)
var lastVs = null, lastVsKey = "";
function findVariantsQuick() {
    var key = src.t + ":" + src.n, k, okAll = lastVs && lastVsKey === key;
    for (k = 0; okAll && k < 4; k++)
        if (lastVs[k] >= 0 && !(lastVs[k] < numSlots(src.t) && hasClip(src.t, lastVs[k]) && clipName(src.t, lastVs[k]) === variantName(k))) okAll = 0;
    if (!okAll) { lastVs = findVariants(); lastVsKey = key; }
    return lastVs.slice();
}
findVariantsQuick.local = 1;

// ------------------------------------------------------------------ the changes
function rnd(n) { return Math.floor(Math.random() * n); }
rnd.local = 1;
function copyNote(n) {
    var c = { pitch: n.pitch, start_time: n.start_time, duration: n.duration, velocity: n.velocity, mute: n.mute ? 1 : 0 };
    if (n.probability !== undefined) c.probability = n.probability;
    if (n.velocity_deviation !== undefined) c.velocity_deviation = n.velocity_deviation;
    if (n.release_velocity !== undefined) c.release_velocity = n.release_velocity;
    return c;
}
copyNote.local = 1;
function taken(notes, skip, pitch, start) {
    for (var i = 0; i < notes.length; i++)
        if (i !== skip && notes[i].pitch === pitch && Math.abs(notes[i].start_time - start) < 0.001) return 1;
    return 0;
}
taken.local = 1;
// pick how many notes change: AMOUNT of the playing notes, at least one
function pickOrder(notes) {
    var idx = [], i, j, t;
    for (i = 0; i < notes.length; i++) if (!notes[i].mute) idx.push(i);
    for (i = idx.length - 1; i > 0; i--) { j = rnd(i + 1); t = idx[i]; idx[i] = idx[j]; idx[j] = t; }
    return idx;
}
pickOrder.local = 1;
function wrap(x, ls, le) {
    var L = le - ls;
    if (L <= 0) return x;
    while (x < ls) x += L;
    while (x >= le) x -= L;
    return Math.round(x * 1000) / 1000;
}
wrap.local = 1;

// which 16th of the beat a time is on (0-3), ignoring swing
function pos16(t) { return ((Math.round(t / GRID) % 4) + 4) % 4; }
pos16.local = 1;
function pickWeighted(items, weights) {
    var sum = 0, i, r;
    for (i = 0; i < weights.length; i++) sum += weights[i];
    r = Math.random() * sum;
    for (i = 0; i < items.length; i++) { r -= weights[i]; if (r <= 0) return items[i]; }
    return items[items.length - 1];
}
pickWeighted.local = 1;

// the changes with a STYLE; returns -1 when the style has no say (then the plain change is used)
function changeStyled(kind, notes, i, clip, pool, st) {
    var n = notes[i], cands = [], w = [], k, p, t, d, ps;
    if (kind === "notes" && st.fifth && pool.length > 1) {
        var root = pool[0] % 12;
        for (k = 0; k < pool.length; k++) {
            p = pool[k];
            if (p === n.pitch || taken(notes, i, p, n.start_time) || Math.abs(p - n.pitch) > 12) continue;
            var iv = ((p - root) % 12 + 12) % 12;
            cands.push(p);
            w.push(iv === 0 || iv === 7 ? 3 : 1);
        }
        if (!cands.length) return 0;
        n.pitch = pickWeighted(cands, w);
        return 1;
    }
    if (kind === "timing" && st.pos) {
        var base = Math.round(n.start_time / GRID) * GRID;
        for (d = -2; d <= 2; d++) {
            if (!d) continue;
            t = base + d * GRID;
            ps = pos16(t);
            t = wrap(t + (ps % 2 ? st.swing : 0), clip.ls, clip.le);
            if (Math.abs(t - n.start_time) < 0.001 || taken(notes, i, n.pitch, t)) continue;
            cands.push(t);
            w.push(st.pos[ps] * (Math.abs(d) === 1 ? 1 : (amount > 0.4 ? 0.6 : 0.2)));
        }
        if (!cands.length) return 0;
        n.start_time = pickWeighted(cands, w);
        n.duration = Math.min(n.duration, Math.max(GRID / 2, clip.le - n.start_time));
        return 1;
    }
    if (kind === "length" && st.len) {
        var L = Math.max(GRID, clip.le - clip.ls);
        for (k = 0; k < st.len.length; k++) if (Math.abs(st.len[k] - n.duration) > 0.01 && st.len[k] <= L) cands.push(st.len[k]);
        if (!cands.length) return -1;
        n.duration = cands[rnd(cands.length)];
        return 1;
    }
    if (kind === "velocity" && !st.plainVel) {
        var a = st.acc[pos16(n.start_time)], target = Math.round(n.velocity * a + (Math.random() * 2 - 1) * st.human);
        if (Math.abs(target - n.velocity) < 10) target = n.velocity + (a >= 1 ? 1 : -1) * (12 + rnd(12));
        n.velocity = Math.max(1, Math.min(127, target));
        return 1;
    }
    return -1;
}
changeStyled.local = 1;

// change one note in place; returns 1 when it really changed
function changeNote(kind, notes, i, clip, pool) {
    var n = notes[i], tries, p, k, st, d;
    var r = changeStyled(kind, notes, i, clip, pool, profile());
    if (r >= 0) return r;
    if (kind === "notes") {
        if (pool.length < 2) return changeNote("octave", notes, i, clip, pool);
        k = pool.indexOf(n.pitch);
        for (tries = 0; tries < 6; tries++) {
            var step = (amount > 0.6 ? 1 + rnd(2) : 1) * (Math.random() < 0.5 ? -1 : 1);
            p = pool[Math.max(0, Math.min(pool.length - 1, k + step))];
            if (p !== n.pitch && !taken(notes, i, p, n.start_time)) { n.pitch = p; return 1; }
        }
        return 0;
    }
    if (kind === "octave") {
        p = n.pitch + (Math.random() < 0.5 ? -12 : 12);
        if (p < 0 || p > 127) p = n.pitch - (p - n.pitch);
        if (p < 0 || p > 127 || taken(notes, i, p, n.start_time)) return 0;
        n.pitch = p;
        return 1;
    }
    if (kind === "timing") {
        for (tries = 0; tries < 6; tries++) {
            d = GRID * (amount > 0.6 ? 1 + rnd(2) : 1) * (Math.random() < 0.5 ? -1 : 1);
            st = wrap(n.start_time + d, clip.ls, clip.le);
            if (Math.abs(st - n.start_time) > 0.001 && !taken(notes, i, n.pitch, st)) {
                n.start_time = st;
                n.duration = Math.min(n.duration, Math.max(GRID / 2, clip.le - st));
                return 1;
            }
        }
        return 0;
    }
    if (kind === "length") {
        var L = Math.max(GRID, clip.le - clip.ls);
        d = (n.duration <= GRID * 0.75 || Math.random() < 0.5) ? n.duration * 2 : n.duration / 2;
        d = Math.max(GRID / 4, Math.min(L, d));
        if (Math.abs(d - n.duration) < 0.001) d = n.duration / 2;
        n.duration = Math.round(d * 1000) / 1000;
        return 1;
    }
    if (kind === "velocity") {
        d = (15 + rnd(30)) * (Math.random() < 0.5 ? -1 : 1);
        if (n.velocity + d > 127 || n.velocity + d < 1) d = -d;
        n.velocity = Math.max(1, Math.min(127, Math.round(n.velocity + d)));
        return 1;
    }
    if (kind === "extra") {      // a softer copy of the note on a free 16th close by (same pitch)
        for (tries = 0; tries < 6; tries++) {
            d = GRID * (1 + rnd(amount > 0.6 ? 3 : 2)) * (Math.random() < 0.5 ? -1 : 1);
            st = wrap(Math.round((n.start_time + d) / GRID) * GRID, clip.ls, clip.le);
            if (!taken(notes, -1, n.pitch, st)) {
                var x = copyNote(n);
                x.start_time = st;
                x.duration = Math.min(n.duration, GRID, Math.max(GRID / 4, clip.le - st));
                x.velocity = Math.max(1, Math.round(n.velocity * (0.55 + Math.random() * 0.25)));
                notes.push(x);
                return 1;
            }
        }
        return 0;
    }
    if (kind === "gaps") {
        n.gone = 1;      // taken out of the variant (the original still has it)
        return 1;
    }
    return 0;
}
changeNote.local = 1;

function makeNotes(clip, kind) {
    var notes = [], i, pool = [], seen = {}, order, want, done = 0, playing = 0;
    for (i = 0; i < clip.notes.length; i++) {
        notes.push(copyNote(clip.notes[i]));
        if (!seen[clip.notes[i].pitch]) { seen[clip.notes[i].pitch] = 1; pool.push(clip.notes[i].pitch); }
        if (!clip.notes[i].mute) playing++;
    }
    pool.sort(function (a, b) { return a - b; });
    order = pickOrder(notes);
    if (kind === "gaps" && profile().gap) {      // the accent setting decides which notes go first
        var gw = profile().gap, key = {};
        for (i = 0; i < order.length; i++) key[order[i]] = gw[pos16(notes[order[i]].start_time)] * (0.5 + Math.random());
        order.sort(function (a, b) { return key[b] - key[a]; });
    }
    want = Math.max(1, Math.round(amount * order.length));
    if (kind === "gaps") want = Math.min(want, playing - 1);     // always keep at least one note playing
    for (i = 0; i < order.length && done < want; i++) done += changeNote(kind, notes, order[i], clip, pool);
    return notes.filter(function (x) { return !x.gone; });
}
makeNotes.local = 1;
// on a drum track another note = another drum sound, and an octave means nothing: there they add extra hits instead
function kindFor(k) {
    var kind = KINDS[vkind[k]];
    if ((kind === "notes" || kind === "octave") && src && isDrums(src.t)) kind = "extra";
    return kind;
}
var drumCache = { t: -1, v: 0, at: 0 };
function isDrums(t) {
    if (drumCache.t === t && Date.now() - drumCache.at < 3000) return drumCache.v;
    var n = at(trackPath(t)).getcount("devices"), d, v = 0;
    for (d = 0; d < n && !v; d++) if (Number(get1(trackPath(t) + " devices " + d, "can_have_drum_pads")) === 1) v = 1;
    drumCache = { t: t, v: v, at: Date.now() };
    return v;
}
isDrums.local = 1;
kindFor.local = 1;

// ------------------------------------------------------------------ display
function sameNote(a, b) {
    return a.pitch === b.pitch && Math.abs(a.start_time - b.start_time) < 0.001 && Math.abs(a.duration - b.duration) < 0.001 &&
        a.velocity === b.velocity && (a.mute ? 1 : 0) === (b.mute ? 1 : 0);
}
sameNote.local = 1;
function short(clip, ref) {
    var out = [], i, j, n, ch;
    for (i = 0; i < clip.notes.length; i++) {
        n = clip.notes[i];
        ch = 0;
        if (ref) { ch = 1; for (j = 0; j < ref.notes.length; j++) if (sameNote(n, ref.notes[j])) { ch = 0; break; } }
        out.push([n.pitch, Math.round(n.start_time * 1000) / 1000, Math.round(n.duration * 1000) / 1000, n.velocity, n.mute ? 1 : 0, ch]);
    }
    // notes of the original that are missing in the variant (gaps): drawn as orange outlines
    if (ref) for (j = 0; j < ref.notes.length; j++) {
        n = ref.notes[j];
        if (n.mute) continue;
        var found = 0;
        for (i = 0; i < clip.notes.length; i++) if (clip.notes[i].pitch === n.pitch && Math.abs(clip.notes[i].start_time - n.start_time) < 0.001) { found = 1; break; }
        if (!found && clip.notes.length < ref.notes.length)
            out.push([n.pitch, Math.round(n.start_time * 1000) / 1000, Math.round(n.duration * 1000) / 1000, n.velocity, 1, 1]);
    }
    return out;
}
short.local = 1;
// what a variant changed, worked out by comparing it with the original (one kind per variant)
function guessKind(v, org) {
    function keys(c, f) { var a = [], i; for (i = 0; i < c.notes.length; i++) a.push(f(c.notes[i])); return a.sort().join(","); }
    if (v.notes.length < org.notes.length) return "gaps";
    if (v.notes.length > org.notes.length) return "extra";
    var tests = [["gaps", function (n) { return n.mute ? 1 : 0; }],
                 ["velocity", function (n) { return n.velocity; }],
                 ["timing", function (n) { return Math.round(n.start_time * 1000); }],
                 ["length", function (n) { return Math.round(n.duration * 1000); }],
                 ["notes", function (n) { return n.pitch; }]], i;
    for (i = 0; i < tests.length; i++) if (keys(v, tests[i][1]) !== keys(org, tests[i][1])) return tests[i][0];
    return "";
}
guessKind.local = 1;

// The display is updated in two ways, to keep the load on Live low:
//   show()       everything (notes of all five clips): after each action and every 6 seconds
//   showLight()  only which clip plays / waits to start: twice a second, a handful of reads
var lastD = null, lastSlots = null, lastLabel = "";
function label(s) { if (s !== lastLabel) { lastLabel = s; outlet(3, "set", s); } }
label.local = 1;
function showLight() {
    if (!lastD || !lastSlots || !src) return;
    var playing = Number(get1(trackPath(src.t), "playing_slot_index")), k, c, sl, changed = 0;
    for (k = 0; k < lastD.cells.length; k++) {
        c = lastD.cells[k]; sl = lastSlots[k];
        if (sl === undefined || sl < 0) continue;
        var p = playing === sl ? 1 : 0, tr = trig(sl);
        if (p !== c.play || tr !== c.trig) { c.play = p; c.trig = tr; changed = 1; }
    }
    if (changed) send(lastD);
    hint();
}
showLight.local = 1;
function show() {
    var D = { locks: locks, cells: [] }, playing = -1;
    lastD = null; lastSlots = null;
    if (!src) {
        step = 1; D.step = 1;
        label("no clip yet");
        send(D);
        hint();
        return;
    }
    if (!sourceThere() && !findSource() && !adoptRename()) {
        step = 1; D.step = 1;
        D.msg = "The clip \"" + src.n + "\" is gone or was renamed.";
        label("missing: " + src.n);
        send(D);
        hint();
        return;
    }
    label(nameOf(trackPath(src.t)) + ": " + src.n);
    playing = Number(get1(trackPath(src.t), "playing_slot_index"));
    var org = readClip(src.t, src.s), vs = findVariantsQuick(), k, c;
    D.ls = org.ls; D.le = org.le;
    D.cells.push({ label: "ORIGINAL", name: src.n, notes: short(org, null), play: playing === src.s ? 1 : 0,
                   trig: trig(src.s), there: 1 });
    for (k = 0; k < 4; k++) {
        if (vs[k] < 0) { D.cells.push({ label: LETTERS[k], there: 0, kind: kindFor(k) }); continue; }
        c = readClip(src.t, vs[k]);
        D.cells.push({ label: LETTERS[k], name: variantName(k), there: 1, notes: short(c, org),
                       kind: guessKind(c, org), play: playing === vs[k] ? 1 : 0, trig: trig(vs[k]) });
    }
    step = (vs[0] < 0 && vs[1] < 0 && vs[2] < 0 && vs[3] < 0) ? 3 : 4;
    D.step = step;
    send(D);
    lastD = D; lastSlots = [src.s, vs[0], vs[1], vs[2], vs[3]];
    hint();
}
show.local = 1;
function trig(s) { return Number(get1(slotPath(src.t, s), "is_triggered")) === 1 ? 1 : 0; }
trig.local = 1;
function send(D) {
    var s = enc(JSON.stringify(D));
    if (s === lastView) return;
    lastView = s;
    outlet(0, "json", s);
}
send.local = 1;
// The status line shows a message for a few seconds, then always the next step to take.
var msgT = 0, lastStatus = "", step = 1;
var STEPS = {
    1: "Step 1: click a MIDI clip in Session view.  Step 2: press GET CLIP (left).",
    3: "Step 3: press MAKE (right). Four variants appear in the slots below your clip.",
    4: "Step 4: click a picture to listen. LOCK the ones you like, press MAKE again for new tries."
};
function status(s) { msgT = Date.now(); setStatus(s); }
status.local = 1;
function setStatus(s) { if (s !== lastStatus) { lastStatus = s; outlet(1, "set", s); } }
setStatus.local = 1;
function hint() { if (Date.now() - msgT > 5000) setStatus(STEPS[step]); }
hint.local = 1;
status.local = 1;

// ------------------------------------------------------------------ messages
function ready_in() {
    ready = 1;
    findSource();
    show();
    msgT = 0;
    hint();
}
function tick() {
    if (!ready) return;
    tickN++;
    if (tickN % 24 === 0) show();         // every 6 seconds: notes and names (edits you made in the clips)
    else if (tickN % 2 === 0) showLight(); // twice a second: which clip plays / waits to start
}
function data(sym) { restore(sym); }
function vchange(k, v) {
    if (k < 0 || k > 3) return;
    vkind[k] = Math.max(0, Math.min(KINDS.length - 1, Math.floor(v)));
    if (ready) { lastView = ""; show(); }
}
// choosing a STYLE loads its template into the settings (not when the Set opens: then your own settings stay)
function stylekind(v) {
    style = Math.max(0, Math.min(TEMPLATES.length - 1, Math.floor(v)));
    if (!ready) return;
    for (var i = 0; i < SETKEYS.length; i++) { setting[SETKEYS[i]] = TEMPLATES[style][i]; outlet(4, SETKEYS[i], TEMPLATES[style][i]); }
    status("STYLE loaded its settings. Change them on the right if you like, then press MAKE.");
}
function opt(key, v) {
    if (setting[key] === undefined) return;
    setting[key] = Math.round(Number(v));
}
function amt(v) { amount = Math.max(0.01, Math.min(1, Number(v) / 100)); }
function lock(k, v) { if (k >= 0 && k < 4) locks[k] = v ? 1 : 0; if (ready) show(); }

function grab() {
    var hv = new LiveAPI("live_set view"), r = hv.get("highlighted_clip_slot"), id = r && r.length > 1 ? Number(r[1]) : 0;
    if (!id) { status("No clip slot selected. Click a MIDI clip in Session view first."); return; }
    var sl = new LiveAPI("id " + id), p = String(sl.unquotedpath || sl.path).replace(/"/g, "");
    var m = p.match(/tracks (\d+) clip_slots (\d+)/);
    if (!m) { status("Select a clip in a normal track in Session view."); return; }
    var t = Number(m[1]), s = Number(m[2]);
    if (!hasClip(t, s)) { status("That clip slot is empty. Select a MIDI clip."); return; }
    if (Number(get1(slotPath(t, s) + " clip", "is_midi_clip")) !== 1) { status("That is an audio clip. ZIJSPOOR works with MIDI clips."); return; }
    var nm = clipName(t, s), mm = nm.match(/^(.*) \[([A-D])\]$/), note = "";
    // a variant selected: use its original when that is still there
    if (mm) {
        var n = numSlots(t), q;
        for (q = 0; q < n; q++) if (hasClip(t, q) && clipName(t, q) === mm[1]) { s = q; nm = mm[1]; note = " (the original of the variant you selected)"; break; }
    }
    src = { t: t, s: s, n: nm };
    undo = null;
    lastVs = null;
    store();
    show();
    status("Source: " + (nm || "a clip without a name") + note + ". Now press MAKE (right).");
}

// BACK: how the variants were just before the last MAKE (this session only)
var undo = null;

// write a note list into a clip (all notes replaced)
function writeNotes(cp, notes, len) {
    var c = new LiveAPI(cp);
    c.call("remove_notes_extended", 0, 128, 0, len);
    if (notes.length) c.call("add_new_notes", { notes: notes });
}
writeNotes.local = 1;
function isOurs(t, s) {
    if (!hasClip(t, s)) return 0;
    var nm = clipName(t, s), k;
    for (k = 0; k < 4; k++) if (nm === variantName(k)) return 1;
    return 0;
}
isOurs.local = 1;

function make() {
    if (!src || !sourceThere()) { status("Select a MIDI clip in Session view and press GET CLIP first."); show(); return; }
    var org = readClip(src.t, src.s);
    if (!org.notes.length) { status("The source clip has no notes."); return; }
    if (!src.n) {     // give the source a name, so the variants can be found again
        src.n = "Clip " + (src.s + 1);
        at(slotPath(src.t, src.s) + " clip").set("name", src.n);
        store();
    }
    var vs = findVariants(), k, made = 0, kept = 0, newScenes = 0, used = {}, s, n, len = Math.max(org.len, org.le) + 1;
    var u = { t: src.t, n: src.n, items: [], scenes: [] };
    for (k = 0; k < 4; k++) if (vs[k] >= 0) used[vs[k]] = 1;
    // a scene put in at row r moves every slot from r down by one
    function shiftFrom(r) {
        var j, nu = {};
        for (j = 0; j < 4; j++) if (vs[j] >= r) vs[j]++;
        for (j in used) nu[Number(j) >= r ? Number(j) + 1 : j] = 1;
        used = nu;
        for (j = 0; j < u.items.length; j++) if (u.items[j].s >= r) u.items[j].s++;
        for (j = 0; j < u.scenes.length; j++) if (u.scenes[j] >= r) u.scenes[j]++;
    }
    for (k = 0; k < 4; k++) {
        if (locks[k] && vs[k] >= 0) { kept++; continue; }
        var target = vs[k];
        if (target < 0) {
            // the empty slots right below the source (past its own variants); when a clip of something else is in
            // the way, a new empty scene is put in just above it, so the variants stay together with the original
            n = numSlots(src.t);
            for (s = src.s + 1; s < n; s++) {
                if (used[s]) continue;
                if (!hasClip(src.t, s)) { target = s; break; }
                if (!isOurs(src.t, s)) break;
            }
            if (target < 0) {
                at("live_set").call("create_scene", s >= n ? -1 : s);
                if (s < n) shiftFrom(s);
                newScenes++;
                target = s >= n ? numSlots(src.t) - 1 : s;
                u.scenes.push(target);
            }
        }
        used[target] = 1;
        var cp = slotPath(src.t, target) + " clip";
        // A new variant is a copy of the source. A variant that is already there only gets new notes, so it keeps
        // playing (now with the new notes) and stays selected.
        if (vs[k] < 0) {
            u.items.push({ s: target, notes: null });
            var from = new LiveAPI(slotPath(src.t, src.s)), to = new LiveAPI(slotPath(src.t, target));
            from.call("duplicate_clip_to", "id " + to.id);
        } else {
            var before = readClip(src.t, target);
            u.items.push({ s: target, notes: before.notes.map(copyNote), len: Math.max(before.len, before.le) + 1 });
        }
        if (!ok(new LiveAPI(cp))) { status("Could not copy the clip into slot " + (target + 1) + "."); continue; }
        writeNotes(cp, makeNotes(org, kindFor(k)), len);
        if (vs[k] < 0) at(cp).set("name", variantName(k));
        made++;
    }
    undo = made ? u : null;
    lastView = ""; lastVs = null;
    show();
    status("Made " + made + (made === 1 ? " variant" : " variants") + (kept ? ", kept " + kept + " locked" : "") +
           (newScenes ? ", added " + newScenes + (newScenes === 1 ? " scene" : " scenes") : "") +
           ". Click a picture to hear it. BACK undoes this MAKE.");
}

// BACK: put the variants back as they were before the last MAKE, in one click (instead of many Ctrl/Cmd+Z)
function goback() {
    if (!undo || !src || undo.t !== src.t || undo.n !== src.n) { status("Nothing to go back to (BACK works once, after MAKE)."); return; }
    var i, it, n = 0;
    for (i = undo.items.length - 1; i >= 0; i--) {
        it = undo.items[i];
        if (!hasClip(undo.t, it.s)) continue;
        if (it.notes === null) at(slotPath(undo.t, it.s)).call("delete_clip");
        else writeNotes(slotPath(undo.t, it.s) + " clip", it.notes, it.len);
        n++;
    }
    // scenes that MAKE added go away again, but only when they are still empty on every track
    for (i = undo.scenes.length - 1; i >= 0; i--) {
        var sc = undo.scenes[i], t, nt = at("live_set").getcount("tracks"), empty = 1;
        for (t = 0; t < nt && empty; t++) if (sc < numSlots(t) && hasClip(t, sc)) empty = 0;
        if (empty) at("live_set").call("delete_scene", sc);
    }
    undo = null;
    lastView = ""; lastVs = null;
    show();
    status(n ? "Back to how it was before the last MAKE." : "Nothing to go back to.");
}

function clear() {
    if (!src || !sourceThere()) { status("No source clip."); return; }
    var vs = findVariants(), k, n = 0;
    for (k = 0; k < 4; k++) if (vs[k] >= 0 && !locks[k]) { at(slotPath(src.t, vs[k])).call("delete_clip"); n++; }
    lastView = ""; lastVs = null;
    show();
    status(n ? "Deleted " + n + (n === 1 ? " variant" : " variants") + (locks.join("") !== "0000" ? " (locked ones kept)" : "") + "." : "Nothing to delete.");
}

// play cell i (0 = original, 1-4 = A-D) and select it, so it shows in the clip view
function play(i) {
    if (!src || !sourceThere()) return;
    var s = -1;
    if (i === 0) s = src.s;
    else { var vs = findVariants(); s = vs[i - 1]; }
    if (s < 0) { status("Variant " + LETTERS[i - 1] + " is not there yet. Press MAKE."); return; }
    var sl = new LiveAPI(slotPath(src.t, s));
    sl.call("fire");
    new LiveAPI("live_set view").set("highlighted_clip_slot", "id", Number(sl.id));
    show();
    status("Playing " + (i === 0 ? "the original" : "variant " + LETTERS[i - 1]) + ".");
}
function stop() {
    if (!src) return;
    at(trackPath(src.t)).call("stop_all_clips");
    status("Stopped.");
}
