// NACHTBUS - the night-bus dancer (jsui). Visual only: she reacts to the music, she never makes sound.
// Locked to Live's transport. Each sound drives a body part:
//   kick -> knee bounce, sub -> hip sway, chords -> arm swings, hats -> head nod,
//   echo/room -> slower, floatier moves with a longer trail.
// Overall energy scales how big she moves (almost still in a quiet break).
// A new pattern slot, ROLL or DUB THROW makes her pick another move.
// Input: "v <voice> <peak>" (audio level, main device) or "hit <voice>" (MIDI device),
//        voice 0 kick 1 sub 2 chord 3 hats 4 echo/room.
autowatch = 0;
inlets = 1;
outlets = 0;
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var pos = 0;          // position in 16ths
var kick = 0;         // kick envelope 0..1
var playing = 0;
var glow = 0;
var dimAmt = 0.35;
var trail = [];
var TRAIL = 7;
var COL = [0.345, 0.753, 0.816];
var env = [0, 0, 0, 0, 0];          // per-voice envelope 0..1 (normalised)
var norm = [0.05, 0.05, 0.05, 0.05, 0.05];
var raw = [0, 0, 0, 0, 0];
var energy = 0, mixMax = 0.05, fxs = 0;
var MOVES = ["SWAY", "ARMS", "HANDS UP", "LOW", "TWIST"];
var move = 0, wMove = [1, 0, 0, 0, 0], barsInMove = 0, lastBar = -1;
var throwing = 0;
var prevJ = null;
var DECAY = [0.80, 0.90, 0.90, 0.70, 0.95];   // per-frame fall-off for "hit" input

// 20 frames per second (was 30): lighter for Live's screen. All smoothing below is scaled with FR so she
// moves at the same speed as before. When Live is stopped and she has settled, nothing is redrawn.
var FRAME_MS = 50, FR = FRAME_MS / 33, idle = 0;
function per(a) { return 1 - Math.pow(1 - a, FR); }      // a smoothing step made for 33 ms frames
function dec(a) { return Math.pow(a, FR); }               // a per-frame decay made for 33 ms frames
per.local = 1; dec.local = 1;
// The frame clock only runs while she moves: it stops once Live is stopped and she has come to rest,
// and starts again on Play, a new move, or a sound (wake()).
var tsk = new Task(frame, this);
tsk.interval = FRAME_MS;
var running = 0;
function wake() { if (!running) { running = 1; idle = 0; tsk.repeat(); } }
wake.local = 1;
wake();

function msg_float(v) { tickpos(v); }
function tickpos(v) { if (v >= 0) pos = v; }
function kickenv(v) { kick = Math.max(0, Math.min(1, v)); }
function playstate(v) { playing = v ? 1 : 0; wake(); }

// audio level of one voice (main device, peak over ~30 ms)
function v(i, x) {
    i = Math.round(i); if (i < 0 || i > 4) return;
    x = Math.abs(Number(x)) || 0;
    if (x > 0.001) wake();
    raw[i] = x;
    norm[i] = Math.max(norm[i] * 0.9995, x, 0.02);
    env[i] = Math.max(env[i] * DECAY[i], x / norm[i]);
}
// trigger of one voice (MIDI device has no audio)
function hit(i) {
    i = Math.round(i); if (i < 0 || i > 4) return;
    wake();
    env[i] = 1; raw[i] = Math.max(raw[i], 0.5);
}
// pattern slot changed ("set n" from the sequencer), ROLL pressed, or dub throw
function set(n) { shuffle(); wake(); }
function shuffle() {
    var n = move;
    while (n == move) n = Math.floor(Math.random() * MOVES.length);
    move = n; barsInMove = 0;
}
function throwon(x) { throwing = x ? 1 : 0; if (throwing) shuffle(); wake(); }

function notifydeleted() { tsk.cancel(); tsk.freepeer(); }

function smooth(x) { x = Math.max(0, Math.min(1, x)); return x * x * (3 - 2 * x); }

// weight of a section of the 96-step routine, cross-faded over one beat
function sectionW(p, a, b) {
    var fade = 4;
    return smooth((p - a + fade) / fade) * smooth((b - p + fade) / fade);
}

