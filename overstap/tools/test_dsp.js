// Tests the OVERSTAP sound engine (source/overstap.genexpr) in Node:  node test_dsp.js
const assert = require("assert");
const { load } = require("./gensim");
const SR = 44100, BPM = 120, SPBAR = SR * 60 / BPM * 4;   // 88200 samples per bar

function run(opt) {
    opt = opt || {};
    const g = load(null, SR, 3);
    let n = 0, playing = 1;
    const log = [];
    const env = {
        g,
        bars(b, input, each) {
            const N = Math.round(b * SPBAR);
            for (let i = 0; i < N; i++) {
                const p = playing ? n / SPBAR : env.hold;
                const x = input ? input(n) : 0;
                const in3 = opt.frozen64 ? 0 : (p / 64) % 1;
                if (opt.songTime && playing && n % 1764 === 0) g.P.p_sbeat = Math.max(0, (n - 900) / SPBAR * 4);  // Live's song time, a bit late
                const o = g.tick([x, x * 0.9, in3, (p * 4) % 1]);
                if (each) each(o, p, x);
                if (playing) n++;
            }
        },
        get pos() { return n / SPBAR; },
        stop() { env.hold = n / SPBAR; playing = 0; g.P.p_live = 0; },
        play() { playing = 1; g.P.p_live = 1; },
    };
    return env;
}
const sine = (n) => 0.5 * Math.sin(2 * Math.PI * 220 * n / SR);

// 1. nothing up: the sound passes through untouched
{
    const e = run();
    let maxd = 0;
    e.bars(2, sine, (o, p, x) => { maxd = Math.max(maxd, Math.abs(o[0] - x), Math.abs(o[1] - x * 0.9)); });
    assert.ok(maxd < 1e-9, "transparent at TENSION 0, diff " + maxd);
}

// 2. RIDE 2 bars pressed at bar 0.5: rises and drops exactly on bar 2
{
    const e = run();
    e.bars(0.5, sine);
    e.g.P.p_lenidx = 1; e.g.P.p_ride = 1;
    let dropAt = -1, peak = 0, prevDrops = 0, tAt15 = 0, maxOut = 0;
    e.bars(2.5, sine, (o, p) => {
        if (o[5] !== prevDrops && dropAt < 0) dropAt = p;
        prevDrops = o[5];
        if (Math.abs(p - 1.5) < 1e-5) tAt15 = o[2];
        if (dropAt < 0) peak = Math.max(peak, o[2]);
        maxOut = Math.max(maxOut, Math.abs(o[0]), Math.abs(o[1]));
        assert.ok(isFinite(o[0]) && isFinite(o[1]));
    });
    assert.ok(Math.abs(dropAt - 2) < 2 / SPBAR, "drop on bar 2, was " + dropAt);
    assert.ok(peak > 0.999, "reaches 100%: " + peak);
    assert.ok(Math.abs(tAt15 - 2 / 3) < 0.01, "halfway-ish at bar 1.5: " + tAt15);
    assert.ok(maxOut < 2.5, "output stays sane: " + maxOut);
    console.log("ride 2 bars: drop at", dropAt.toFixed(5), "peak", peak.toFixed(3), "max out", maxOut.toFixed(2));
}

// 2b. the 64-bar phasor does not move: the song time from Live puts the ride on the right bars
for (const st of [true, false]) {
    const e = run({ frozen64: true, songTime: st });
    e.bars(2.3, sine);
    e.g.P.p_lenidx = 1; e.g.P.p_ride = 1;
    let dropAt = -1, d0 = 0;
    e.bars(2, sine, (o, p) => { if (o[5] !== d0 && dropAt < 0) dropAt = p; d0 = o[5]; });
    assert.ok(Math.abs(dropAt - 4) < 2 / SPBAR, "frozen 64-bar phasor, song time " + st + ": drop on bar 4, was " + dropAt);
}

// 3. RIDE 4 bars pressed at bar 3.9: less than a beat left, so it rides to bar 8
{
    const e = run();
    e.bars(3.9, sine);
    e.g.P.p_lenidx = 2; e.g.P.p_ride = 1;
    let dropAt = -1, d0 = 0;
    e.bars(4.5, sine, (o, p) => { if (o[5] !== d0 && dropAt < 0) dropAt = p; d0 = o[5]; });
    assert.ok(Math.abs(dropAt - 8) < 2 / SPBAR, "drop on bar 8, was " + dropAt);
}

