// NACHTBUS - sequencer grid, pattern state, ROLL / BACK / INIT, undo (jsui)
// Pattern playback itself runs sample-accurate inside gen~; this file only edits,
// stores and displays the pattern and pushes it to gen~ as parameters.
autowatch = 0;
inlets = 1;
outlets = 6;   // 5: pattern text to the pattr "nb_pattern"   0: messages to gen~   1: hiss level to the Hiss dial   2: initall   3: "set n" to the slot tab
               // 4: LINK - NACHTBUS sends its current pattern to NACHTBUS MIDI ("linkpat <slot> <SLOTLEN values>")
setinletassist(0, "edits, tick position, ROLL/BACK/INIT, mutes, dice");
setoutletassist(0, "to gen~");
setoutletassist(1, "hiss level (dB) to Hiss dial");
setoutletassist(2, "initall -> engine (INIT resets the sound too)");
setoutletassist(3, "set <slot> -> pattern slot tab");

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var KICK = 0, SUB = 1, CHORD = 2, PITCH = 3, OPEN = 4, CLOSED = 5, HISS = 6;
var DIRNAMES = ["FWD", "REV", "PING"];
var COLNAMES = ["AIR", "DUST", "DARK"];
var MOTNAMES = ["STEADY", "BREATH", "PUMP", "CRACKLE"];
var MAXUNDO = 32;
// "midi" argument: NACHTBUS MIDI (no hiss row)
var MIDIMODE = (jsarguments.length > 1 && jsarguments[1] == "midi");

var ROWH = 22, CELLH = 19, STEPW = 27, CELLW = 24;
var LOCKX = 441, LOCKW = 20, OPTX = 463, OPTW = 13, LENX = 506, LENW = 40, DIRX = 548, DIRW = 31, RATEX = 581, SIDEW = 54, RATEW = 54;
var NSTEP = 64;      // steps per lane (4 bars of 16); the grid shows one bar ("page") at a time
var SLOTLEN = 913;   // values per slot: steps 6x64, chance 6x64, len 6, dir 6, rate + hiss 5, sub tones 64, chord tones 64
var EXPORTSTEPS = 128;   // MIDI clip export: 8 bars   // v5 slot (16 steps)
// version of this script: shown in the grid (MIDI) and in the Max console, so you can see which file Max loaded
var SLOTNAMES = ["A", "B", "C", "D", "E", "F", "G", "H"];

var LANECOL = [
    [0.925, 0.357, 0.314],   // kick  - Live red   (MIDI Monitor: aftertouch)
    [0.278, 0.412, 0.694],   // sub   - Live blue  (MIDI Monitor: CC)
    [0.725, 0.863, 0.914],   // chord - Live light blue (selected device title)
    [0.345, 0.753, 0.816],   // pitch - Live cyan  (knob ring)
    [0.388, 0.843, 0.365],   // open  - Live green (MIDI Monitor: pitchbend)
    [0.557, 0.557, 0.557]    // closed- Live grey
];

var slots = [], used = [1, 0, 0, 0, 0, 0, 0, 0], cur = 0, queued = -1;
var locks = [0, 0, 0, 0, 0, 0, 0];
var lenLocks = [0, 0, 0, 0, 0, 0];   // shift-click LEN: ROLL, RND and INIT keep this lane's length
// what RND and ROLL may change per lane: [V = velocity, T = tone, % = chance]; off = keep what you set
var rndOpt = [[1, 0, 1], [1, 1, 1], [1, 1, 1], [0, 1, 0], [1, 0, 1], [1, 0, 1]];
var OPTHAS = [[1, 0, 1], [1, 1, 1], [1, 1, 1], [0, 1, 0], [1, 0, 1], [1, 0, 1]];   // which lane has which switch
var OPTNAMES = ["V", "T", "%"];
function defaultRndOpt() { return [[1, 0, 0], [1, 1, 0], [1, 1, 0], [0, 1, 0], [1, 0, 0], [1, 0, 0]]; }
defaultRndOpt.local = 1;
rndOpt = defaultRndOpt();
(function () { var i; for (i = 0; i < 8; i++) slots.push(initState()); })();
var state = slots[0];
var mutes = [0, 0, 0, 0, 0, 0, 0];
var history = [];
var pos = -1;
var playing = 0;
var ready = 0;
var linked = 0;      // NACHTBUS MIDI with LINK on: NACHTBUS is in charge of the pattern, editing here is off
var drag = null;
var flash = "", flashTask = null;
var page = 0, follow = 1;   // which bar the grid shows; FOLLOW = jump along with the playhead
var lastSent = {};          // only changed values go to gen~ (64-step lanes = ~500 values)
var outLane = 0;   // NACHTBUS MIDI "OUT" menu: 0 all, 1 kick, 2 sub, 3 chord, 4 open, 5 closed, 6 drums

// ------------------------------------------------------------------ state
function emptySteps() { var a = [], i; for (i = 0; i < NSTEP; i++) a.push(0); return a; }
// steps of one bar, repeated in all 4 bars (so a longer LEN repeats the bar)
function onSteps(list) { var a = emptySteps(), i, b; for (b = 0; b < NSTEP; b += 16) for (i = 0; i < list.length; i++) a[b + list[i]] = 1; return a; }
function repeatBar(bar) { var a = [], i; for (i = 0; i < NSTEP; i++) a.push(bar[i % 16]); return a; }

function initState() {
    var s = {
        steps: [
            onSteps([0, 4, 8, 12]),
            onSteps([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]),
            emptySteps(),
            emptySteps(),
            onSteps([2, 6, 10, 14]),
            onSteps([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15])
        ],
        len: [16, 16, 16, 16, 16, 16],
        dir: [0, 0, 0, 0, 0, 0],
        prate: 0,
        hcol: 0, hmot: 0, hlvl: -46, hbr: 4,
        prob: [full100(), full100(), full100(), full100(), full100(), full100()],
        cdeg: emptySteps(),     // tone of each CHORD step (added to the PITCH lane), -7..+7
        sdeg: emptySteps()      // tone of each SUB step, in steps of the scale (-7..+7, 0 = Sub Note)
    };
    var b;
    for (b = 0; b < NSTEP; b += 16) { s.steps[CHORD][b + 3] = 0.85; s.steps[CHORD][b + 10] = 0.6; s.steps[CHORD][b + 14] = 0.45; }
    return s;
}

function full100() { var a = [], i; for (i = 0; i < NSTEP; i++) a.push(100); return a; }

function cloneState(s) { return JSON.parse(JSON.stringify(s)); }

function pushUndo() {
    history.push(cloneState(state));
    while (history.length > MAXUNDO) history.shift();
}

// one slot as SLOTLEN numbers (for storage and for LINK)
function flatSlot(st, out) {
    var l, i;
    for (l = 0; l < 6; l++) for (i = 0; i < NSTEP; i++) out.push(st.steps[l][i]);
    for (l = 0; l < 6; l++) for (i = 0; i < NSTEP; i++) out.push(st.prob[l][i]);
    for (l = 0; l < 6; l++) out.push(st.len[l]);
    for (l = 0; l < 6; l++) out.push(st.dir[l]);
    out.push(st.prate, st.hcol, st.hmot, st.hlvl, st.hbr);
    for (i = 0; i < NSTEP; i++) out.push(st.sdeg[i]);
    for (i = 0; i < NSTEP; i++) out.push(st.cdeg[i]);
}

function readSlot(a, k, st) {
    var l, i;
    for (l = 0; l < 6; l++) for (i = 0; i < NSTEP; i++) st.steps[l][i] = Number(a[k++]);
    for (l = 0; l < 6; l++) for (i = 0; i < NSTEP; i++) st.prob[l][i] = clampi(a[k++], 0, 100);
    for (l = 0; l < 6; l++) st.len[l] = clampi(a[k++], 1, NSTEP);
    for (l = 0; l < 6; l++) st.dir[l] = clampi(a[k++], 0, 2);
    st.prate = clampi(a[k++], 0, 1);
    st.hcol = clampi(a[k++], 0, 2);
    st.hmot = clampi(a[k++], 0, 3);
    st.hlvl = clamp(Number(a[k++]), -70, -30);
    st.hbr = Number(a[k++]) < 3 ? 2 : 4;
    for (i = 0; i < NSTEP; i++) st.sdeg[i] = clampi(a[k++], -7, 7);
    for (i = 0; i < NSTEP; i++) st.cdeg[i] = clampi(a[k++], -7, 7);
    return k;
}

function blobArray() {
    var out = [10, cur], i, j;
    for (i = 0; i < 7; i++) out.push(locks[i]);
    for (i = 0; i < 6; i++) out.push(lenLocks[i]);
    for (i = 0; i < 6; i++) for (j = 0; j < 3; j++) out.push(rndOpt[i][j]);
    for (i = 0; i < 8; i++) out.push(used[i]);
    for (i = 0; i < 8; i++) if (used[i]) flatSlot(slots[i], out);
    return out;
}

