// NACHTBUS - SOUND ENGINE section dice / back / init, page switching (js)
autowatch = 0;
inlets = 1;
outlets = 1;
setinletassist(0, "die n, back n, init n, page n, ready");

var PARAMS = [{"v": "pg1_kick_tune", "s": 0, "t": "f", "mn": 30, "mx": 80, "d": 46, "roll": [38, 58], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg1_kick_sweep", "s": 0, "t": "f", "mn": 60, "mx": 300, "d": 110, "roll": [80, 200], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg1_kick_dec", "s": 0, "t": "f", "mn": 60, "mx": 600, "d": 170, "roll": [110, 320], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg1_kick_knock", "s": 0, "t": "f", "mn": -48, "mx": -6, "d": -18, "roll": [-36, -10], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg2_sub_note", "s": 1, "t": "i", "mn": 24, "mx": 43, "d": 38, "roll": null, "keep": 1, "midi": 1, "hiss": 0}, {"v": "pg1_kick_drive", "s": 0, "t": "f", "mn": 1, "mx": 4, "d": 1.8, "roll": [1.2, 2.8], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg1_duck", "s": 0, "t": "f", "mn": 0, "mx": 100, "d": 70, "roll": [40, 90], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg1_duck_time", "s": 0, "t": "f", "mn": 20, "mx": 400, "d": 120, "roll": [70, 260], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg3_root", "s": 2, "t": "e", "mn": 0, "mx": 11, "d": 2, "roll": null, "keep": 1, "midi": 1, "hiss": 0}, {"v": "pg3_detune", "s": 2, "t": "f", "mn": 0, "mx": 30, "d": 7, "roll": [3, 14], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg3_stab_dec", "s": 2, "t": "f", "mn": 50, "mx": 1000, "d": 220, "roll": [120, 600], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg3_cutoff", "s": 2, "t": "f", "mn": 100, "mx": 8000, "d": 700, "roll": [350, 1600], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg3_res", "s": 2, "t": "f", "mn": 0, "mx": 0.6, "d": 0.25, "roll": [0.1, 0.45], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg3_lfo_rate", "s": 2, "t": "e", "mn": 0, "mx": 5, "d": 3, "roll": [2, 5], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg3_lfo_depth", "s": 2, "t": "f", "mn": 0, "mx": 3, "d": 1.2, "roll": [0.6, 2.2], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg3_lfo_shape", "s": 2, "t": "e", "mn": 0, "mx": 3, "d": 0, "roll": [0, 3], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg5_echo_time", "s": 4, "t": "e", "mn": 0, "mx": 10, "d": 6, "roll": [4, 9], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg5_feedback", "s": 4, "t": "f", "mn": 0, "mx": 90, "d": 62, "roll": [45, 78], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg5_echo_lc", "s": 4, "t": "f", "mn": 20, "mx": 1000, "d": 250, "roll": [120, 500], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg5_echo_hc", "s": 4, "t": "f", "mn": 500, "mx": 8000, "d": 2000, "roll": [1200, 4000], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg5_room_dec", "s": 4, "t": "f", "mn": 0.5, "mx": 12, "d": 4.5, "roll": [2.5, 8], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg5_room_lp", "s": 4, "t": "f", "mn": 800, "mx": 12000, "d": 3000, "roll": [1800, 6000], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg5_predelay", "s": 4, "t": "f", "mn": 0, "mx": 120, "d": 30, "roll": [10, 70], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg5_room_lc", "s": 4, "t": "f", "mn": 20, "mx": 600, "d": 180, "roll": [100, 350], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg4_open_dec", "s": 3, "t": "f", "mn": 20, "mx": 400, "d": 110, "roll": [60, 220], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg4_closed_dec", "s": 3, "t": "f", "mn": 4, "mx": 60, "d": 12, "roll": [6, 30], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg4_open_lvl", "s": 3, "t": "f", "mn": 0, "mx": 1, "d": 0.85, "roll": [0.5, 1], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg4_closed_lvl", "s": 3, "t": "f", "mn": 0, "mx": 1, "d": 0.28, "roll": [0.15, 0.5], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg4_swing", "s": 3, "t": "f", "mn": 50, "mx": 75, "d": 58, "roll": [52, 66], "keep": 0, "midi": 1, "hiss": 0}, {"v": "pg4_hat_duck", "s": 3, "t": "f", "mn": 0, "mx": 100, "d": 60, "roll": [30, 85], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg4_hduck_time", "s": 3, "t": "f", "mn": 20, "mx": 300, "d": 80, "roll": [40, 160], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg4_hiss", "s": 3, "t": "f", "mn": -70, "mx": -30, "d": -46, "roll": null, "keep": 1, "midi": 0, "hiss": 1}, {"v": "pg2_sub_dec", "s": 1, "t": "f", "mn": 20, "mx": 2000, "d": 2000, "roll": [200, 1500], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg3_scale", "s": 2, "t": "e", "mn": 0, "mx": 2, "d": 0, "roll": null, "keep": 1, "midi": 1, "hiss": 0}, {"v": "pg3_voicing", "s": 2, "t": "e", "mn": 0, "mx": 8, "d": 0, "roll": null, "keep": 1, "midi": 1, "hiss": 0}, {"v": "pg1_k_chirp", "s": 0, "t": "f", "mn": 0, "mx": 2000, "d": 700, "roll": [300, 1400], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg1_k_stime", "s": 0, "t": "f", "mn": 5, "mx": 80, "d": 22, "roll": [12, 40], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg1_k_body", "s": 0, "t": "f", "mn": 0, "mx": 100, "d": 22, "roll": [5, 45], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg1_k_click", "s": 0, "t": "f", "mn": 0, "mx": 200, "d": 100, "roll": [40, 160], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg1_k_att", "s": 0, "t": "f", "mn": 0.1, "mx": 20, "d": 0.4, "roll": [0.2, 3], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg1_k_hold", "s": 0, "t": "f", "mn": 0, "mx": 60, "d": 10, "roll": [2, 30], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg1_k_ktone", "s": 0, "t": "f", "mn": 80, "mx": 1000, "d": 230, "roll": [150, 500], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg1_k_room", "s": 0, "t": "f", "mn": 0, "mx": 50, "d": 0, "roll": [0, 15], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg2_s_fine", "s": 1, "t": "f", "mn": -50, "mx": 50, "d": 0, "roll": null, "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg2_s_shape", "s": 1, "t": "f", "mn": 0, "mx": 100, "d": 0, "roll": [0, 40], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg2_s_harm", "s": 1, "t": "f", "mn": 0, "mx": 100, "d": 12, "roll": [0, 35], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg2_s_drive", "s": 1, "t": "f", "mn": 0, "mx": 100, "d": 100, "roll": [30, 100], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg2_s_att", "s": 1, "t": "f", "mn": 1, "mx": 100, "d": 4, "roll": [2, 20], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg2_s_rel", "s": 1, "t": "f", "mn": 1, "mx": 200, "d": 4, "roll": [2, 40], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg2_s_tone", "s": 1, "t": "f", "mn": 40, "mx": 2000, "d": 2000, "roll": [150, 2000], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg2_s_duck", "s": 1, "t": "f", "mn": 0, "mx": 100, "d": 100, "roll": [60, 100], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg3_c_oct", "s": 2, "t": "i", "mn": -2, "mx": 2, "d": 0, "roll": null, "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg3_c_voices", "s": 2, "t": "e", "mn": 0, "mx": 2, "d": 2, "roll": [1, 2], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg3_c_fdec", "s": 2, "t": "f", "mn": 10, "mx": 150, "d": 55, "roll": [30, 90], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg3_c_drive", "s": 2, "t": "f", "mn": 0.5, "mx": 5, "d": 1.4, "roll": [0.8, 2.5], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg3_c_att", "s": 2, "t": "f", "mn": 0.5, "mx": 200, "d": 2, "roll": [1, 25], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg3_c_famt", "s": 2, "t": "f", "mn": 0, "mx": 5, "d": 2.2, "roll": [1, 3.5], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg3_c_slope", "s": 2, "t": "e", "mn": 0, "mx": 1, "d": 1, "roll": null, "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg3_c_width", "s": 2, "t": "f", "mn": 0, "mx": 150, "d": 100, "roll": [60, 130], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg4_h_pitch", "s": 3, "t": "f", "mn": 0.5, "mx": 2, "d": 1, "roll": [0.8, 1.3], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg4_h_metal", "s": 3, "t": "f", "mn": 0, "mx": 100, "d": 10, "roll": [5, 40], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg4_h_sizzle", "s": 3, "t": "f", "mn": 5000, "mx": 16000, "d": 9800, "roll": [7000, 13000], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg4_h_drive", "s": 3, "t": "f", "mn": 1, "mx": 4, "d": 1, "roll": [1, 2], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg4_h_att", "s": 3, "t": "f", "mn": 0, "mx": 20, "d": 0, "roll": [0, 3], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg4_h_choke", "s": 3, "t": "f", "mn": 0, "mx": 100, "d": 0, "roll": [0, 60], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg4_h_tone", "s": 3, "t": "f", "mn": 3000, "mx": 12000, "d": 7200, "roll": [5000, 9500], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg4_h_room", "s": 3, "t": "f", "mn": 0, "mx": 200, "d": 100, "roll": [50, 150], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg5_e_wrate", "s": 4, "t": "f", "mn": 0.05, "mx": 5, "d": 0.31, "roll": [0.15, 1], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg5_e_wow", "s": 4, "t": "f", "mn": 0, "mx": 100, "d": 20, "roll": [5, 50], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg5_e_pp", "s": 4, "t": "f", "mn": 0, "mx": 100, "d": 100, "roll": [50, 100], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg5_e_drive", "s": 4, "t": "f", "mn": 0.5, "mx": 4, "d": 1, "roll": [0.8, 2], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg5_r_diff", "s": 4, "t": "f", "mn": 0, "mx": 100, "d": 100, "roll": [60, 100], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg5_r_size", "s": 4, "t": "f", "mn": 0.5, "mx": 2, "d": 1.3, "roll": [0.9, 1.8], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg5_r_mod", "s": 4, "t": "f", "mn": 0, "mx": 100, "d": 25, "roll": [10, 60], "keep": 0, "midi": 0, "hiss": 0}, {"v": "pg5_e_hats", "s": 4, "t": "f", "mn": 0, "mx": 200, "d": 100, "roll": [40, 160], "keep": 0, "midi": 0, "hiss": 0}];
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