// 4. DROP button: at the next bar line; pressed just after a bar line: right away
{
    const e = run();
    e.g.P.p_tens = 80;
    e.bars(1.4, sine);
    e.g.P.p_drop = 1;
    let dropAt = -1, d0 = 0, tAfter = 1;
    e.bars(1, sine, (o, p) => { if (o[5] !== d0 && dropAt < 0) dropAt = p; d0 = o[5]; tAfter = o[2]; });
    assert.ok(Math.abs(dropAt - 2) < 2 / SPBAR, "DROP waits for bar 2, was " + dropAt);
    assert.strictEqual(tAfter, 0, "knob is ignored after the drop until it is turned down");
    e.g.P.p_tens = 0; e.bars(0.1, sine); e.g.P.p_tens = 50; e.bars(0.5, sine, (o) => { tAfter = o[2]; });
    assert.ok(tAfter > 0.49, "knob works again after it was at 0: " + tAfter);
    const e2 = run();
    e2.g.P.p_tens = 80; e2.bars(1.01, sine); e2.g.P.p_drop = 1;
    let at2 = -1; d0 = 0;
    e2.bars(0.5, sine, (o, p) => { if (o[5] !== d0 && at2 < 0) at2 = p; d0 = o[5]; });
    assert.ok(Math.abs(at2 - 1.01) < 2 / SPBAR, "a 32nd late: right away, was " + at2);
}

// 5. Hold: rises over 4 bars, stays at 100% until DROP
{
    const e = run();
    e.g.P.p_lenidx = 5; e.g.P.p_ride = 1;
    let last;
    e.bars(6, sine, (o) => { last = o; });
    assert.ok(last[2] > 0.999 && last[5] === 0, "hold stays up");
    assert.strictEqual(last[4], 3, "state = ride + hold");
    e.g.P.p_dropnow = 1;
    e.bars(0.01, sine, (o) => { last = o; });
    assert.strictEqual(last[2], 0); assert.strictEqual(last[5], 1);
}

// 6. tails: after the drop the echo keeps ringing (TAILS on) or stops (off)
function tailEnergy(tails) {
    const e = run();
    e.g.P.p_tails = tails; e.g.P.p_lenidx = 0; e.g.P.p_ride = 1;
    let r = 5; const rnd = () => { r = (r * 1664525 + 1013904223) % 4294967296; return r / 2147483648 - 1; };
    const burst = (n) => (n % 22050 < 4000 ? 0.5 * Math.sin(2 * Math.PI * 1000 * n / SR) : 0);
    e.bars(1, burst);
    let en = 0, cnt = 0;
    e.bars(1, null, (o, p) => { if (p > 1.25) { en += o[0] * o[0]; cnt++; } });
    return Math.sqrt(en / cnt);
}
const on = tailEnergy(1), off = tailEnergy(0);
console.log("tail rms after drop: TAILS on", on.toFixed(4), "off", off.toFixed(5));
assert.ok(on > 0.005 && off < on * 0.05, "tails");

// 7. transport stop ends a ride; RIDE while stopped waits for play
{
    const e = run();
    e.g.P.p_lenidx = 3; e.g.P.p_ride = 1;
    let last;
    e.bars(1, sine);
    e.stop();
    e.bars(0.2, sine, (o) => { last = o; });
    assert.strictEqual(last[2], 0, "stop drops");
    e.g.P.p_ride = 2;
    e.bars(0.2, sine, (o) => { last = o; });
    assert.strictEqual(last[2], 0, "waits while stopped");
    assert.strictEqual(last[4] & 8, 8, "state says stopped");
    e.play();
    e.bars(1, sine, (o) => { last = o; });
    assert.ok(last[2] > 0.05, "rides after play " + last[2]);
}

// 8. levels at full tension per effect (rough loudness check, input sine rms ~0.35)
for (const [k, amt] of [["a_fil", 100], ["a_noi", 100], ["a_ech", 100], ["a_spa", 100], ["a_chp", 100], ["a_wid", 100]]) {
    const e = run();
    for (const a of ["a_fil", "a_noi", "a_ech", "a_spa", "a_chp", "a_wid"]) e.g.P[a] = 0;
    e.g.P[k] = amt; e.g.P.p_tens = 100;
    let en = 0, c = 0, pk = 0;
    e.bars(2, sine, (o, p) => { if (p > 1) { en += o[0] * o[0]; c++; pk = Math.max(pk, Math.abs(o[0])); } });
    console.log(k, "rms", Math.sqrt(en / c).toFixed(3), "peak", pk.toFixed(2));
}
console.log("dsp test ok");