// stored format: [10, current slot, locks x7, length locks x6, RND switches 6x3, used x8, then SLOTLEN values per used slot]
// (format 9 is the same without the RND switches)
function restoreBlob(a) {
    var k = 2, i, j, ver = Number(a[0]);
    if ((ver != 9 && ver != 10) || a.length < 2 + 7 + 6 + 8 + (ver == 10 ? 18 : 0)) return;
    cur = clampi(a[1], 0, 7);
    for (i = 0; i < 7; i++) locks[i] = a[k++] ? 1 : 0;
    for (i = 0; i < 6; i++) lenLocks[i] = a[k++] ? 1 : 0;
    rndOpt = defaultRndOpt();
    if (ver == 10) for (i = 0; i < 6; i++) for (j = 0; j < 3; j++) rndOpt[i][j] = (a[k++] && OPTHAS[i][j]) ? 1 : 0;
    for (i = 0; i < 8; i++) used[i] = a[k++] ? 1 : 0;
    for (i = 0; i < 8; i++) {
        slots[i] = initState();
        if (used[i] && a.length >= k + SLOTLEN) k = readSlot(a, k, slots[i]);
    }
    state = slots[cur];
    queued = -1;
    lastSent = {};
    sendAll(1);
    outlet(3, "set", cur);
    mgraphics.redraw();
}
restoreBlob.local = 1;

// ------------------------------------------------------------------ storage in the Live Set
// The pattern is stored as the value of the pattr "nb_pattern" (Parameter Mode, Blob, Stored Only).
// Live saves that value in the Set and in presets, and copies it when a device or track is duplicated.
// The grid writes the value into the pattr (outlet 5); when Live restores the device, the pattr sends it back.
// The value is one text: "nb9_0_0_100*12_..." (the blobArray numbers joined by "_", runs packed as value*count).
var lastBlob = "";
var storePending = 0;
// every change is stored right away; while you drag it is stored once, on release (= one Undo step)
function markDirty() { if (drag) storePending = 1; else storeNow(); }
markDirty.local = 1;
function storeNow() {
    storePending = 0;
    var s = "nb" + packBlob(blobArray());
    if (s == lastBlob) return;
    lastBlob = s;
    outlet(5, s);
}
storeNow.local = 1;
// the pattr restoring (or echoing) its value: the message name is the stored text
function anything() {
    var s = messagename;
    if (s.substring(0, 2) != "nb" || s == lastBlob) return;
    var a = unpackBlob(s.substring(2));
    if (a.length < 100) return;
    lastBlob = s;
    restoreBlob(a);
}
function packBlob(a) {
    var p = [], i = 0, j;
    while (i < a.length) {
        j = i + 1;
        while (j < a.length && a[j] === a[i]) j++;
        p.push(j - i > 2 ? a[i] + "*" + (j - i) : (j - i == 2 ? a[i] + "_" + a[i] : "" + a[i]));
        i = j;
    }
    return p.join("_");
}
packBlob.local = 1;
function unpackBlob(s) {
    var p = String(s).split("_"), a = [], i, k, n, v;
    for (i = 0; i < p.length; i++) {
        k = p[i].indexOf("*");
        if (k < 0) { a.push(Number(p[i])); continue; }
        v = Number(p[i].substring(0, k)); n = Number(p[i].substring(k + 1));
        while (n-- > 0) a.push(v);
    }
    return a;
}
unpackBlob.local = 1;

// ------------------------------------------------------------------ output to gen~
// on/off of 16 steps (bar q) as a number: bit i = step q*16+i
function maskOf(l, q) { var m = 0, i; q = q || 0; for (i = 0; i < 16; i++) if (state.steps[l][q * 16 + i] > 0) m += Math.pow(2, i); return m; }

// send one gen~ parameter, but only when it changed (force: after load / bang)
function gp(name, v) {
    if (lastSent[name] === v) return;
    lastSent[name] = v;
    outlet(0, name, v);
}
gp.local = 1;

function sendAll(withHiss) {
    var i, q;
    for (q = 0; q < 4; q++) {
        gp("p_k" + q, maskOf(KICK, q));
        gp("p_s" + q, maskOf(SUB, q));
        gp("p_o" + q, maskOf(OPEN, q));
        gp("p_h" + q, maskOf(CLOSED, q));
    }
    for (i = 0; i < NSTEP; i++) gp("p_cl" + i, state.steps[CHORD][i]);
    for (i = 0; i < NSTEP; i++) gp("p_pt" + i, state.steps[PITCH][i]);
    for (i = 0; i < NSTEP; i++) gp("p_sd" + i, state.sdeg[i]);
    for (i = 0; i < NSTEP; i++) gp("p_cd" + i, state.cdeg[i]);
    // velocity of each step of the on/off lanes (off steps keep 1: they do not play anyway)
    var vl = [[KICK, "p_kv"], [SUB, "p_sv"], [OPEN, "p_ov"], [CLOSED, "p_hv"]], vk;
    for (vk = 0; vk < vl.length; vk++) for (i = 0; i < NSTEP; i++) {
        var sv_ = state.steps[vl[vk][0]][i];
        gp(vl[vk][1] + i, sv_ > 0 ? sv_ : 1);
    }
    for (i = 0; i < 6; i++) { gp("p_len" + i, state.len[i]); gp("p_dir" + i, state.dir[i]); }
    gp("p_prate", state.prate);
    gp("p_hcol", state.hcol);
    gp("p_hmot", state.hmot);
    gp("p_hbr", state.hbr);
    for (i = 0; i < 7; i++) gp("p_m" + i, mutes[i]);
    var pl = [0, 1, 2, 4, 5], j;
    for (j = 0; j < pl.length; j++) for (i = 0; i < NSTEP; i++) gp("p_pr" + pl[j] + "_" + i, state.prob[pl[j]][i]);
    if (withHiss) outlet(1, state.hlvl);
    linkSend();
}

function linkSend() {
    if (MIDIMODE) return;
    var lp = ["linkpat", cur];
    flatSlot(state, lp);
    outlet(4, lp);
}
linkSend.local = 1;

// NACHTBUS MIDI with LINK on: take over the pattern NACHTBUS is playing (stored in the current slot)
function linkpat() {
    var a = arrayfromargs(arguments);
    if (!MIDIMODE || a.length < 1 + SLOTLEN) return;
    var st = initState();
    readSlot(a, 1, st);
    slots[cur] = st; used[cur] = 1; state = st; queued = -1;
    sendAll(0);
    markDirty();
    mgraphics.redraw();
}
// LINK on/off (NACHTBUS MIDI): the grid is shown dimmed and does not react to editing
function linkmode(v) { linked = (MIDIMODE && v > 0) ? 1 : 0; regrey(); mgraphics.redraw(); }
function outlane(n) { outLane = clampi(n, 0, 6); regrey(); mgraphics.redraw(); }
// NACHTBUS MIDI: grey (active 0) every setting that does nothing right now, because its lane is off here
// (mute or OUT menu) or because LINK takes it over. Settings that only shape the pattern stay as they are.
function act(name, on) {
    if (!this.patcher) return;
    var o = this.patcher.getnamed(name);
    if (o) o.message("active", on ? 1 : 0);
}
act.local = 1;
function regrey() {
    if (!MIDIMODE) return;
    var k = laneLive(KICK), s = laneLive(SUB), c = laneLive(CHORD), o = laneLive(OPEN), h = laneLive(CLOSED);
    var tie = Math.round(dialval("pg0_subtie", 1)) > 0, cgate = Math.round(dialval("pg0_chlen", 1)) < 5;
    var nl = !linked;
    act("pg0_kicknote", k); act("pg0_opennote", o); act("pg0_closednote", h);
    act("pg0_vel", k || o || h); act("pg0_subvel", s);
    act("pg0_gate", k || o || h || (s && !tie) || (c && cgate));
    act("pg0_swing", nl && h);
    act("pg0_root", nl && (s || c)); act("pg0_scale", nl && (s || c));
    act("pg0_subnote", nl && s); act("pg0_subfollow", nl && s); act("pg0_subtie", s);
    act("pg0_suboct", linked && s);
    act("pg0_choct", c); act("pg0_chlen", c); act("pg0_voicing", nl && c);
}
// does this instance send lane l (KICK..CLOSED)? (export follows the OUT menu too)
function laneOut(l) {
    if (!MIDIMODE || outLane == 0) return 1;
    var code = { 0: 1, 1: 2, 2: 3, 4: 4, 5: 5 }[l];
    return outLane == code || (outLane == 6 && (l == KICK || l == OPEN || l == CLOSED));
}
laneOut.local = 1;
// does this lane really sound / go out from THIS device? (mute, OUT menu; PITCH only matters when CHORD does)
function laneLive(l) {
    if (l == PITCH) return !mutes[PITCH] && !mutes[CHORD] && laneOut(CHORD);
    return !mutes[l] && laneOut(l);
}
laneLive.local = 1;