function pose(p) {
    var beat = p / 4, bf = beat - Math.floor(beat);
    var bounce = Math.pow(Math.sin(Math.PI * bf), 2);
    var wSway = wMove[0], wArms = wMove[1], wUp = Math.max(wMove[2], throwing ? 1 : 0), wLow = wMove[3], wTw = wMove[4];
    var sway = Math.sin(Math.PI * beat / 2);       // one side per two beats
    var alt = Math.sin(Math.PI * beat);           // one arm per beat
    var A = 0.12 + 0.88 * energy;                 // overall size of the moves
    var eK = env[0], eS = env[1], eC = env[2], eH = env[3];

    var s = {};
    s.hipX = A * (8 * sway * (wSway + 0.4 * wArms + 0.6 * wTw) + 3 * alt * wUp) + 6 * eS * sway;
    s.hipDrop = A * (2 * bounce + 10 * wLow * (0.5 + 0.5 * Math.sin(Math.PI * beat / 4))) + 7 * eK;
    s.lean = A * (0.12 * sway * wSway - 0.18 * wLow + 0.15 * alt * wTw);
    s.head = A * 0.2 * Math.sin(Math.PI * beat) * (0.5 + wArms) + 0.45 * eH;
    // arm angles (0 = hanging down, PI = straight up). left / right upper and fore arm
    var swingA = 0.35 + 0.25 * sway;
    var chordL = 0.9 * eC * (0.6 + 0.4 * Math.max(0, alt)), chordR = 0.9 * eC * (0.6 + 0.4 * Math.max(0, -alt));
    s.la1 = 0.15 + A * (swingA * wSway + (1.2 + 1.3 * Math.max(0, alt)) * wArms + 2.7 * wUp + 1.4 * wLow + (0.8 + 0.6 * alt) * wTw) + chordL;
    s.ra1 = 0.15 + A * (swingA * wSway + (1.2 + 1.3 * Math.max(0, -alt)) * wArms + 2.7 * wUp + 1.4 * wLow + (0.8 - 0.6 * alt) * wTw) + chordR;
    s.la2 = s.la1 + A * (0.6 * wSway + 0.9 * wArms + 0.3 * Math.sin(Math.PI * beat * 2) * wUp + 0.4 * wLow + 1.0 * wTw) + 0.5 * chordL;
    s.ra2 = s.ra1 + A * (0.6 * wSway + 0.9 * wArms - 0.3 * Math.sin(Math.PI * beat * 2) * wUp + 0.4 * wLow + 1.0 * wTw) + 0.5 * chordR;
    s.footShift = A * 6 * sway * (wSway + wTw);
    return s;
}

// float the joints: more echo/room = slower, dreamier follow
function floaty(J) {
    if (!prevJ) { prevJ = J; return J; }
    var k = per(1 - 0.65 * fxs), out = {}, n;
    for (n in J) out[n] = [prevJ[n][0] + (J[n][0] - prevJ[n][0]) * k, prevJ[n][1] + (J[n][1] - prevJ[n][1]) * k];
    prevJ = out;
    return out;
}

function joints(s, w, h) {
    var cx = w / 2, floorY = h - 10, J = {};
    var thigh = 25, shin = 25, torso = 40;
    J.hip = [cx + s.hipX, floorY - (thigh + shin - 4) + s.hipDrop];
    J.neck = [J.hip[0] + Math.sin(s.lean) * torso, J.hip[1] - Math.cos(s.lean) * torso];
    J.head = [J.neck[0] + Math.sin(s.lean + s.head) * 11, J.neck[1] - Math.cos(s.lean + s.head) * 11];
    var sh = 11;
    J.lsh = [J.neck[0] - sh, J.neck[1] + 3];
    J.rsh = [J.neck[0] + sh, J.neck[1] + 3];
    J.lel = [J.lsh[0] - Math.sin(s.la1) * 19, J.lsh[1] + Math.cos(s.la1) * 19];
    J.rel = [J.rsh[0] + Math.sin(s.ra1) * 19, J.rsh[1] + Math.cos(s.ra1) * 19];
    J.lha = [J.lel[0] - Math.sin(s.la2) * 17, J.lel[1] + Math.cos(s.la2) * 17];
    J.rha = [J.rel[0] + Math.sin(s.ra2) * 17, J.rel[1] + Math.cos(s.ra2) * 17];
    var lhip = [J.hip[0] - 7, J.hip[1]], rhip = [J.hip[0] + 7, J.hip[1]];
    J.lft = [cx - 13 + s.footShift * 0.5, floorY];
    J.rft = [cx + 13 + s.footShift * 0.5, floorY];
    J.lkn = knee(lhip, J.lft, thigh, shin, -1);
    J.rkn = knee(rhip, J.rft, thigh, shin, 1);
    J.lhip = lhip; J.rhip = rhip;
    return J;
}

// two-bone IK: knee position bending outwards (side = -1 left, +1 right)
function knee(a, b, l1, l2, side) {
    var dx = b[0] - a[0], dy = b[1] - a[1], d = Math.sqrt(dx * dx + dy * dy);
    d = Math.min(d, l1 + l2 - 0.01);
    var t = (l1 * l1 - l2 * l2 + d * d) / (2 * d);
    var hh = Math.sqrt(Math.max(0, l1 * l1 - t * t));
    var ux = dx / d, uy = dy / d;
    // perpendicular (-uy, ux) points to the figure's left when the leg hangs down
    var o = -side;
    return [a[0] + ux * t - uy * hh * o, a[1] + uy * t + ux * hh * o];
}

