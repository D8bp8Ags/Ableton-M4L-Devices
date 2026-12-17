import os
HERE = os.path.dirname(os.path.abspath(__file__))
import json
from params import ENGINE, SYNTH, SUBDEC, SCALE, VOICING, tab_of, instr_var
KEEP = ("root", "sub_note", "hiss", "scale", "voicing")   # INIT leaves these alone (they are musical choices)
# these knobs also change what NACHTBUS MIDI plays (LINK), so they stay active when a lane is muted
MIDIKEEP = ("root", "scale", "voicing", "swing", "sub_note")   # sub_note: LINK sends it since v2.4
meta = []
for p in ENGINE + [SUBDEC, SCALE, VOICING] + SYNTH:
    v, ln, sn, sec, t, mn, mx, d, us, un, ex, roll, gp = p
    # section = instrument page: 0 KICK, 1 SUB, 2 CHORD, 3 HATS, 4 FX
    meta.append(dict(v=instr_var(v), s=tab_of(v), t=t, mn=mn, mx=mx, d=d, roll=roll, keep=1 if v in KEEP else 0,
                     midi=1 if v in MIDIKEEP else 0, hiss=1 if v == "hiss" else 0))
js = r'''// NACHTBUS - SOUND ENGINE section dice / back / init, page switching (js)
autowatch = 0;
inlets = 1;
outlets = 1;
setinletassist(0, "die n, back n, init n, page n, ready");

var PARAMS = %s;
var MAXUNDO = 32;
var NSEC = 5;   // instrument pages: 0 KICK, 1 SUB, 2 CHORD, 3 HATS, 4 FX
var hist = [[], [], [], [], []];
var isReady = 0;

function obj(v) { return this.patcher.getnamed(v); }

function ready() { isReady = 1; }

function sectionParams(s) {
    var out = [], i;
    for (i = 0; i < PARAMS.length; i++) if (PARAMS[i].s == s) out.push(PARAMS[i]);
    return out;
}

function snapshot(s) {
    var ps = sectionParams(s), snap = [], i, o;
    for (i = 0; i < ps.length; i++) {
        o = this.patcher.getnamed(ps[i].v);
        snap.push(o ? Number(o.getvalueof()) : ps[i].d);
    }
    hist[s].push(snap);
    while (hist[s].length > MAXUNDO) hist[s].shift();
}

function setp(p, v) {
    var o = this.patcher.getnamed(p.v);
    if (!o) return;
    if (p.t == "f") o.message("float", Number(v));
    else o.message("int", Math.round(v));
}

function die(s) {
    if (!isReady) return;
    s = Math.max(0, Math.min(NSEC - 1, Math.round(s)));
    snapshot(s);
    var ps = sectionParams(s), i, p, lo, hi, r;
    for (i = 0; i < ps.length; i++) {
        p = ps[i];
        if (!p.roll) continue;               // Root, Sub Note and Hiss are never rolled
        lo = p.roll[0]; hi = p.roll[1];
        if (p.t == "e" || p.t == "i") r = lo + Math.floor(Math.random() * (hi - lo + 1));
        else {
            // log-ish distribution for wide frequency/time ranges
            if (lo > 0 && hi / lo > 4) r = Math.exp(Math.log(lo) + Math.random() * (Math.log(hi) - Math.log(lo)));
            else r = lo + Math.random() * (hi - lo);
        }
        setp(p, r);
    }
}

function back(s) {
    s = Math.max(0, Math.min(NSEC - 1, Math.round(s)));
    if (hist[s].length == 0) return;
    var snap = hist[s].pop(), ps = sectionParams(s), i;
    for (i = 0; i < ps.length && i < snap.length; i++) setp(ps[i], snap[i]);
}

function init(s) {
    if (!isReady) return;
    s = Math.max(0, Math.min(NSEC - 1, Math.round(s)));
    snapshot(s);
    var ps = sectionParams(s), i;
    for (i = 0; i < ps.length; i++) {
        if (ps[i].keep) continue;            // keep key, sub note, scale and hiss as they are
        setp(ps[i], ps[i].d);
    }
}

function initall() {
    if (!isReady) return;
    var s;
    for (s = 0; s < NSEC; s++) init(s);
}

var curPage = 0;
function page(n) {
    n = Math.round(n);
    curPage = n;
    this.patcher.apply(function (o) {
        var vn = o.varname;
        if (!vn || vn.length < 4 || vn.substr(0, 2) != "pg") return true;
        var pg = Number(vn.charAt(2));
        // the "lane is off" note only shows on its page while that lane is muted
        if (vn.indexOf("_offnote") > 0) { o.hidden = (pg == n && pageOff[pg - 1]) ? 0 : 1; return true; }
        o.hidden = (pg != n) ? 1 : 0;
        return true;
    });
}

// ---- muted lanes: grey out the knobs that only change the built-in sound of that lane
// lanes: 0 KICK 1 SUB 2 CHORD 3 PITCH 4 OPEN 5 CLOSED 6 HISS; pages: 0 KICK 1 SUB 2 CHORD 3 HATS 4 FX
var muted = [0, 0, 0, 0, 0, 0, 0];
var pageOff = [0, 0, 0, 0, 0];
function lanemute(lane, v) {
    lane = Math.round(lane);
    if (lane < 0 || lane > 6) return;
    muted[lane] = v > 0 ? 1 : 0;
    applyMutes();
}
function applyMutes() {
    pageOff = [muted[0], muted[1], muted[2], (muted[4] && muted[5]) ? 1 : 0, 0];
    var i, p, off, o, s;
    for (i = 0; i < PARAMS.length; i++) {
        p = PARAMS[i];
        off = p.hiss ? muted[6] : (pageOff[p.s] && !p.midi);
        o = this.patcher.getnamed(p.v);
        if (o) o.message("active", off ? 0 : 1);
    }
    for (s = 0; s < 4; s++) {
        var names = ["die", "back", "init"];
        for (i = 0; i < 3; i++) { o = this.patcher.getnamed("pg" + (s + 1) + "_" + names[i]); if (o) o.message("active", pageOff[s] ? 0 : 1); }
        o = this.patcher.getnamed("pg" + (s + 1) + "_offnote");
        if (o) o.hidden = (curPage == s + 1 && pageOff[s]) ? 0 : 1;
    }
    // SUB=KEY and RND MELODY change the Sub Note / tones that NACHTBUS MIDI plays too: always active
}
// after loading: read the stored mute buttons once
function readmutes() {
    var i, o;
    for (i = 0; i < 7; i++) { o = this.patcher.getnamed("lane_mute" + i); if (o) muted[i] = Number(o.getvalueof()) > 0 ? 1 : 0; }
    applyMutes();
}
''' % json.dumps(meta)
open(os.path.join(HERE, "..", "device", "nb_engine.js"), "w").write(js)