// NACHTBUS asked to resend everything (a NACHTBUS MIDI just switched LINK on)
function linkdump() { if (!MIDIMODE) { linkSend(); } }

function changed(withHiss) {
    sendAll(withHiss);
    markDirty();
    mgraphics.redraw();
}

// ------------------------------------------------------------------ messages
function loadbang() { lastSent = {}; sendAll(0); }

function bang() { lastSent = {}; sendAll(1); mgraphics.redraw(); }

function msg_float(v) { tick(v); }

function tick(v) {
    // v = transport position in 16ths (from gen~), -1 when stopped
    var np = v < 0 ? -1 : Math.floor(v + 0.0005);
    // queued pattern switch: send the new pattern during the last 16th of the bar
    if (queued >= 0 && v >= 0 && (v % 16) >= 15.05) switchTo(queued);
    if (np != pos && follow && playing && np >= 0) {
        var oldPos = pos; pos = np;
        var pg = playPage();
        pos = oldPos;
        if (pg >= 0 && pg != page) page = pg;
    }
    if (np != pos) {
        // LINK safety net: NACHTBUS repeats its pattern at every bar start, so a NACHTBUS MIDI that missed
        // an update (LINK switched on, device added, Set loaded) is back in sync within one bar
        if (!MIDIMODE && np >= 0 && (np % 16) == 0) linkSend();
        if (np >= 0 && (np % 16) == 0) sendSongTime();     // once per bar: check the beat count against Live
        pos = np; mgraphics.redraw();
    }
}

function playstate(v) { playing = v ? 1 : 0; if (!playing) pos = -1; mgraphics.redraw(); }

// Live's song position (in beats) for the engine: when the engine's own song-position clock is not delivered,
// it uses this value to know which beat of the bar it is on (also when you press Play somewhere in the middle).
// Not an observer on current_song_time (that one fires many times a second and made Live slow): we only
// listen to Play / Stop, and read the song time once when Play starts and once per bar.
var playApi = null, timeApi = null;
function ready_in() {
    ready = 1;
    if (!playApi && typeof LiveAPI != "undefined") {
        timeApi = new LiveAPI("live_set");
        playApi = new LiveAPI(onPlayChange, "live_set");
        playApi.property = "is_playing";
    }
}

function onPlayChange(a) {
    if (a && a.length > 1 && a[0] == "is_playing" && Number(a[1]) > 0) sendSongTime();
}
onPlayChange.local = 1;

function sendSongTime() {
    if (!timeApi) return;
    var t = Number(timeApi.get("current_song_time"));
    if (!isNaN(t) && t >= 0) outlet(0, "p_sbeat", t);
}
sendSongTime.local = 1;

function mute(lane, v) {
    lane = clampi(lane, 0, 6);
    mutes[lane] = v ? 1 : 0;
    gp("p_m" + lane, mutes[lane]);
    regrey();
    mgraphics.redraw();
}

function hissdial(v) {
    // the Hiss knob on SOUND ENGINE moved: mirror it (no echo back)
    state.hlvl = clamp(v, -70, -30);
    markDirty();
    mgraphics.redraw();
}

// ------------------------------------------------------------------ pattern slots A-H
function slot(n) {
    n = clampi(n, 0, 7);
    if (linked) return;          // LINK: NACHTBUS chooses the slot
    if (!ready) return;          // the tab restoring its value at load: the stored blob decides
    if (n == cur) { if (queued >= 0) { queued = -1; mgraphics.redraw(); } return; }
    if (!used[n]) { slots[n] = cloneState(state); used[n] = 1; }   // a fresh slot starts as a copy
    if (playing && pos >= 0) { queued = n; mgraphics.redraw(); }
    else switchTo(n);
}

function switchTo(n) {
    cur = n;
    queued = -1;
    state = slots[cur];
    history = [];
    outlet(3, "set", cur);
    changed(1);
}

// COPY >: copy the shown bar to the next bar (all six lanes) and show that bar.
// A lane that ended exactly at this bar grows by one bar, so you can make a variation right away.
function copyBar() {
    if (page >= 3) return;
    pushUndo();
    var l, i, a = page * 16, b = a + 16;
    for (l = 0; l < 6; l++) {
        for (i = 0; i < 16; i++) { state.steps[l][b + i] = state.steps[l][a + i]; state.prob[l][b + i] = state.prob[l][a + i]; }
        if (l == SUB) for (i = 0; i < 16; i++) state.sdeg[b + i] = state.sdeg[a + i];
        if (l == CHORD) for (i = 0; i < 16; i++) state.cdeg[b + i] = state.cdeg[a + i];
        if (state.len[l] == b && !lenLocks[l]) state.len[l] = b + 16;
    }
    page++;
    follow = 0;
    changed(0);
}

function lock(lane) {
    lane = clampi(lane, 0, 6);
    locks[lane] = locks[lane] ? 0 : 1;
    markDirty();
    mgraphics.redraw();
}

// RND switch per lane: k 0 = V (velocity), 1 = T (tone), 2 = % (chance)
function rndopt(lane, k, v) {
    if (linked) return;
    lane = clampi(lane, 0, 5); k = clampi(k, 0, 2);
    if (!OPTHAS[lane][k]) return;
    rndOpt[lane][k] = (arguments.length > 2) ? (v ? 1 : 0) : (rndOpt[lane][k] ? 0 : 1);
    markDirty();
    showFlash("RND " + OPTNAMES[k] + (rndOpt[lane][k] ? " ON" : " OFF"));
    mgraphics.redraw();
}

function roll() {
    if (linked) return;
    if (!ready) return;
    pushUndo();
    var l;
    for (l = 0; l < 6; l++) if (!locks[l]) rollLane(l);
    if (!locks[HISS]) rollHiss();
    changed(1);
}

function die(lane) {
    if (linked) return;
    if (!ready) return;
    lane = clampi(lane, 0, 6);
    pushUndo();
    if (lane == HISS) rollHiss(); else rollLane(lane);
    changed(lane == HISS);
    if (lane == PITCH && !rndOpt[PITCH][1]) showFlash("T IS OFF");
}

function back() {
    if (linked) return;
    if (!ready || history.length == 0) return;
    state = history.pop();
    slots[cur] = state;
    changed(1);
}

function init() {
    if (linked) return;
    if (!ready) return;
    pushUndo();
    var oldLen = state.len.slice(0), l;
    state = initState();
    for (l = 0; l < 6; l++) if (lenLocks[l]) state.len[l] = oldLen[l];
    slots[cur] = state;
    changed(1);
    outlet(2, "initall");   // INIT also restores the default sound (engine sections)
}

// ------------------------------------------------------------------ randomiser (dub techno aware)
function rnd() { return Math.random(); }
function rint(a, b) { return a + Math.floor(Math.random() * (b - a + 1)); }
function pick(arr) { return arr[Math.floor(Math.random() * arr.length)]; }
function wpick(items, weights) {
    var t = 0, i, r;
    for (i = 0; i < weights.length; i++) t += weights[i];
    r = Math.random() * t;
    for (i = 0; i < items.length; i++) { r -= weights[i]; if (r <= 0) return items[i]; }
    return items[items.length - 1];
}

