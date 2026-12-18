// OVERSTAP core: turns button presses into messages for the sound engine (gen~), keeps the RIDE and DROP
// buttons lit while they are busy, turns TENSION down after a drop, listens to NACHTBUS (LINK) and
// feeds the display.
autowatch = 0;
inlets = 2;    // 0: messages from the device   1: NACHTBUS messages (r nachtbus_link)
outlets = 6;   // 0: to gen~   1: display   2: RIDE button   3: DROP button   4: TENSION dial   5: request to NACHTBUS
setinletassist(0, "messages");
setinletassist(1, "from NACHTBUS (r nachtbus_link)");
setoutletassist(0, "to gen~");
setoutletassist(1, "to the display");
setoutletassist(2, "set RIDE button");
setoutletassist(3, "set DROP button");
setoutletassist(4, "TENSION dial (0 after a drop)");
setoutletassist(5, "to s nachtbus_linkreq");

var ready = 0;
var cnt = { ride: 0, drop: 0, dropnow: 0 };
// what the sound engine reports: tension, bars left in the ride, state bits, drop count, tail, song position, ride length
// state bits: 1 = riding, 2 = Hold, 4 = drop waits for the next bar, 8 = transport stopped
var S = [0, 0, 8, 0, 0, 0, 4];
var opt = { tens: 0, fil: 70, noi: 40, ech: 50, spa: 40, chp: 0, wid: 30, ftype: 0, etime: 2, len: 2, tails: 1 };
var link = 0, bus = 0, nbSlot = -1, nbTime = 0;
var lastDrops = -1, prevT = 0, flashUntil = 0, dropLitUntil = 0, rideLit = -1, dropLit = -1;

function now() { return new Date().getTime(); }

var playApi = null, timeApi = null;

function ready_in() {
    ready = 1;
    // Live tells us when it plays and where the song is (the engine uses this when its own clock can't tell)
    playApi = new LiveAPI(onLive, "live_set");
    playApi.property = "is_playing";
    timeApi = new LiveAPI(onLive, "live_set");
    timeApi.property = "current_song_time";
    rideLit = 0; dropLit = 0;
    outlet(2, "set", 0);
    outlet(3, "set", 0);
    if (link) outlet(5, bus);
}

function onLive(a) {
    if (!a || a.length < 2) return;
    if (a[0] == "is_playing") outlet(0, "p_live", a[1] > 0 ? 1 : 0);
    else if (a[0] == "current_song_time") outlet(0, "p_sbeat", a[1]);
}
onLive.local = 1;

function bump(k) {
    cnt[k] += 1;
    outlet(0, "p_" + k, cnt[k]);
}
bump.local = 1;

// RIDE: builds TENSION up to 100% until the end of the chosen length, then drops on the bar
function ride(v) {
    if (!ready) return;
    if (v < 0.5) { outlet(2, "set", (S[2] & 1) ? 1 : 0); return; }   // a click on the lit button: it stays lit
    bump("ride");
    rideLit = 1;
}

// DROP: drop at the next bar line; pressed again while it waits: drop right now
function drop(v) {
    if (!ready || v < 0.5) return;
    if (S[2] & 4) bump("dropnow"); else bump("drop");
    dropLitUntil = now() + 250;
    dropLit = 1;
}

function anything() {
    var a = arrayfromargs(messagename, arguments);
    if (a[0] == "opt" && a.length >= 3) { opt[a[1]] = a[2]; return; }
}

// values from the sound engine (snapshot~): "sv <index> <value>"; index 0 comes last and updates everything
function sv(i, v) {
    S[i] = v;
    if (i == 0) update();
}

function update() {
    var t = now();
    var drops = Math.round(S[3]);
    if (lastDrops >= 0 && drops != lastDrops) {
        if (prevT > 0.02) flashUntil = t + 700;
        if (opt.tens > 2) outlet(4, 0.);      // the knob goes back to 0, so it is ready for the next build-up
    }
    lastDrops = drops;
    prevT = S[0];
    var st = Math.round(S[2]);
    var r = (st & 1) ? 1 : 0;
    if (r != rideLit) { outlet(2, "set", r); rideLit = r; }
    var d = ((st & 4) || t < dropLitUntil) ? 1 : 0;
    if (d != dropLit) { outlet(3, "set", d); dropLit = d; }
    outlet(1, "show", S[0], S[1], st, S[4], S[5], S[6], t < flashUntil ? 1 : 0,
           opt.fil, opt.noi, opt.ech, opt.spa, opt.chp, opt.wid, opt.ftype, opt.etime, opt.len, opt.tails,
           link, bus, nbSlot, (t - nbTime < 6000) ? 1 : 0);
}
update.local = 1;

// ------------------------------------------------------------------ LINK with NACHTBUS
function linkon(v) {
    link = v > 0.5 ? 1 : 0;
    nbSlot = -1;
    if (link && ready) outlet(5, bus);
}
function linkbus(v) {
    bus = Math.max(0, Math.min(7, Math.round(v)));
    nbSlot = -1;
    if (link && ready) outlet(5, bus);
}
// NACHTBUS sends "<bus> linkpat <pattern slot> <pattern...>" at every bar and when it switches pattern
// (in the last 16th before the new bar). A switch to another pattern = a new part starts: drop on that bar.
function list() {
    if (inlet != 1) return;
    var a = arrayfromargs(arguments);
    if (!link || a.length < 3 || a[1] != "linkpat" || Math.round(a[0]) != bus) return;
    var slot = Math.round(a[2]);
    nbTime = now();
    if (nbSlot >= 0 && slot != nbSlot && ready) bump("drop");
    nbSlot = slot;
}
