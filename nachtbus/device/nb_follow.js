// NACHTBUS - "Sub follows Key": when the Key knob changes, move the Sub Note dial to the same note
// (keeping its octave). Arguments: <sub dial varname> <min note> <max note>
autowatch = 0;
inlets = 1;
outlets = 0;
var SUBVAR = jsarguments.length > 1 ? jsarguments[1] : "pg1_sub_note";
var LO = jsarguments.length > 2 ? Number(jsarguments[2]) : 24;
var HI = jsarguments.length > 3 ? Number(jsarguments[3]) : 43;
var follow = 1;
var isReady = 0;
var lastKey = -1;

function ready() { isReady = 1; }
function followmode(v) { follow = v ? 1 : 0; if (follow && lastKey >= 0) apply(lastKey); }
function keychg(k) { lastKey = Math.round(k); if (follow && isReady) apply(lastKey); }

function apply(k) {
    var o = this.patcher.getnamed(SUBVAR);
    if (!o) return;
    var cur = Math.round(Number(o.getvalueof()));
    var n = 12 * Math.floor(cur / 12) + k;
    while (n > HI) n -= 12;
    while (n < LO) n += 12;
    if (n != cur) o.message("int", n);
}