function rollLane(l) {
    var s = emptySteps(), i, n, cand, c;
    var keepLen = lenLocks[l] ? state.len[l] : 0;     // LEN locked: dice the steps, keep the length
    var useH = OPTHAS[l][0] && rndOpt[l][0], useT = OPTHAS[l][1] && rndOpt[l][1], useP = OPTHAS[l][2] && rndOpt[l][2];
    var oldS = state.steps[l].slice(0), oldP = state.prob[l].slice(0);
    if (l == PITCH && !useT) return;   // PITCH is only tones: T off = RND and ROLL leave it alone
    if (l == KICK) {
        var v = wpick(["four", "ghost", "half", "skip"], [55, 25, 10, 10]);
        s = onSteps([0, 4, 8, 12]);
        if (v == "ghost") s[pick([7, 11, 14, 15, 3])] = 1;
        if (v == "half") s = onSteps([0, 8, pick([11, 14, 10])]);
        if (v == "skip") s[pick([4, 12])] = 0;
        state.len[l] = 16; state.dir[l] = 0;
    } else if (l == SUB) {
        var sv = wpick(["all", "offkick", "pairs", "random"], [45, 25, 15, 15]);
        for (i = 0; i < 16; i++) {
            if (sv == "all") s[i] = 1;
            else if (sv == "offkick") s[i] = (i % 4 == 0) ? 0 : 1;
            else if (sv == "pairs") s[i] = (i % 4 == 1 || i % 4 == 2 || i % 4 == 3) && i % 8 != 7 ? 1 : 0;
            else s[i] = rnd() < 0.7 ? 1 : 0;
        }
        state.len[l] = wpick([16, 8, 12], [70, 20, 10]);
        state.dir[l] = 0;
        if (useT) {
            // tones: the RND MELODY switch (SUB page / NACHTBUS MIDI) decides if RND makes a bass melody
            // (+4, -3 ...) or keeps every step on the root. T off: the tones you set stay.
            var melOn = Math.round(dialval("pg2_submel", 1)) > 0;
            var mv = melOn ? wpick(["oct", "fifth", "walk", "free"], [20, 20, 20, 40]) : "root", sd = emptySteps();
            var fr = [];
            for (i = 0; i < 32; i++) fr.push(i % 16 == 0 ? 0 : wpick([0, 2, 4, -3, 7, -2, 3, 5], [34, 10, 16, 16, 8, 6, 5, 5]));
            for (i = 0; i < NSTEP; i++) {
                if (mv == "oct") sd[i] = (i % 4 == 2) ? 7 : 0;
                else if (mv == "fifth") sd[i] = (Math.floor(i / 16) % 2 == 1) ? -3 : 0;
                else if (mv == "walk") sd[i] = [0, 0, 2, -3][Math.floor(i / 4) % 4];
                else if (mv == "free") sd[i] = fr[i % 32];      // 2-bar melody: bar 1 asks, bar 2 answers
            }
            state.sdeg = sd;
            if (mv != "root") state.len[l] = (mv == "fifth" || mv == "free") ? 32 : 16;
        }
    } else if (l == CHORD) {
        // dub stabs: often a 2-bar call & answer, with double hits (one or two 16ths apart)
        var clen = keepLen || wpick([16, 32, 64, 12, 10, 7], [25, 40, 15, 8, 7, 5]);
        var A = chordBar(), B = chordBar(), B2 = chordBar(), cyc;
        for (i = 0; i < 16; i++) B2[i] = B[i];
        i = pick([3, 7, 11, 14, 15]); if (!B2[i]) B2[i] = lvl();          // the last bar of 4 gets one more hit
        if (clen > 32) cyc = A.concat(B, A, B2);
        else if (clen > 16) cyc = A.concat(B);
        else cyc = A;
        for (i = 0; i < NSTEP; i++) s[i] = cyc[i % cyc.length];
        if (useT) {
            // the answer bar sometimes moves to another tone (tone per chord step)
            var cd = emptySteps(), ans = (clen > 16 && rnd() < 0.35) ? pick([2, 3, -2, 4]) : 0;
            for (i = 0; i < NSTEP; i++) cd[i] = (Math.floor(i / 16) % 2 == 1) ? ans : 0;
            // inside a bar: now and then a later stab answers on another tone (the first stab of a bar stays)
            // decided per pattern cycle, so the figure repeats like the rhythm does
            var cl = cyc.length, first, own = [];
            for (i = 0; i < cl; i++) own.push(0);
            if (rnd() < 0.6) {
                for (i = 0; i < cl; i++) {
                    if (!(cyc[i] > 0)) continue;
                    first = 1;
                    for (n = i - (i % 16); n < i; n++) if (cyc[n] > 0) { first = 0; break; }
                    if (!first && rnd() < 0.3) own[i] = pick([2, -2, 3, 4, -3]);
                }
            }
            for (i = 0; i < NSTEP; i++) if (own[i % cl]) cd[i] = own[i % cl];
            state.cdeg = cd;
        }
        state.len[l] = clen;
        state.dir[l] = clen > 16 ? 0 : wpick([0, 1, 2], [85, 10, 5]);
    } else if (l == PITCH) {
        var plen = keepLen || wpick([1, 2, 3, 4, 8], [10, 35, 15, 30, 10]);
        var degs = [0, 0, -2, 2, 3, -3, 4, 5, -4, 1];
        s[0] = 0;
        for (i = 1; i < NSTEP; i++) s[i] = (i < plen) ? pick(degs) : 0;
        state.len[l] = plen;
        state.prate = wpick([0, 1], [75, 25]);
        state.dir[l] = wpick([0, 1, 2], [70, 15, 15]);
        state.steps[l] = s;
        return;
    } else if (l == OPEN) {
        var ov = wpick(["off", "offplus", "sparse", "push"], [55, 20, 15, 10]);
        s = onSteps([2, 6, 10, 14]);
        if (ov == "offplus") s[pick([7, 15, 11, 3])] = 1;
        if (ov == "sparse") s = onSteps([2, 10]);
        if (ov == "push") s = onSteps([2, 6, 10, 13, 14]);
        state.len[l] = 16; state.dir[l] = 0;
    } else if (l == CLOSED) {
        var cv = wpick(["all", "eighths", "dense"], [35, 20, 45]);
        for (i = 0; i < 16; i++) {
            if (cv == "all") s[i] = 1;
            else if (cv == "eighths") s[i] = (i % 2 == 0) ? 1 : 0;
            else s[i] = rnd() < (0.55 + rnd() * 0.35) ? 1 : 0;
        }
        state.len[l] = wpick([16, 15, 14, 12], [80, 7, 7, 6]);
        state.dir[l] = 0;
    }
    // V on: accents (strong on the beat, softer in between). CHORD already has its own levels.
    if (useH && l != CHORD) for (i = 0; i < 16; i++) if (s[i] > 0) s[i] = accent(l, i);
    // chance on: a few steps get less than 100 % (never the kick on the beat)
    var pr = full100();
    if (useP) {
        var plenP = (l == CHORD) ? NSTEP : 16;
        for (i = 0; i < plenP; i++) {
            if (!(s[i] > 0) || (l == KICK && i % 4 == 0)) continue;
            if (rnd() < 0.18) pr[i] = wpick([50, 60, 70, 75, 85], [15, 20, 25, 20, 20]);
        }
    }
    // one-bar lanes: repeat bar 1 in all 4 bars, so a longer LEN repeats the groove
    if (l != CHORD) { s = repeatBar(s.slice(0, 16)); if (useP) pr = repeatBar(pr.slice(0, 16)); }
    // V off: steps that were already on keep their velocity, new ones get full
    if (!useH) for (i = 0; i < NSTEP; i++) if (s[i] > 0) s[i] = oldS[i] > 0 ? oldS[i] : 1;
    // % off: keep the chances you set
    if (!useP) pr = oldP;
    if (keepLen) state.len[l] = keepLen;
    state.steps[l] = s;
    state.prob[l] = pr;
}

// velocity accents for RND (V on): 1 = full, lower = softer
function accent(l, i) {
    var q = Math.round(rnd() * 20) / 100;     // 0 .. 0.2
    if (l == KICK) return i % 4 == 0 ? 1 : 0.55 + q;
    if (l == SUB) return i % 4 == 0 ? 1 : 0.75 + q;
    if (l == OPEN) return 0.8 + q;
    if (l == CLOSED) return i % 4 == 2 ? 1 : (i % 2 == 0 ? 0.8 : 0.55 + Math.round(rnd() * 15) / 100);
    return 1;
}
accent.local = 1;

function lvl() { return Math.round((0.45 + rnd() * 0.55) * 100) / 100; }
lvl.local = 1;

// one bar of chord stabs: 1-3 hits on dub positions, each maybe doubled
function chordBar() {
    // Chord Density knob (0-100 %): low = 1 stab per bar, high = 4-5 stabs and more doubles
    var dens = clamp(dialval("pg0_chdens", 40), 0, 100) / 100;
    var b = [], i, c, j, n = clampi(Math.floor(0.6 + dens * 3.5 + rnd() * 0.9), 1, 5);
    var cand = [3, 7, 11, 14, 2, 6, 10, 15, 9, 13, 5];
    for (i = 0; i < 16; i++) b.push(0);
    for (c = 0; c < n; c++) {
        i = pick(cand);
        b[i] = lvl();
        if (rnd() < 0.2 + 0.5 * dens) { j = i + pick([1, 2]); if (j < 16 && !b[j]) b[j] = Math.round(b[i] * 90) / 100; }
    }
    return b;
}
chordBar.local = 1;

// motion cycle: STEADY -> BREATH 4 -> BREATH 2 -> PUMP -> CRACKLE
function nextMotion() {
    if (state.hmot == 1 && state.hbr == 4) { state.hbr = 2; return; }
    state.hmot = (state.hmot + 1) % 4;
    if (state.hmot == 1) state.hbr = 4;
}

function rollHiss() {
    state.hcol = rint(0, 2);
    state.hmot = rint(0, 3);
    state.hbr = rint(0, 1) ? 4 : 2;
    state.hlvl = clamp(-46 + rint(-4, 4), -70, -30);
}