function drawFigure(g, J, alpha, lw) {
    g.set_source_rgba(COL[0], COL[1], COL[2], alpha);
    g.set_line_width(lw);
    g.set_line_cap("round");
    seg(g, J.hip, J.neck);
    seg(g, J.lsh, J.rsh);
    seg(g, J.lsh, J.lel); seg(g, J.lel, J.lha);
    seg(g, J.rsh, J.rel); seg(g, J.rel, J.rha);
    seg(g, J.lhip, J.rhip);
    seg(g, J.lhip, J.lkn); seg(g, J.lkn, J.lft);
    seg(g, J.rhip, J.rkn); seg(g, J.rkn, J.rft);
    g.arc(J.head[0], J.head[1] - 4, 7, 0, Math.PI * 2);
    g.stroke();
}

function seg(g, a, b) { g.move_to(a[0], a[1]); g.line_to(b[0], b[1]); g.stroke(); }

function frame() {
    var i, tot = 0, bar;
    if (playing) { dimAmt += (1 - dimAmt) * per(0.2); } else { dimAmt += (0.35 - dimAmt) * per(0.08); }
    glow = Math.max(kick, env[0], glow * dec(0.85));
    // energy: how much is sounding, relative to the loudest moment so far
    for (i = 0; i < 4; i++) tot += raw[i];
    mixMax = Math.max(mixMax * dec(0.9997), tot, 0.05);
    energy += ((playing ? Math.min(1, tot / mixMax * 1.4) : 0) - energy) * per(0.04);
    // echo/room share of the sound (0 = dry, 1 = mostly echo and room)
    fxs += (Math.min(1, 2.2 * raw[4] / (raw[4] + tot + 0.0001) + (throwing ? 0.6 : 0)) - fxs) * per(0.03);
    for (i = 0; i < 5; i++) { env[i] *= dec(DECAY[i]); raw[i] *= dec(0.9); }
    // move choice: stays while the music stays, changes every 8 bars or on a change
    bar = Math.floor(pos / 16);
    if (playing && bar != lastBar) { lastBar = bar; if (++barsInMove >= 8) shuffle(); }
    for (i = 0; i < 5; i++) wMove[i] += ((i == move ? 1 : 0) - wMove[i]) * per(0.06);
    TRAIL = Math.round((5 + 14 * fxs) / FR);
    // stopped and settled: the picture does not change, so don't redraw it
    var busy = playing || Math.abs(dimAmt - 0.35) > 0.004 || energy > 0.003 || glow > 0.01;
    for (i = 0; i < 5; i++) if (env[i] > 0.01 || Math.abs(wMove[i] - (i == move ? 1 : 0)) > 0.01) busy = true;
    if (busy) { idle = 0; mgraphics.redraw(); }
    else if (idle++ < 2) mgraphics.redraw();     // a last frame or two to land exactly on the rest pose
    else { tsk.cancel(); running = 0; }          // at rest: stop the clock until something happens
}

function paint() {
    var g = mgraphics, sz = g.size, w = sz[0], h = sz[1], i;
    g.set_source_rgba(0.055, 0.055, 0.055, 1);
    g.rectangle(0, 0, w, h);
    g.fill();
    // floor line + kick pulse halo
    g.set_source_rgba(COL[0], COL[1], COL[2], 0.15 + 0.35 * glow * dimAmt);
    g.rectangle(8, h - 9, w - 16, 1.5);
    g.fill();
    var J = floaty(joints(pose(pos), w, h));
    if (playing) {
        trail.push(J);
        while (trail.length > TRAIL) trail.shift();
    }
    for (i = 0; i < trail.length - 1; i++) {
        drawFigure(g, trail[i], 0.06 * (i + 1) / trail.length * 3 * dimAmt, 2);
    }
    if (glow > 0.05) drawFigure(g, J, 0.25 * glow * dimAmt, 6 + 4 * glow);
    drawFigure(g, J, 0.95 * dimAmt, 2 + 1.2 * glow);
    // current move + energy bar
    g.select_font_face("Arial Bold");
    g.set_font_size(8);
    g.set_source_rgba(1, 1, 1, 0.35 * dimAmt);
    g.move_to(6, 11);
    g.show_text(throwing ? "DUB THROW" : MOVES[move]);
    g.set_source_rgba(COL[0], COL[1], COL[2], 0.5 * dimAmt);
    g.rectangle(6, 14, (w - 12) * energy, 2);
    g.fill();
}