// ------------------------------------------------------------------ helpers
function clamp(v, a, b) { v = Number(v); return v < a ? a : (v > b ? b : v); }
function clampi(v, a, b) { return Math.round(clamp(v, a, b)); }

function lanePos(n, len, dir) {
    var ln = Math.max(1, Math.round(len)), r, per, p;
    if (dir == 0) r = n % ln;
    else if (dir == 1) r = ln - 1 - (n % ln);
    else { per = Math.max(1, 2 * ln - 2); p = n % per; r = p < ln ? p : per - p; }
    return r;
}

// bars in use = bars of the longest lane (1-4)
function nPages() {
    var m = Math.max.apply(null, state.len.slice(0, 6));
    return clampi(Math.ceil(m / 16), 1, 4);
}
// bar the longest lane is playing now (-1 when stopped)
function playPage() {
    if (pos < 0) return -1;
    var l, best = 0;
    for (l = 1; l < 6; l++) if (state.len[l] > state.len[best]) best = l;
    return Math.min(3, Math.floor(lanePos(pos, state.len[best], state.dir[best]) / 16));
}

function headOf(l) {
    if (pos < 0 || l > 5) return -1;
    var n = (l == PITCH && state.prate == 0) ? Math.floor(pos / 16) : pos;
    return lanePos(n, state.len[l], state.dir[l]);
}

// which 16 steps a row shows. PITCH on RATE BAR: each cell is a whole bar, so the row does not follow
// the bar view 1-4 (that is for 16ths). It shows the cells that hold the bar playing now.
function rowPage(l) {
    if (l != PITCH || state.prate != 0) return page;
    var h = headOf(PITCH);
    if (h >= 0 && follow) return Math.floor(h / 16);
    return Math.min(page, Math.floor((state.len[PITCH] - 1) / 16));
}

function stepX(i) { return i * STEPW + Math.floor(i / 4) * 2; }

// ------------------------------------------------------------------ drawing
function paint() {
    var g = mgraphics, sz = g.size, l, i, x, y, c, on, dim, head, v, t;
    if (page >= nPages()) page = nPages() - 1;     // a lane got shorter: show the last bar that exists
    g.set_source_rgba(0.094, 0.094, 0.094, 1);
    g.rectangle(0, 0, sz[0], sz[1]);
    g.fill();
    g.select_font_face("Arial Bold");
    g.set_font_size(9);

    for (l = 0; l < 6; l++) {
        y = l * ROWH;
        c = LANECOL[l];
        dim = laneLive(l) ? 1 : 0.3;
        head = headOf(l);
        for (i = 0; i < 16; i++) {
            x = stepX(i);
            var idx = rowPage(l) * 16 + i;    // step in the 64-step lane
            var inLen = idx < state.len[l];
            // past LEN the lane starts again: show what it really plays there as a faded repeat
            // (not clickable; the steps you edit are the bright ones up to LEN)
            var src = inLen ? idx : lanePos(idx, state.len[l], state.dir[l]);
            v = state.steps[l][src];
            // cell background
            g.set_source_rgba(0.14, 0.14, 0.14, inLen ? 1 : 0.45);
            g.rectangle(x, y, CELLW, CELLH);
            g.fill();
            var ghost = inLen ? 1 : 0.3;
            if (!inLen && src == 0) {
                // the lane starts again here: small bar in the lane colour on the left edge
                g.set_source_rgba(c[0], c[1], c[2], 0.8);
                g.rectangle(x, y, 2, CELLH);
                g.fill();
            }
            var pr = (l == PITCH) ? 100 : state.prob[l][src];
            var pa = (0.55 + 0.45 * pr / 100) * ghost;   // lower chance = a little paler (the % is shown too)
            if (l == PITCH) {
                var mid = y + CELLH / 2;
                g.set_source_rgba(c[0], c[1], c[2], 0.25 * dim * ghost);
                g.rectangle(x, mid, CELLW, 1);
                g.fill();
                if (v != 0) {
                    var h = (v / 7) * (CELLH / 2 - 1);
                    g.set_source_rgba(c[0], c[1], c[2], dim * ghost);
                    if (h > 0) g.rectangle(x + 2, mid - h, CELLW - 4, h); else g.rectangle(x + 2, mid, CELLW - 4, -h);
                    g.fill();
                    g.set_source_rgba(1, 1, 1, 0.85 * dim * ghost);
                    t = (v > 0 ? "+" : "") + v;
                    g.move_to(x + 3, y + CELLH - 3);
                    g.show_text(t);
                }
            } else if (v > 0) {
                // every lane the same: the coloured bar fills the cell up to the step's velocity
                // an ON step is always visible: the whole cell lightly tinted in the lane colour,
                // the solid bar = velocity (at least 3 px, so a soft step never disappears)
                g.set_source_rgba(c[0], c[1], c[2], 0.22 * dim * ghost);
                g.rectangle(x, y, CELLW, CELLH);
                g.fill();
                var bh = Math.max(3, CELLH * v);
                g.set_source_rgba(c[0], c[1], c[2], dim * pa);
                g.rectangle(x, y + CELLH - bh, CELLW, bh);
                g.fill();
                var tn = (l == SUB) ? state.sdeg[src] : (l == CHORD ? state.cdeg[src] : 0);
                if (tn != 0) {
                    // the tone of this step (SUB / CHORD): a line (higher = higher tone) and the number
                    var ly = y + CELLH / 2 - tn * (CELLH / 2 - 2) / 7, ty = y + 10;   // the number always top left
                    var kl = inkAt(c, y, v, ly + 3), kt = inkAt(c, y, v, ty);
                    // the line sits in the right half, so it never runs through the number
                    g.set_source_rgba(kl, kl, kl, 0.9 * dim * ghost);
                    g.rectangle(x + CELLW / 2 + 1, ly - 1, CELLW / 2 - 3, 2);
                    g.fill();
                    g.set_source_rgba(kt, kt, kt, 0.95 * ghost);
                    t = (tn > 0 ? "+" : "") + tn;
                    g.move_to(x + 3, ty);
                    g.show_text(t);
                }
                if (l == CHORD && !mutes[PITCH]) {
                    // what really sounds: the step's own tone + the PITCH lane at this moment.
                    // Shown in the PITCH colour, bottom right, only when PITCH changes it.
                    var pn2 = state.prate == 0 ? Math.floor(idx / 16) : idx;
                    var pd = Math.round(state.steps[PITCH][lanePos(pn2, state.len[PITCH], state.dir[PITCH])]);
                    if (pd != 0) {
                        g.set_font_size(8);
                        var tot = tn + pd, tt = (tot > 0 ? "+" : "") + tot, ttw = g.text_measure(tt)[0];
                        var pc = LANECOL[PITCH];
                        g.set_source_rgba(0.094, 0.094, 0.094, 0.9 * ghost);
                        g.rectangle(x + CELLW - ttw - 4, y + CELLH - 9, ttw + 4, 9);
                        g.fill();
                        g.set_source_rgba(pc[0], pc[1], pc[2], ghost);
                        g.move_to(x + CELLW - ttw - 2, y + CELLH - 1.5);
                        g.show_text(tt);
                        g.set_font_size(9);
                    }
                }
                if (drag && drag.kind == "vel" && drag.l == l && drag.i == src && inLen) {
                    // while you drag: the velocity as a MIDI value (1-127)
                    t = "" + Math.max(1, Math.round(v * 127));
                    var tw = g.text_measure(t)[0];
                    g.set_source_rgba(0.094, 0.094, 0.094, 0.9);
                    g.rectangle(x + (CELLW - tw) / 2 - 2, y + 5, tw + 4, 11);
                    g.fill();
                    g.set_source_rgba(1, 1, 1, 1);
                    g.move_to(x + (CELLW - tw) / 2, y + 14);
                    g.show_text(t);
                }
            }
            if (inLen && v > 0 && l != PITCH && pr < 100) {
                // chance (%): small, bottom left (tone = top left, what sounds = bottom right)
                g.set_font_size(7);
                var kp = inkAt(c, y, v, y + CELLH - 2);
                g.set_source_rgba(kp, kp, kp, 0.95);
                t = pr + "%";
                g.move_to(x + 2, y + CELLH - 2);
                g.show_text(t);
                g.set_font_size(9);
            }
            if (inLen && idx == head) {
                g.set_source_rgba(1, 1, 1, 0.9);
                g.set_line_width(1.5);
                g.rectangle(x + 0.75, y + 0.75, CELLW - 1.5, CELLH - 1.5);
                g.stroke();
            }
        }
        lockCell(g, y, locks[l]);
        if (lenLocks[l]) lenLockCell(g, y, state.len[l]);
        else sideCell(g, LENX, y, LENW, "LEN " + state.len[l], 1);
        sideCell(g, DIRX, y, DIRW, DIRNAMES[state.dir[l]], 1);
        for (k = 0; k < 3; k++) optCell(g, l, k, y);
        if (l == PITCH) sideCell(g, RATEX, y, RATEW, "RATE " + (state.prate == 0 ? "BAR" : "1/16"), 1);
    }
    // bar pages 1-4 (rows 2-3), FOLLOW (row 5), COPY > (row 6)
    // only as many bar buttons as the longest lane has bars; the dot = bar the longest lane is playing
    var np_ = nPages(), hp = playPage(), k;
    for (k = 0; k < 4; k++) {
        var px = RATEX + (k % 2) * 28, py = (1 + Math.floor(k / 2)) * ROWH;
        g.set_source_rgba(k == page ? 0.953 : 0.212, k == page ? 0.694 : 0.212, k == page ? 0.4 : 0.212, k < np_ ? 1 : 0.35);
        g.rectangle(px, py, 26, CELLH);
        g.fill();
        if (k >= np_) continue;
        g.set_source_rgba(k == page ? 0.094 : 0.8, k == page ? 0.094 : 0.8, k == page ? 0.094 : 0.8, 1);
        g.move_to(px + 10, py + 13);
        g.show_text("" + (k + 1));
        if (k == hp && playing) { g.set_source_rgba(1, 1, 1, 0.9); g.rectangle(px + 20, py + 3, 3, 3); g.fill(); }
    }
    sideCell(g, RATEX, 4 * ROWH, RATEW, follow ? "FOLLOW" : "follow", follow);
    sideCell(g, RATEX, 5 * ROWH, RATEW, page < 3 ? "COPY >" : "COPY", page < 3);
    // pattern status (top right): current slot, queued slot, export message
    t = flash != "" ? flash : (queued >= 0 ? SLOTNAMES[cur] + " > " + SLOTNAMES[queued] : "PAT " + SLOTNAMES[cur]);
    g.set_source_rgba(queued >= 0 ? 0.725 : 0.953, queued >= 0 ? 0.863 : 0.694, queued >= 0 ? 0.914 : 0.4, 1);
    g.rectangle(RATEX, 0, RATEW, CELLH);
    g.fill();
    g.set_source_rgba(0.055, 0.055, 0.055, 1);
    g.move_to(RATEX + (RATEW - g.text_measure(t)[0]) / 2, 13);
    g.show_text(t);

    if (MIDIMODE) {
        if (linked) {
            // grey wash over the side columns you cannot edit (lock/LEN/DIR, COPY); the steps keep their
            // brightness so you still see which lanes this device sends (dark = muted here or not in OUT)
            g.set_source_rgba(0.094, 0.094, 0.094, 0.55);
            g.rectangle(LOCKX, 0, RATEX - 2 - LOCKX, 6 * ROWH);
            g.fill();
            g.rectangle(RATEX, 5 * ROWH, RATEW, CELLH);
            g.fill();
            g.set_source_rgba(0.88, 0.88, 0.88, 1);
            g.move_to(4, HISS * ROWH + 13);
            g.show_text("LINK ON: the pattern comes from NACHTBUS.  Dark lanes are not sent by this device (muted or OUT).");
            return;
        }
        g.set_source_rgba(0.75, 0.75, 0.75, 0.9);
        g.move_to(4, HISS * ROWH + 13);
        g.show_text("MIDI OUT   KICK ch1   SUB ch2   CHORD ch3   OPEN HAT ch4   CLS HAT ch5");
        return;
    }
    // hiss row
    y = HISS * ROWH;
    var full = stepX(15) + CELLW;
    g.set_source_rgba(0.14, 0.14, 0.14, 1);
    g.rectangle(0, y, full, CELLH);
    g.fill();
    var frac = (state.hlvl + 70) / 40;
    if (state.hlvl > -69.5) {
        g.set_source_rgba(0.6, 0.6, 0.6, mutes[HISS] ? 0.3 : 0.85);
        g.rectangle(0, y, full * frac, CELLH);
        g.fill();
    }
    g.set_source_rgba(1, 1, 1, 0.9);
    g.move_to(6, y + 13);
    g.show_text(state.hlvl <= -69.5 ? "HISS  OFF" : "HISS  " + Math.round(state.hlvl) + " dB");
    lockCell(g, y, locks[HISS]);
    sideCell(g, OPTX, y, LENX + LENW - OPTX, COLNAMES[state.hcol], 1);
    sideCell(g, DIRX, y, RATEX + RATEW - DIRX, MOTNAMES[state.hmot] + (state.hmot == 1 ? " " + state.hbr + " BARS" : ""), 1);
}

// small padlock: lit = this lane is kept when you press ROLL
function lockCell(g, y, on) {
    var x = LOCKX, cx = x + LOCKW / 2;
    g.set_source_rgba(on ? 0.953 : 0.212, on ? 0.694 : 0.212, on ? 0.4 : 0.212, 1);
    g.rectangle(x, y, LOCKW, CELLH);
    g.fill();
    g.set_source_rgba(on ? 0.094 : 0.557, on ? 0.094 : 0.557, on ? 0.094 : 0.557, 1);
    g.rectangle(cx - 5, y + 8, 10, 7);
    g.fill();
    g.set_line_width(1.5);
    g.arc(cx, y + 8, 3.2, Math.PI, on ? 2 * Math.PI : 1.75 * Math.PI);
    g.stroke();
}

// LEN cell with its length locked (shift-click): yellow, like the lane lock
function lenLockCell(g, y, n) {
    var t = "LEN " + n, m;
    g.set_source_rgba(0.88, 0.88, 0.88, 1);
    g.rectangle(LENX, y, LENW, CELLH);
    g.fill();
    g.set_source_rgba(0.06, 0.06, 0.06, 1);
    m = g.text_measure(t);
    g.move_to(LENX + (LENW - m[0]) / 2, y + 13);
    g.show_text(t);
}

// RND switches V / T / % next to the lock: lit = RND and ROLL may change this; dark = they keep what you set.
// A lane without that setting gets an empty dark slot.
function optCell(g, l, k, y) {
    var x = OPTX + k * (OPTW + 1), on = rndOpt[l][k], t = OPTNAMES[k], m;
    if (!OPTHAS[l][k]) {
        g.set_source_rgba(0.125, 0.125, 0.125, 1);
        g.rectangle(x, y, OPTW, CELLH);
        g.fill();
        return;
    }
    g.set_source_rgba(on ? 0.953 : 0.212, on ? 0.694 : 0.212, on ? 0.4 : 0.212, 1);
    g.rectangle(x, y, OPTW, CELLH);
    g.fill();
    g.set_source_rgba(on ? 0.094 : 0.557, on ? 0.094 : 0.557, on ? 0.094 : 0.557, 1);
    g.set_font_size(8);
    m = g.text_measure(t);
    g.move_to(x + (OPTW - m[0]) / 2, y + 13);
    g.show_text(t);
    g.set_font_size(9);
}
optCell.local = 1;

function sideCell(g, x, y, w, txt, active) {
    g.set_source_rgba(0.197, 0.197, 0.197, 1);
    g.rectangle(x, y, w, CELLH);
    g.fill();
    g.set_source_rgba(0.88, 0.88, 0.88, active ? 1 : 0.4);
    var m = g.text_measure(txt);
    g.move_to(x + (w - m[0]) / 2, y + 13);
    g.show_text(txt);
}

// ------------------------------------------------------------------ mouse
function hit(x, y) {
    var row = Math.floor(y / ROWH), i;
    if (row < 0 || row > 6 || (y - row * ROWH) > CELLH) return null;
    if (MIDIMODE && row == HISS) return null;
    if (x >= LOCKX && x < LOCKX + LOCKW) return { row: row, zone: "lock" };
    if (row == HISS && x >= OPTX && x < LENX + LENW) return { row: row, zone: "len" };
    if (row == HISS && x >= DIRX && x < RATEX + RATEW) return { row: row, zone: "dir" };
    if (row != HISS && x >= OPTX && x < OPTX + 3 * (OPTW + 1)) return { row: row, zone: "opt", col: Math.min(2, Math.floor((x - OPTX) / (OPTW + 1))) };
    if (x >= LENX && x < LENX + LENW) return { row: row, zone: "len" };
    if (x >= DIRX && x < DIRX + DIRW) return { row: row, zone: "dir" };
    if (x >= RATEX && x < RATEX + RATEW) {
        if (row == HISS) return { row: row, zone: "dir" };
        if (row == 1 || row == 2) return { row: row, zone: "page", col: (row - 1) * 2 + (x - RATEX < 27 ? 0 : 1) };
        if (row == 4) return { row: row, zone: "follow" };
        if (row == 5) return { row: row, zone: "copy" };
        return { row: row, zone: row == PITCH ? "rate" : "none" };
    }
    if (row == HISS && x >= 0 && x < stepX(15) + CELLW) return { row: row, zone: "hissbar" };
    for (i = 0; i < 16; i++) if (x >= stepX(i) && x < stepX(i) + CELLW) return { row: row, zone: "step", col: rowPage(row) * 16 + i };
    return null;
}

function hissFromX(x) {
    var full = stepX(15) + CELLW;
    return Math.round(clamp(-70 + 40 * x / full, -70, -30));
}

function onclick(x, y, but, cmd, shift, capslock, option, ctrl) {
    var h = hit(x, y), l, i, v;
    drag = null;
    if (!h) return;
    l = h.row;
    if (linked && h.zone != "page" && h.zone != "follow") return;   // LINK: only bar view buttons work
    if (h.zone == "lock") { lock(l); return; }
    if (h.zone == "opt") { rndopt(l, h.col); return; }
    if (h.zone == "page") { if (h.col < nPages()) { page = h.col; follow = 0; mgraphics.redraw(); } return; }
    if (h.zone == "follow") { follow = follow ? 0 : 1; mgraphics.redraw(); return; }
    if (h.zone == "copy") { copyBar(); return; }
    if (h.zone == "none") return;
    if (h.zone == "step") {
        i = h.col;
        if (l != HISS && i >= state.len[l]) { showFlash("REPEAT"); return; }   // past LEN: faded repeat, edit the bright steps
        v = state.steps[l][i];
        if (shift && l != PITCH && l != HISS) {
            // shift + drag up/down: chance that this step plays (5 % steps)
            if (!(v > 0)) { state.steps[l][i] = 1; changed(0); }
            drag = { kind: "prob", l: l, i: i, y0: y, v0: state.prob[l][i] };
            return;
        }
        if (l == PITCH) {
            // PITCH has no velocity: drag up/down = the tone (with or without Option)
            drag = { kind: "pitch", l: l, i: i, y0: y, v0: v };
        } else if (option && (l == SUB || l == CHORD)) {
            // Option + drag up/down = the tone of this step; Option + click without moving = back to 0
            if (!(v > 0)) { state.steps[l][i] = velFromY(l, y); changed(0); }
            drag = { kind: "tone", l: l, i: i, y0: y, v0: toneOf(l, i), moved: 0 };
        } else if (v > 0) {
            // on: drag = velocity (where the mouse is in the cell), click without moving = off
            drag = { kind: "vel", l: l, i: i, y0: y, moved: 0, wasOn: 1 };
        } else {
            // off: on, with the velocity of the spot you click (top = 127, bottom = soft)
            state.steps[l][i] = velFromY(l, y);
            drag = { kind: "vel", l: l, i: i, y0: y, moved: 0, wasOn: 0 };
            changed(0);
        }
    } else if (h.zone == "len") {
        if (l == HISS) { state.hcol = (state.hcol + 1) % 3; changed(0); }
        else if (shift) { lenLocks[l] = lenLocks[l] ? 0 : 1; markDirty(); showFlash(lenLocks[l] ? "LEN LOCK" : "LEN FREE"); }
        else drag = { kind: "len", l: l, y0: y, v0: state.len[l] };
    } else if (h.zone == "dir") {
        if (l == HISS) { nextMotion(); changed(0); }
        else { state.dir[l] = (state.dir[l] + 1) % 3; changed(0); }
    } else if (h.zone == "rate") {
        if (l == PITCH) { state.prate = 1 - state.prate; changed(0); }
    } else if (h.zone == "hissbar") {
        state.hlvl = hissFromX(x);
        drag = { kind: "hiss" };
        changed(1);
    }
}
onclick.local = 1;

function ondrag(x, y, but, cmd, shift, capslock, option, ctrl) {
    if (!drag) return;
    var d = drag, nv;
    if (but == 0) {
        // mouse up
        if (d.kind == "vel" && d.wasOn && !d.moved) { state.steps[d.l][d.i] = 0; changed(0); }
        if (d.kind == "tone" && !d.moved && toneOf(d.l, d.i) != 0) { setTone(d.l, d.i, 0); changed(0); }
        drag = null;
        mgraphics.redraw();
        if (storePending) storeNow();
        return;
    }
    if (d.kind == "vel") {
        if (Math.abs(d.y0 - y) > 2) d.moved = 1;
        if (!d.moved) return;
        nv = velFromY(d.l, y);
        if (nv != state.steps[d.l][d.i]) { state.steps[d.l][d.i] = nv; changed(0); }
    } else if (d.kind == "tone") {
        if (Math.abs(d.y0 - y) > 2) d.moved = 1;
        nv = clampi(d.v0 + (d.y0 - y) / 6, -7, 7);
        if (nv != toneOf(d.l, d.i)) { setTone(d.l, d.i, nv); changed(0); }
    } else if (d.kind == "pitch") {
        nv = clampi(d.v0 + (d.y0 - y) / 6, -7, 7);
        if (nv != state.steps[d.l][d.i]) { state.steps[d.l][d.i] = nv; changed(0); }
    } else if (d.kind == "prob") {
        nv = clampi(Math.round((d.v0 + (d.y0 - y) * 1.5) / 5) * 5, 0, 100);
        if (nv != state.prob[d.l][d.i]) { state.prob[d.l][d.i] = nv; changed(0); }
    } else if (d.kind == "len") {
        nv = clampi(d.v0 + (d.y0 - y) / 2.5, 1, NSTEP);
        if (nv != state.len[d.l]) { state.len[d.l] = nv; changed(0); }
    } else if (d.kind == "hiss") {
        nv = hissFromX(x);
        if (nv != state.hlvl) { state.hlvl = nv; changed(1); }
    }
}
ondrag.local = 1;

function ondblclick(x, y, but, cmd, shift, capslock, option, ctrl) {
    var h = hit(x, y);
    drag = null;
    if (!h || linked) return;
    if (h.zone == "step" && h.row == PITCH) { state.steps[PITCH][h.col] = 0; changed(0); }
    if (h.zone == "step" && h.row != HISS && shift) { state.prob[h.row][h.col] = 100; changed(0); }
    else if (h.zone == "len" && h.row != HISS) { state.len[h.row] = 16; changed(0); }
    else if (h.zone == "hissbar") { state.hlvl = -46; changed(1); }
}
ondblclick.local = 1;

function onresize(w, h) { mgraphics.redraw(); }
onresize.local = 1;

// ------------------------------------------------------------------ export: 4 bars into a MIDI clip
// Writes the current pattern as notes into the first empty clip slot of this track.
// Steps with a chance below 100 % keep that chance as Live note probability.
function dialval(name, dflt) {
    // knobs live on different pages (pg<N>_name): look the name up on every page
    if (!this.patcher) return dflt;
    var base = name.replace(/^pg\d_/, ""), o = this.patcher.getnamed(name), i;
    for (i = 0; !o && i < 10; i++) o = this.patcher.getnamed("pg" + i + "_" + base);
    if (!o) return dflt;
    var v = o.getvalueof();
    return (v === undefined || v === null) ? dflt : Number(v);
}

function scaleSemi(d, sc) {
    var oc = Math.floor(d / 7), di = d - 7 * oc;
    var s1 = sc > 1.5 ? 1 : 2, s5 = (sc > 0.5 && sc < 1.5) ? 9 : 8;
    var tab = [0, s1, 3, 5, 7, s5, 10];
    return tab[di] + 12 * oc;
}

// text on a coloured cell: white on dark colours (blue, red), black on light ones (light blue, green, grey),
// like the clip names in Live
// velocity from where the mouse is in the cell of lane l: top = 1 (127), bottom = 0.05; steps of 0.05
function velFromY(l, y) { return Math.round(clamp(1 - (y - l * ROWH) / CELLH, 0.05, 1) * 20) / 20; }
function toneOf(l, i) { return l == SUB ? state.sdeg[i] : state.cdeg[i]; }
function setTone(l, i, v) { if (l == SUB) state.sdeg[i] = v; else state.cdeg[i] = v; }
// ink for text at height ty in a cell (top y) whose coloured bar fills the bottom part v:
// over the colour like Live's clip names (inkOn), over the dark cell white
function inkAt(c, y, v, ty) { return ty - 3 >= y + CELLH * (1 - v) ? inkOn(c) : 1; }
function inkOn(c) { return (0.2126 * c[0] + 0.7152 * c[1] + 0.0722 * c[2]) < 0.5 ? 1 : 0.055; }

function buildNotes() {
    var P = MIDIMODE ? "pg0_" : "pg1_";
    var key = Math.round(dialval(P + "root", 2)) - 2;
    if (key > 5) key -= 12;
    var scl = Math.round(dialval(P + "scale", 0));
    var swing = dialval(P + "swing", 58);
    var choct = Math.round(dialval(MIDIMODE ? "pg0_choct" : "pg3_c_oct", 0));
    var nk = MIDIMODE ? Math.round(dialval("pg0_kicknote", 36)) : 36;
    var ns = Math.round(dialval(MIDIMODE ? "pg0_subnote" : "pg2_sub_note", 38));
    var no = MIDIMODE ? Math.round(dialval("pg0_opennote", 46)) : 46;
    var nc = MIDIMODE ? Math.round(dialval("pg0_closednote", 42)) : 42;
    var vel = MIDIMODE ? Math.round(dialval("pg0_vel", 100)) : 100;
    var gate = MIDIMODE ? dialval("pg0_gate", 50) / 100 : 0.9;
    var Q = 0.25, swoff = Q * (swing / 100 - 0.5) * 2;
    var cbase = 50 + key + 12 * choct;
    var vo = Math.round(dialval(MIDIMODE ? "pg0_voicing" : "pg3_voicing", 0)), vinv = vo < 6 ? vo % 3 : 0;
    // which chord notes sound (root, 3rd, 5th, 7th, 9th) for each Voicing choice
    var VON = [[1,1,1,1,0],[1,1,1,1,0],[1,1,1,1,0],[1,1,1,0,0],[1,1,1,0,0],[1,1,1,0,0],[1,0,1,0,0],[1,0,0,0,0],[1,1,1,1,1]][clampi(vo, 0, 8)];
    var notes = [], n, l, p, b;
    // Humanize as Live's Velocity Range: each time the clip plays, the note gets a random velocity
    // between its velocity and (velocity + deviation), just like NACHTBUS plays it live
    // (chords up to 25 % softer, hats up to 45 % softer at Humanize 100 %)
    var humf = clamp(dialval("pg0_humanize", 0), 0, 100) / 100;
    function add(pitch, step, dur, v, prob, soft) {
        v = clampi(v, 1, 127);
        var nt = { pitch: clampi(pitch, 0, 127), start_time: step, duration: dur, velocity: v,
                   probability: prob > 0 ? prob / 100 : 1, mute: prob > 0 ? 0 : 1 };   // 0 % = note switched off in the clip
        var dev = -Math.round(v * humf * (soft || 0));
        if (dev < 0) nt.velocity_deviation = Math.max(dev, 1 - v);
        notes.push(nt);
    }
    var subTie = MIDIMODE && Math.round(dialval("pg0_subtie", 1)) > 0;
    for (n = 0; n < EXPORTSTEPS; n++) {
        var t = n * Q;
        // kick / sub / open / closed
        var svel = MIDIMODE ? Math.round(dialval("pg0_subvel", 100)) : 100;
        var drum = [[KICK, nk, vel], [SUB, ns, svel], [OPEN, no, vel], [CLOSED, nc, vel]];
        for (b = 0; b < drum.length; b++) {
            l = drum[b][0];
            if (mutes[l] || !laneOut(l)) continue;
            p = lanePos(n, state.len[l], state.dir[l]);
            if (state.steps[l][p] > 0) {
                var st = t + ((l == CLOSED && (n % 2) == 1) ? swoff : 0);
                var pitch = drum[b][1];
                if (l == SUB) pitch += scaleSemi(state.sdeg[p], scl);     // the tone of this sub step
                if (l == SUB && subTie) {
                    if (!(state.prob[l][p] > 0)) continue;
                    // SUB TIE: steps that follow each other with the same tone are one long note
                    var pp = n > 0 ? lanePos(n - 1, state.len[l], state.dir[l]) : -1;
                    if (n > 0 && state.steps[l][pp] > 0 && state.sdeg[pp] == state.sdeg[p]) continue;
                    var run = 1, q2;
                    while (n + run < EXPORTSTEPS) {
                        q2 = lanePos(n + run, state.len[l], state.dir[l]);
                        if (!(state.steps[l][q2] > 0) || state.sdeg[q2] != state.sdeg[p]) break;
                        run++;
                    }
                    add(pitch, st, Q * run, Math.round(drum[b][2] * state.steps[l][p]), 100);
                    continue;
                }
                add(pitch, st, Q * gate, Math.round(drum[b][2] * state.steps[l][p]), state.prob[l][p],    // x step velocity
                    (l == OPEN || l == CLOSED) ? 0.45 : 0);
            }
        }
        // chord: 4 notes from key + scale + pitch lane
        if (!mutes[CHORD] && laneOut(CHORD)) {
            p = lanePos(n, state.len[CHORD], state.dir[CHORD]);
            var lv = state.steps[CHORD][p];
            if (lv > 0) {
                // note length: the Length menu (MIDI) or 1/8 (NACHTBUS); never past the next stab
                var cdur = 2;
                if (MIDIMODE) { var cm = clampi(Math.round(dialval("pg0_chlen", 1)), 0, 5); cdur = cm == 5 ? 32 : [1, 2, 4, 8, 16][cm] * gate; }
                var nx = 1, q3;
                while (nx < 32) {
                    q3 = lanePos(n + nx, state.len[CHORD], state.dir[CHORD]);
                    if (state.steps[CHORD][q3] > 0 && state.prob[CHORD][q3] > 0) break;
                    nx++;
                }
                cdur = Math.min(cdur, nx, EXPORTSTEPS - n);
                var pn = state.prate == 0 ? Math.floor(n / 16) : n;
                var deg = mutes[PITCH] ? 0 : Math.round(state.steps[PITCH][lanePos(pn, state.len[PITCH], state.dir[PITCH])]);
                deg += state.cdeg[p];       // tone of this chord step
                var lim = [14, 17, 19, 22, 26], k;
                for (k = 0; k < 5; k++) {
                    if (!VON[k]) continue;
                    var nn = cbase + scaleSemi(deg + 2 * k, scl);
                    if (nn > cbase + lim[k]) nn -= 12;
                    if (k == 0 && vinv == 1) nn += 12;      // 1st inversion: root an octave up
                    if (k == 2 && vinv == 2) nn -= 12;      // 2nd inversion: 5th an octave down (dub voicing)
                    add(nn, t, Q * cdur, lv * 127, state.prob[CHORD][p], 0.25);
                }
            }
        }
    }
    return notes;
}

function exportclip() {
    var notes = buildNotes(), i;
    try {
        var dev = new LiveAPI("this_device");
        var m = String(dev.unquotedpath || dev.path).replace(/"/g, "").match(/^live_set tracks \d+/);
        if (!m) { exportDone("NO CLIPS HERE"); post("NACHTBUS: export works on a normal track (not a return/master)\n"); return; }
        var tpath = m[0];
        var track = new LiveAPI(tpath);
        var cnt = track.getcount("clip_slots"), slotI = -1, cs;
        for (i = 0; i < cnt; i++) {
            cs = new LiveAPI(tpath + " clip_slots " + i);
            if (Number(cs.get("has_clip")) == 0) { slotI = i; break; }
        }
        if (slotI < 0) { exportDone("NO EMPTY SLOT"); post("NACHTBUS: no empty clip slot on this track\n"); return; }
        cs.call("create_clip", EXPORTSTEPS / 4);
        var clip = new LiveAPI(tpath + " clip_slots " + slotI + " clip");
        clip.set("name", "NACHTBUS " + SLOTNAMES[cur]);
        var ok = 0;
        try { clip.call("add_new_notes", { notes: notes }); ok = 1; } catch (e1) { ok = 0; }
        if (!ok) {
            // older Live: classic note API (no per-note chance or velocity range)
            var keep = [];
            for (i = 0; i < notes.length; i++) if (notes[i].probability >= 0.5) keep.push(notes[i]);
            clip.call("set_notes");
            clip.call("notes", keep.length);
            for (i = 0; i < keep.length; i++) {
                var nt = keep[i];
                clip.call("note", nt.pitch, nt.start_time.toFixed(4), nt.duration.toFixed(4), nt.velocity, nt.mute);
            }
            clip.call("done");
        }
        exportDone("OK > CLIP " + (slotI + 1));
    } catch (e) {
        exportDone("FAILED");
        post("NACHTBUS export failed: " + e + "\n");
    }
}

// > MIDI CLIP shows the result on the button itself for 2 seconds (the grid shows it too)
var EXPORTLABEL = "> MIDI CLIP";
function exportDone(t) {
    var b = this.patcher ? this.patcher.getnamed("pg0_export") : null;
    if (b) b.message("text", t);
    showFlash(t, b);
}
exportDone.local = 1;
function showFlash(t, btn) {
    flash = t;
    mgraphics.redraw();
    if (flashTask) flashTask.cancel();
    flashTask = new Task(function () { flash = ""; if (btn) btn.message("text", EXPORTLABEL); mgraphics.redraw(); }, this);
    flashTask.schedule(2000);
}
showFlash.local = 1;
buildNotes.local = 1;
dialval.local = 1;
scaleSemi.local = 1;
